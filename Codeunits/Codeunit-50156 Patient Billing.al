codeunit 50156 "Patient Billing"
{
    SingleInstance = true;

    var
        RentInvoiceRec: Record "Prescription Invoice";
        RentInvoiceLineRec: Record "Prescription Line";
        LeaseRec: Record "Prescription Header";
        CustomerRec: Record Customer;
        // PenSetupRec: Record "PMS Penalty Setup";
        SalesHeader: Record "Sales Header";
        SalesLine: Record "Sales Line";
        PropertySetup: Record "Pharmacy Setup";
        GenJnlPostLine: Codeunit "Gen. Jnl.-Post Line";
        SalesPost: Codeunit "Sales-Post";
        RentInvoiceCalculation: codeunit "Prescription Invoice Mgt";

    procedure GeneratePrescriptionInvoices(ForDate: Date)
    var
        PrescriptionHeader: Record "Prescription Header";
        PrescriptionInv: Record "Prescription Invoice";
        PharmacySetup: Record "Pharmacy Setup";
        NoSeriesMgt: Codeunit NoSeriesManagement;
    begin
        if not PharmacySetup.Get() then
            Error('Pharmacy Setup record not found.');

        PrescriptionHeader.Reset();
        PrescriptionHeader.SetRange(Status, PrescriptionHeader.Status::Open);
        PrescriptionHeader.SetFilter("Total Amount", '>0');
        if PrescriptionHeader.FindSet() then
            repeat
                // Check if invoice already exists for this prescription
                if not PrescriptionExistsForPeriod(PrescriptionHeader."No.", ForDate) then begin
                    // Create Prescription Invoice Header
                    PrescriptionInv.Init();
                    PrescriptionInv.Validate("No.", NoSeriesMgt.GetNextNo(PharmacySetup."Prescription No", WorkDate(), true));
                    PrescriptionInv.Validate("Patient No.", PrescriptionHeader."Patient No.");
                    // PrescriptionInv.Validate("Prescription No.", PrescriptionHeader."No.");
                    PrescriptionInv.Validate("Posting Date", ForDate);
                    PrescriptionInv.Validate("Prescription Date", ForDate);
                    PrescriptionInv.Validate("Document Status", PrescriptionInv."Document Status"::Draft);
                    PrescriptionInv.Insert(true);

                    // Use charge calculation to automatically create all charge lines
                    CalculateChargesForInvoice(PrescriptionInv);

                    Message('Generated prescription invoice %1 for customer %2 (Prescription: %3)',
                        PrescriptionInv."No.", PrescriptionInv."Patient Name", PrescriptionInv."No.");
                end;
            until PrescriptionHeader.Next() = 0;
    end;

    local procedure PrescriptionExistsForPeriod(CustomerNo: Code[20]; ForDate: Date): Boolean
    var
        PrescriptionInv: Record "Prescription Invoice";
    begin
        PrescriptionInv.SetRange("Patient No.", CustomerNo);
        PrescriptionInv.SetRange("Posting Date", ForDate);
        exit(not PrescriptionInv.IsEmpty);
    end;

    procedure CalculateChargesForInvoice(var PrescriptionInv: Record "Prescription Invoice")
    var
        PrescriptionCalculation: codeunit "Prescription Invoice Mgt";

    begin
        PrescriptionCalculation.CalculatePrescriptionCharges(PrescriptionInv);
    end;

    procedure ProcessPendingInvoices(MaxRecords: Integer)
    var
        PrescriptionInv: Record "Prescription Invoice";
        Processed: Integer;
        ErrorText: Text[250];
    begin
        Processed := 0;
        // PrescriptionInv.SetRange("Process Automatically", true);
        PrescriptionInv.SetRange("Document Status", PrescriptionInv."Document Status"::Draft);

        if PrescriptionInv.FindSet() then
            repeat
                if PostInvoiceSafe(PrescriptionInv, ErrorText) then begin
                    Processed += 1;
                end
                else begin
                    //     PrescriptionInv."Processing Attempts" += 1;
                    //     PrescriptionInv."Last Processing Error" := CopyStr(ErrorText, 1, MaxStrLen(PrescriptionInv."Last Processing Error"));
                    PrescriptionInv.Modify();
                end;

                if (MaxRecords > 0) and (Processed >= MaxRecords) then
                    exit;

            until PrescriptionInv.Next() = 0;
    end;

    procedure ApplyLatePenalties(AsOfDate: Date)
    var
        PrescriptionInv: Record "Prescription Invoice";
        PrescriptionLine: Record "Prescription Line";
        PharmacyPenSetup: Record "Pharmacy Penalty Setup";
        Penalty: Decimal;
        LineNo: Integer;
    begin
        if not PharmacyPenSetup.Get('DEFAULT') then
            exit;

        PrescriptionInv.SetRange("Document Status", PrescriptionInv."Document Status"::Draft); // Apply to draft invoices only

        if PrescriptionInv.FindSet() then
            repeat
                // Check if penalty already exists for this invoice
                if not PenaltyLineExists(PrescriptionInv."No.") then begin
                    Penalty := ComputePenaltyForInvoice(PrescriptionInv, PharmacyPenSetup, AsOfDate);
                    if Penalty > 0 then begin
                        LineNo := GetNextPrescriptionLineNo(PrescriptionInv."No.");
                        PrescriptionLine.Init();
                        PrescriptionLine."Prescription No." := PrescriptionInv."No.";
                        PrescriptionLine."Line No." := LineNo;
                        PrescriptionLine."Charge Type" := PrescriptionLine."Charge Type"::Consultation; // Using 'Other' for penalty
                        // PrescriptionLine.Description := 'Late payment penalty';
                        PrescriptionLine.Amount := Penalty;
                        PrescriptionLine."GL Account No." := GetGLAccountForChargeType(PrescriptionLine."Charge Type");
                        PrescriptionLine.Insert();

                        // Recalculate total amount after adding penalty
                        // You may need to implement CalculateTotalAmount method in Prescription Invoice table
                        // PrescriptionInv.CalculateTotalAmount();
                        PrescriptionInv.Modify();

                        Message('Added penalty of %1 to prescription invoice %2', Penalty, PrescriptionInv."No.");
                    end;
                end;
            until PrescriptionInv.Next() = 0;
    end;

    procedure ProcessInvoice(var InvRec: Record "Prescription Invoice")
    begin
        PostToGenJournal(InvRec);
    end;
    // Add this procedure to your existing codeunit
    local procedure EnsurePharmacySetup(): Boolean
    var
        PharmacySetup: Record "Pharmacy Setup";
    begin
        // If setup already exists, return true
        if PharmacySetup.Get() then
            exit(true);
        PharmacySetup.Init();
        PharmacySetup."Primary Key" := 'PHARMACY';
        PharmacySetup."Prescription No" := 'P-RX';
        if not PharmacySetup.Insert(true) then
            exit(false);

        exit(true);
    end;

    procedure PostPrescriptionAsSalesInvoice(var PrescriptionHeader: Record "Prescription Header")
    var
        PrescriptionLine: Record "Prescription Line";
        SalesHeader: Record "Sales Header";
        SalesLine: Record "Sales Line";
        PharmacySetup: Record "Pharmacy Setup";
        SalesPost: Codeunit "Sales-Post";
        Item: Record Item;
        SalesLineNo: Integer;
        GLAccountNo: Code[20];
        TotalAmount: Decimal;
        IsHandled: Boolean;
    begin
        // Validate prescription header
        if PrescriptionHeader.Status = PrescriptionHeader.Status::Posted then
            Error('Prescription %1 is already posted.', PrescriptionHeader."No.");

        if PrescriptionHeader."Patient No." = '' then
            Error('Patient No. must be specified on Prescription %1.', PrescriptionHeader."No.");

        if PrescriptionHeader."Physician No." = '' then
            Error('Physician No. must be specified on Prescription %1.', PrescriptionHeader."No.");

        // Ensure Pharmacy Setup exists - try to create if missing
        if not EnsurePharmacySetup() then
            Error('Pharmacy Setup record not found and could not be created. Please set up Pharmacy Setup before posting.');

        if not PharmacySetup.Get() then
            Error('Pharmacy Setup record not found.');

        // Check if prescription has lines
        PrescriptionLine.SetRange("Prescription No.", PrescriptionHeader."No.");
        if not PrescriptionLine.FindSet() then
            Error('Prescription %1 has no lines. Please add prescription lines before posting.', PrescriptionHeader."No.");

        // Calculate total amount first
        TotalAmount := 0;
        repeat
            if PrescriptionLine.Amount > 0 then
                TotalAmount += PrescriptionLine.Amount;
        until PrescriptionLine.Next() = 0;

        if TotalAmount = 0 then
            Error('Prescription %1 has no lines with amounts greater than zero.', PrescriptionHeader."No.");

        // Create Sales Header
        SalesHeader.Init();
        SalesHeader."Document Type" := SalesHeader."Document Type"::Invoice;
        SalesHeader."No." := ''; //Let system assign
        SalesHeader.Validate("Sell-to Customer No.", PrescriptionHeader."Patient No.");
        SalesHeader.Validate("Posting Date", WorkDate());
        SalesHeader.Validate("Document Date", WorkDate());
        SalesHeader."External Document No." := PrescriptionHeader."No.";
        SalesHeader."Due Date" := CalcDate('<30D>', WorkDate()); // 30 days due date
        SalesHeader.Insert(true);

        // Add Sales Lines from Prescription Lines
        SalesLineNo := 10000;
        // In the PostPrescriptionAsSalesInvoice procedure, replace the repeat loop with:

        PrescriptionLine.FindSet();
        repeat
            // Skip lines with zero amount - COMPLETELY SKIP THEM
            if PrescriptionLine.Amount > 0 then begin
                // Get G/L account - priority: Line G/L Account > Charge Type > Default to Medication for medicine lines
                if PrescriptionLine."GL Account No." <> '' then
                    GLAccountNo := PrescriptionLine."GL Account No."
                else begin
                    // If charge type is not set, default to Medication for medicine lines, otherwise Service
                    if PrescriptionLine."Charge Type" = PrescriptionLine."Charge Type"::" " then begin
                        if PrescriptionLine."Medicine Code" <> '' then
                            GLAccountNo := GetGLAccountForChargeType(PrescriptionLine."Charge Type"::Medication)
                        else
                            GLAccountNo := GetGLAccountForChargeType(PrescriptionLine."Charge Type"::Service);
                    end else
                        GLAccountNo := GetGLAccountForChargeType(PrescriptionLine."Charge Type");
                end;

                // Validate G/L account
                if GLAccountNo = '' then
                    Error('G/L Account is not specified for line %1. Please set up Pharmacy Setup or specify G/L Account on the line.', PrescriptionLine."Line No.");

                // Create Sales Line
                SalesLine.Init();
                SalesLine."Document Type" := SalesHeader."Document Type";
                SalesLine."Document No." := SalesHeader."No.";
                SalesLine."Line No." := SalesLineNo;
                SalesLine.Validate(Type, SalesLine.Type::"G/L Account");
                SalesLine.Validate("No.", GLAccountNo);

                // Set description
                if PrescriptionLine."Medicine Name" <> '' then
                    SalesLine.Validate(Description, PrescriptionLine."Medicine Name")
                else
                    SalesLine.Validate(Description, 'Prescription Line ' + Format(PrescriptionLine."Line No."));

                // Set quantity and unit price
                if PrescriptionLine.Quantity > 0 then begin
                    SalesLine.Validate(Quantity, PrescriptionLine.Quantity);
                    SalesLine.Validate("Unit Price", PrescriptionLine.Amount / PrescriptionLine.Quantity);
                    SalesLine.Validate("Gen. Prod. Posting Group", PrescriptionLine."Gen. Prod. Posting Group");
                end else begin
                    SalesLine.Validate(Quantity, 1);
                    SalesLine.Validate("Unit Price", PrescriptionLine.Amount);
                    SalesLine.Validate("Gen. Prod. Posting Group", PrescriptionLine."Gen. Prod. Posting Group");

                end;

                SalesLine.Insert(true);
                SalesLineNo += 10000;
            end;
        until PrescriptionLine.Next() = 0;

        // Validate that we created at least one sales line
        SalesLine.SetRange("Document Type", SalesHeader."Document Type");
        SalesLine.SetRange("Document No.", SalesHeader."No.");
        if not SalesLine.FindFirst() then
            Error('No valid sales lines were created for Prescription %1.', PrescriptionHeader."No.");

        // Post the sales invoice
        IsHandled := false;
        OnBeforePostSalesInvoice(SalesHeader, IsHandled);

        if not IsHandled then begin
            Clear(SalesPost);
            SalesPost.SetPreviewMode(false);
            SalesPost.Run(SalesHeader);
        end;

        // Update prescription header status
        PrescriptionHeader.Status := PrescriptionHeader.Status::Posted;
        PrescriptionHeader."Posted Invoice No." := SalesHeader."No.";
        PrescriptionHeader."Posted Invoice Date" := WorkDate();
        PrescriptionHeader.Modify();

        Message('Prescription %1 has been successfully posted as Sales Invoice %2. Total Amount: %3',
            PrescriptionHeader."No.", SalesHeader."No.", TotalAmount);
    end;

    procedure ProcessPrescription_Sales(var PrescriptionHeader: Record "Prescription Header")
    begin
        // Call the new comprehensive procedure
        PostPrescriptionAsSalesInvoice(PrescriptionHeader);
    end;

    local procedure PrescriptionHasLines(PrescriptionNo: Code[20]): Boolean
    var
        PrescriptionLine: Record "Prescription Line";
    begin
        PrescriptionLine.SetRange("Prescription No.", PrescriptionNo);
        exit(not PrescriptionLine.IsEmpty);
    end;

    local procedure CreatePrescriptionInvoiceFromHeader(PrescriptionHeader: Record "Prescription Header"; var PrescriptionInvoice: Record "Prescription Invoice")
    var
        PrescriptionLine: Record "Prescription Line";
        InvoiceLine: Record "Prescription Line";
        LineNo: Integer;
    begin
        // First check if invoice already exists to avoid duplicate insertion
        if PrescriptionInvoice.Get(PrescriptionHeader."No.") then begin
            // Invoice already exists, just update it
            PrescriptionInvoice."Patient No." := PrescriptionHeader."Patient No.";
            PrescriptionInvoice."Physician No." := PrescriptionHeader."Physician No.";
            PrescriptionInvoice."Prescription Date" := PrescriptionHeader."Prescription Date";
            PrescriptionInvoice."Posting Date" := WorkDate();
            PrescriptionInvoice.Modify();
        end else begin
            // Create new invoice
            PrescriptionInvoice.Init();
            PrescriptionInvoice."No." := PrescriptionHeader."No.";
            PrescriptionInvoice."Patient No." := PrescriptionHeader."Patient No.";
            PrescriptionInvoice."Physician No." := PrescriptionHeader."Physician No.";
            PrescriptionInvoice."Prescription Date" := PrescriptionHeader."Prescription Date";
            PrescriptionInvoice."Posting Date" := WorkDate();
            PrescriptionInvoice."Due Date" := CalcDate('<+30D>', WorkDate());
            PrescriptionInvoice."Document Status" := PrescriptionInvoice."Document Status"::Draft;
            PrescriptionInvoice."Status" := PrescriptionInvoice."Status"::"Sent to Pharmacy";
            PrescriptionInvoice.Insert(true);
        end;

        // Clear any existing invoice lines to avoid duplicates
        ClearInvoiceLines(PrescriptionInvoice."No.");

        // Copy prescription lines to invoice lines
        CopyPrescriptionLinesToInvoice(PrescriptionHeader."No.", PrescriptionInvoice."No.");

        // Calculate total amount for the invoice
        PrescriptionInvoice.CalculateTotalAmount();
    end;

    local procedure ClearInvoiceLines(PrescriptionNo: Code[20])
    var
        InvoiceLine: Record "Prescription Line";
    begin
        InvoiceLine.SetRange("Prescription No.", PrescriptionNo);
        if not InvoiceLine.IsEmpty then
            InvoiceLine.DeleteAll();
    end;

    local procedure CopyPrescriptionLinesToInvoice(SourcePrescriptionNo: Code[20]; TargetPrescriptionNo: Code[20])
    var
        PrescriptionLine: Record "Prescription Line";
        InvoiceLine: Record "Prescription Line";
        LineNo: Integer;
    begin
        // Find the next available line number
        InvoiceLine.SetRange("Prescription No.", TargetPrescriptionNo);
        if InvoiceLine.FindLast() then
            LineNo := InvoiceLine."Line No." + 10000
        else
            LineNo := 10000;

        // Copy lines from source prescription to target invoice
        PrescriptionLine.SetRange("Prescription No.", SourcePrescriptionNo);
        if PrescriptionLine.FindSet() then begin
            repeat
                // Check if line doesn't already exist to be safe
                InvoiceLine.SetRange("Prescription No.", TargetPrescriptionNo);
                InvoiceLine.SetRange("Line No.", LineNo);
                if not InvoiceLine.FindFirst() then begin
                    InvoiceLine.Init();
                    InvoiceLine."Prescription No." := TargetPrescriptionNo;
                    InvoiceLine."Line No." := LineNo;
                    InvoiceLine."Medicine Code" := PrescriptionLine."Medicine Code";
                    InvoiceLine."Medicine Name" := PrescriptionLine."Medicine Name";
                    InvoiceLine."Generic Name" := PrescriptionLine."Generic Name";
                    InvoiceLine.Strength := PrescriptionLine.Strength;
                    InvoiceLine."Dosage Form" := PrescriptionLine."Dosage Form";
                    InvoiceLine."Route of Administration" := PrescriptionLine."Route of Administration";
                    InvoiceLine."Dosage Instructions" := PrescriptionLine."Dosage Instructions";
                    InvoiceLine.Quantity := PrescriptionLine.Quantity;
                    InvoiceLine."Unit of Measure" := PrescriptionLine."Unit of Measure";
                    InvoiceLine."Unit Cost" := PrescriptionLine."Unit Cost";
                    InvoiceLine."Standard Price" := PrescriptionLine."Standard Price";
                    InvoiceLine.Amount := PrescriptionLine.Amount;
                    InvoiceLine.Duration := PrescriptionLine.Duration;
                    InvoiceLine."Start Date" := PrescriptionLine."Start Date";
                    InvoiceLine."End Date" := PrescriptionLine."End Date";
                    InvoiceLine."Charge Type" := PrescriptionLine."Charge Type";
                    InvoiceLine."GL Account No." := PrescriptionLine."GL Account No.";

                    if not InvoiceLine.Insert() then
                        InvoiceLine.Modify(); // If insert fails, try to modify
                end;

                LineNo += 10000;
            until PrescriptionLine.Next() = 0;
        end;
    end;

    // Your existing function unchanged
    procedure ProcessInvoice_Sales(var InvRec: Record "Prescription Invoice")
    begin
        PostToSalesInvoice(InvRec);
    end;// your existing function unchanged

    procedure ProcessInvoice_Sale(var InvRec: Record "Prescription Invoice")
    begin
        PostToSalesInvoice(InvRec);
    end;

    procedure ProcessReceipt(var InvRec: Record "Prescription Invoice")
    begin
        PostReceiptToGenJournal(InvRec);
    end;

    procedure PostReceipt(var InvRec: Record "Prescription Invoice")
    var
        CustLedgerEntry: Record "Cust. Ledger Entry";
        GenJnlLine: Record "Gen. Journal Line";
        GenJnlTemplate: Record "Gen. Journal Template";
        GenJnlBatch: Record "Gen. Journal Batch";
        PharmacySetup: Record "Pharmacy Setup";
    begin
        // Validate that invoice is posted
        if InvRec."Document Status" <> InvRec."Document Status"::Posted then
            Error('Prescription Invoice %1 must be posted before receiving payment.', InvRec."No.");

        // Find the outstanding invoice in customer ledger
        CustLedgerEntry.SetRange("Document No.", InvRec."No.");
        CustLedgerEntry.SetRange(Open, true);
        if not CustLedgerEntry.FindFirst() then
            Error('No open invoice found for receipt.');

        // Get or create cash receipt batch
        if not GenJnlTemplate.Get('CASH') then
            Error('Cash journal template not found.');

        if not GenJnlBatch.Get('CASH', 'DEFAULT') then begin
            GenJnlBatch.Init();
            GenJnlBatch."Journal Template Name" := 'CASH';
            GenJnlBatch.Name := 'DEFAULT';
            GenJnlBatch.Description := 'Prescription Receipts';
            GenJnlBatch.Insert();
        end;

        // Get pharmacy setup for default bank account
        if not PharmacySetup.Get() then
            Error('Pharmacy Setup not found.');

        PharmacySetup.TestField("Default Bank Account");

        // Clear existing journal lines first
        GenJnlLine.Reset();
        GenJnlLine.SetRange("Journal Template Name", 'CASH');
        GenJnlLine.SetRange("Journal Batch Name", 'DEFAULT');
        GenJnlLine.DeleteAll();

        // Create cash receipt journal line
        GenJnlLine.Init();
        GenJnlLine."Journal Template Name" := 'CASH';
        GenJnlLine."Journal Batch Name" := 'DEFAULT';
        GenJnlLine."Line No." := 10000;
        GenJnlLine."Posting Date" := WorkDate();
        GenJnlLine."Document Type" := GenJnlLine."Document Type"::Payment;
        GenJnlLine."Document No." := InvRec."No." + '-RCPT';
        GenJnlLine."Account Type" := GenJnlLine."Account Type"::Customer;
        GenJnlLine."Account No." := InvRec."Patient No.";
        GenJnlLine.Description := 'Payment received for Prescription Invoice ' + InvRec."No.";
        GenJnlLine.Amount := -InvRec."Total Amount"; // Negative for customer payment
        GenJnlLine."Applies-to Doc. Type" := GenJnlLine."Applies-to Doc. Type"::Invoice;
        GenJnlLine."Applies-to Doc. No." := InvRec."No.";
        GenJnlLine."Bal. Account Type" := GenJnlLine."Bal. Account Type"::"Bank Account";
        GenJnlLine."Bal. Account No." := PharmacySetup."Default Bank Account";
        GenJnlLine."Source Code" := GenJnlTemplate."Source Code";
        GenJnlLine."Reason Code" := GenJnlBatch."Reason Code";
        GenJnlLine.Insert(true);

        // Post the receipt
        Codeunit.Run(Codeunit::"Gen. Jnl.-Post Batch", GenJnlLine);

        Message('Receipt posted for Prescription Invoice %1. Amount: %2', InvRec."No.", InvRec."Total Amount");
    end;

    procedure PostToGenJournal(var InvRec: Record "Prescription Invoice")
    var
        PrescriptionLine: Record "Prescription Line";
        GenJnlLine: Record "Gen. Journal Line";
        GenJnlTemplate: Record "Gen. Journal Template";
        GenJnlBatch: Record "Gen. Journal Batch";
        Customer: Record Customer;
        PharmacySetup: Record "Pharmacy Setup";
        LineCount: Integer;
        GLAccountNo: Code[20];
        TotalAmount: Decimal;
    begin
        // Validate that invoice has lines with non-zero amounts
        PrescriptionLine.SetRange("Prescription No.", InvRec."No.");
        PrescriptionLine.SetFilter(Amount, '<>0'); // Only include lines with non-zero amounts
        if not PrescriptionLine.FindSet() then
            Error('No prescription lines with non-zero amounts found for Prescription %1.', InvRec."No.");

        // Get or create journal batch
        if not GenJnlTemplate.Get('GENERAL') then
            Error('General journal template not found.');

        if not GenJnlBatch.Get('GENERAL', 'DEFAULT') then begin
            GenJnlBatch.Init();
            GenJnlBatch."Journal Template Name" := 'GENERAL';
            GenJnlBatch.Name := 'DEFAULT';
            GenJnlBatch.Description := 'Prescription Invoices';
            GenJnlBatch.Insert();
        end;

        // Validate customer exists
        if not Customer.Get(InvRec."Patient No.") then
            Error('Customer %1 not found.', InvRec."Patient No.");

        PharmacySetup.Get();

        LineCount := 0;
        TotalAmount := 0;

        // First pass: Calculate total amount and validate lines
        repeat
            if PrescriptionLine.Amount = 0 then
                Error('Line %1 has zero amount. Please remove or correct zero amount lines.', PrescriptionLine."Line No.");

            TotalAmount += PrescriptionLine.Amount;
        until PrescriptionLine.Next() = 0;

        // Clear existing journal lines first
        GenJnlLine.Reset();
        GenJnlLine.SetRange("Journal Template Name", 'GENERAL');
        GenJnlLine.SetRange("Journal Batch Name", 'DEFAULT');
        GenJnlLine.DeleteAll();

        // Second pass: Create journal lines
        LineCount := 10000;
        PrescriptionLine.FindSet();
        repeat
            // Get appropriate G/L account for charge type - use line G/L account if available
            if PrescriptionLine."GL Account No." <> '' then
                GLAccountNo := PrescriptionLine."GL Account No."
            else
                GLAccountNo := GetGLAccountForChargeType(PrescriptionLine."Charge Type");

            // Create journal line for each prescription line
            GenJnlLine.Init();
            GenJnlLine."Journal Template Name" := 'GENERAL';
            GenJnlLine."Journal Batch Name" := 'DEFAULT';
            GenJnlLine."Line No." := LineCount;
            GenJnlLine."Posting Date" := WorkDate();
            GenJnlLine."Document Date" := WorkDate();
            GenJnlLine."Document Type" := GenJnlLine."Document Type"::Invoice;
            GenJnlLine."Document No." := InvRec."No.";
            GenJnlLine."External Document No." := InvRec."No.";

            // Debit customer (Accounts Receivable)
            GenJnlLine."Account Type" := GenJnlLine."Account Type"::Customer;
            GenJnlLine."Account No." := InvRec."Patient No.";
            GenJnlLine.Description := 'Prescription - ' + PrescriptionLine."Medicine Name";
            GenJnlLine.Amount := PrescriptionLine.Amount;
            GenJnlLine."Bal. Account Type" := GenJnlLine."Bal. Account Type"::"G/L Account";
            GenJnlLine."Bal. Account No." := GLAccountNo;
            GenJnlLine."Salespers./Purch. Code" := '';
            GenJnlLine."Source Code" := GenJnlTemplate."Source Code";
            GenJnlLine."Reason Code" := GenJnlBatch."Reason Code";

            // Validate the line before inserting
            GenJnlLine.TestField(Amount);
            GenJnlLine.Insert(true);

            LineCount += 10000;
        until PrescriptionLine.Next() = 0;

        // Post the journal lines
        Codeunit.Run(Codeunit::"Gen. Jnl.-Post Batch", GenJnlLine);

        // Update invoice status
        InvRec."Document Status" := InvRec."Document Status"::Posted;
        InvRec."Posted Date" := WorkDate();
        InvRec.Modify(true);

        Message('Prescription Invoice %1 posted successfully via General Journal. Total Amount: %2', InvRec."No.", TotalAmount);
    end;


    local procedure PostToSalesInvoice(var InvRec: Record "Prescription Invoice")
    var
        LineRec: Record "Prescription Line";
        SalesHeader: Record "Sales Header";
        SalesLine: Record "Sales Line";
        PharmacySetup: Record "Pharmacy Setup";
        SalesPost: Codeunit "Sales-Post";
        SalesLineNo: Integer;
        IsHandled: Boolean;
        GLAccountNo: Code[20];
    begin
        // Validate pre-conditions
        if InvRec."Document Status" = InvRec."Document Status"::Posted then
            Error('Prescription Invoice %1 is already posted.', InvRec."No.");

        if not PharmacySetup.Get() then
            Error('Pharmacy Setup record not found.');

        // Check for lines
        LineRec.SetRange("Prescription No.", InvRec."No.");
        if not LineRec.FindSet() then
            Error('No prescription lines found for Prescription Invoice %1.', InvRec."No.");

        // Create Sales Header
        SalesHeader.Init();
        SalesHeader."Document Type" := SalesHeader."Document Type"::Invoice;
        SalesHeader."No." := ''; // Let system assign number
        SalesHeader.Validate("Sell-to Customer No.", InvRec."Patient No.");
        SalesHeader.Validate("Posting Date", WorkDate());
        SalesHeader.Validate("Document Date", WorkDate());
        SalesHeader."External Document No." := InvRec."No.";
        SalesHeader."Due Date" := CalcDate('<30D>', WorkDate()); // 30 days due date
        SalesHeader.Insert(true);

        // Add Sales Lines
        SalesLineNo := 10000;
        repeat
            // Use G/L account from invoice line if available, otherwise fall back to charge type mapping
            if LineRec."GL Account No." <> '' then
                GLAccountNo := LineRec."GL Account No."
            else
                GLAccountNo := GetGLAccountForChargeType(LineRec."Charge Type");

            SalesLine.Init();
            SalesLine."Document Type" := SalesHeader."Document Type";
            SalesLine."Document No." := SalesHeader."No.";
            SalesLine."Line No." := SalesLineNo;
            SalesLine.Validate(Type, SalesLine.Type::"G/L Account");
            SalesLine.Validate("No.", GLAccountNo);
            SalesLine.Validate(Description, LineRec."Medicine Name");
            SalesLine.Validate(Quantity, LineRec.Quantity);
            SalesLine.Validate("Unit Price", LineRec.Amount / LineRec.Quantity); // Calculate unit price from total amount
            SalesLine.Insert(true);
            SalesLineNo += 10000;
        until LineRec.Next() = 0;

        // Post the sales invoice
        IsHandled := false;
        OnBeforePostSalesInvoice(SalesHeader, IsHandled);

        if not IsHandled then begin
            Clear(SalesPost);
            SalesPost.SetPreviewMode(false);
            SalesPost.Run(SalesHeader);
        end;

        // Update prescription invoice status and link to posted invoice
        InvRec."Document Status" := InvRec."Document Status"::Posted;
        InvRec."Posted Date" := WorkDate();
        InvRec."Posted Invoice No." := SalesHeader."No.";
        InvRec."Posted Invoice Date" := WorkDate();
        InvRec."Status" := InvRec."Status"::Completed; // Also update the main status
        InvRec.Modify(true);

        Message('Prescription Invoice %1 posted as Sales Invoice %2. Total Amount: %3', InvRec."No.", SalesHeader."No.", InvRec."Total Amount");
    end;

    local procedure PostInvoiceSafe(var InvRec: Record "Prescription Invoice"; var ErrorText: Text[250]): Boolean
    begin
        ErrorText := '';

        // Check if already posted
        if InvRec."Document Status" = InvRec."Document Status"::Posted then begin
            ErrorText := 'Prescription Invoice is already posted.';
            exit(false);
        end;

        // Check if in draft status
        if InvRec."Document Status" = InvRec."Document Status"::Draft then begin
            // Validate required fields before posting
            if InvRec."No." = '' then begin
                ErrorText := 'Customer No. is empty.';
                exit(false);
            end;

            if InvRec."Total Amount" <= 0 then begin
                ErrorText := 'Total Amount must be greater than zero.';
                exit(false);
            end;

            // Attempt to post via Sales Invoice method
            PostToSalesInvoice(InvRec);
            exit(true);
        end;

        ErrorText := 'Prescription Invoice cannot be posted from current status.';
        exit(false);
    end;

    local procedure PostReceiptToGenJournal(var InvRec: Record "Prescription Invoice")
    var
        LineRec: Record "Prescription Line";
        GenJnlLine: Record "Gen. Journal Line";
        GenJnlTemplate: Record "Gen. Journal Template";
        GenJnlBatch: Record "Gen. Journal Batch";
        Customer: Record Customer;
        PharmacySetup: Record "Pharmacy Setup";
        LineCount: Integer;
        GLAccountNo: Code[20];
        TotalAmount: Decimal;
    begin
        // Validate that invoice has lines with non-zero amounts
        LineRec.SetRange("Prescription No.", InvRec."No.");
        LineRec.SetFilter(Amount, '<>0'); // Only include lines with non-zero amounts
        if not LineRec.FindSet() then
            Error('No prescription lines with non-zero amounts found for Prescription %1.', InvRec."Patient No.");

        // Get or create journal batch
        if not GenJnlTemplate.Get('GENERAL') then
            Error('General journal template not found.');

        if not GenJnlBatch.Get('GENERAL', 'DEFAULT') then begin
            GenJnlBatch.Init();
            GenJnlBatch."Journal Template Name" := 'GENERAL';
            GenJnlBatch.Name := 'DEFAULT';
            GenJnlBatch.Description := 'Prescription Receipt';
            GenJnlBatch.Insert();
        end;

        // Validate customer exists
        if not Customer.Get(InvRec."Patient No.") then
            Error('Customer %1 not found.', InvRec."Patient No.");

        if not PharmacySetup.Get() then
            Error('Pharmacy Setup not found.');

        LineCount := 0;
        TotalAmount := 0;

        // First pass: Calculate total amount and validate lines
        repeat
            if LineRec.Amount = 0 then
                Error('Line %1 has zero amount. Please remove or correct zero amount lines.', LineRec."Line No.");

            TotalAmount += LineRec.Amount;
        until LineRec.Next() = 0;

        // Clear existing journal lines
        GenJnlLine.Reset();
        GenJnlLine.SetRange("Journal Template Name", 'GENERAL');
        GenJnlLine.SetRange("Journal Batch Name", 'DEFAULT');
        GenJnlLine.DeleteAll();

        // Second pass: Create journal lines
        LineCount := 10000;
        LineRec.FindSet();
        repeat
            // Get appropriate G/L account for charge type - use line G/L account if available
            if LineRec."GL Account No." <> '' then
                GLAccountNo := LineRec."GL Account No."
            else
                GLAccountNo := GetGLAccountForChargeType(LineRec."Charge Type");

            // Create journal line for revenue (Credit)
            GenJnlLine.Init();
            GenJnlLine."Journal Template Name" := 'GENERAL';
            GenJnlLine."Journal Batch Name" := 'DEFAULT';
            GenJnlLine."Line No." := LineCount;
            GenJnlLine."Posting Date" := WorkDate();
            GenJnlLine."Document Date" := WorkDate();
            GenJnlLine."Document Type" := GenJnlLine."Document Type"::Invoice;
            GenJnlLine."Document No." := InvRec."No.";
            GenJnlLine."External Document No." := InvRec."No.";

            // Debit Customer (Accounts Receivable)
            GenJnlLine."Account Type" := GenJnlLine."Account Type"::Customer;
            GenJnlLine."Account No." := InvRec."Patient No.";
            GenJnlLine.Description := 'Prescription - ' + LineRec."Medicine Name";
            GenJnlLine.Amount := LineRec.Amount;
            GenJnlLine."Bal. Account Type" := GenJnlLine."Bal. Account Type"::"G/L Account";
            GenJnlLine."Bal. Account No." := GLAccountNo;

            // Validate the line before inserting
            GenJnlLine.TestField(Amount);
            GenJnlLine.Insert(true);

            LineCount += 10000;

        until LineRec.Next() = 0;

        // Post the journal lines
        Codeunit.Run(Codeunit::"Gen. Jnl.-Post Batch", GenJnlLine);

        // Update invoice status
        InvRec."Document Status" := InvRec."Document Status"::Posted;
        InvRec."Posted Date" := WorkDate();
        InvRec.Modify(true);

        Message('Prescription receipt %1 posted successfully via General Journal. Total Amount: %2', InvRec."No.", TotalAmount);
    end;

    local procedure GetGLAccountForChargeType(ChargeType: Option " ","Medication","Consultation","Service","Procedure","Test","Other"): Code[20]
    var
        PharmacySetup: Record "Pharmacy Setup";
    begin
        PharmacySetup.Get();

        case ChargeType of
            ChargeType::Medication:
                begin
                    // REMOVE THE COMMENTED CODE AND FIX THE LOGIC
                    if PharmacySetup."Medication G/L Account" <> '' then
                        exit(PharmacySetup."Medication G/L Account")
                    else
                        exit(PharmacySetup."Revenue G/L Account");
                end;
            ChargeType::Consultation:
                begin
                    if PharmacySetup."Consultation G/L Account" <> '' then
                        exit(PharmacySetup."Consultation G/L Account")
                    else
                        exit(PharmacySetup."Revenue G/L Account");
                end;
            ChargeType::Service:
                begin
                    if PharmacySetup."Service G/L Account" <> '' then
                        exit(PharmacySetup."Service G/L Account")
                    else
                        exit(PharmacySetup."Revenue G/L Account");
                end;
            // UNCOMMENT AND FIX THE PROCEDURE SECTION IF NEEDED
            /*
            ChargeType::Procedure:
                begin
                    if PharmacySetup."Procedure G/L Account" <> '' then
                        exit(PharmacySetup."Procedure G/L Account")
                    else
                        exit(PharmacySetup."Revenue G/L Account");
                end;
            */
            ChargeType::Test:
                begin
                    if PharmacySetup."Test G/L Account" <> '' then
                        exit(PharmacySetup."Test G/L Account")
                    else
                        exit(PharmacySetup."Revenue G/L Account");
                end;
            ChargeType::Other:
                begin
                    if PharmacySetup."Other G/L Account" <> '' then
                        exit(PharmacySetup."Other G/L Account")
                    else
                        exit(PharmacySetup."Revenue G/L Account");
                end;
            else begin
                // For empty/unknown charge types, use default revenue account
                PharmacySetup.TestField("Revenue G/L Account");
                exit(PharmacySetup."Revenue G/L Account");
            end;
        end;
    end;

    local procedure CalculatePrescriptionTotal(PrescriptionNo: Code[20]): Decimal
    var
        PrescriptionLine: Record "Prescription Line";
        Total: Decimal;
    begin
        Total := 0;
        PrescriptionLine.SetRange("Prescription No.", PrescriptionNo);
        if PrescriptionLine.FindSet() then
            repeat
                Total += PrescriptionLine.Amount;
            until PrescriptionLine.Next() = 0;
        exit(Total);
    end;

    local procedure GetNextPrescriptionInvoiceNo(): Code[20]
    var
        NoSeriesMgt: Codeunit NoSeriesManagement;
        PharmacySetup: Record "Pharmacy Setup";
    begin
        PharmacySetup.Get();
        PharmacySetup.TestField("Prescription No");
        exit(NoSeriesMgt.GetNextNo(PharmacySetup."Prescription No", WorkDate(), true));
    end;

    local procedure GetCustomerNameSafe(CustNo: Code[20]): Text[100]
    var
        Customer: Record Customer;
    begin
        if Customer.Get(CustNo) then
            exit(Customer.Name)
        else
            exit('');
    end;

    local procedure GetNextPrescriptionLineNo(PrescriptionNo: Code[20]): Integer
    var
        PrescriptionLine: Record "Prescription Line";
    begin
        PrescriptionLine.SetRange("Prescription No.", PrescriptionNo);
        if not PrescriptionLine.FindLast() then
            exit(10000);
        exit(PrescriptionLine."Line No." + 10000);
    end;

    local procedure ComputePenaltyForInvoice(var InvRec: Record "Prescription Invoice"; var PenSetup: Record "Pharmacy Penalty Setup"; AsOfDate: Date): Decimal
    var
        PrescriptionHeader: Record "Prescription Header";
        Customer: Record Customer;
        DaysOverdue: Integer;
        Outstanding: Decimal;
        Penalty: Decimal;
    begin
        // Get the customer to check for penalty settings
        if Customer.Get(InvRec."Patient No.") then begin
            // Use customer's pre-calculated penalty charge if available
            // if Customer."Penalty Charge" > 0 then
            //     exit(Customer."Penalty Charge");
        end;

        // Fallback calculation if customer penalty is not set
        // Outstanding := CalculateInvoiceTotal(InvRec."No.");
        DaysOverdue := AsOfDate - InvRec."Posting Date";

        if DaysOverdue <= PenSetup."Grace Days" then
            exit(0);

        if PenSetup."Penalty Type" = PenSetup."Penalty Type"::Flat then
            Penalty := PenSetup.Amount
        else
            Penalty := (Outstanding * PenSetup.Amount) / 100;

        exit(Penalty);
    end;


    local procedure PenaltyLineExists(PrescriptionNo: Code[20]): Boolean
    var
        PrescriptionLine: Record "Prescription Line";
    begin
        PrescriptionLine.SetRange("Prescription No.", PrescriptionNo);
        // PrescriptionLine.S etRange("Charge Type", PrescriptionLine."Charge Type"::Other);// Using 'Other' for penalty since we don't have Penalty option
        exit(not PrescriptionLine.IsEmpty);
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforePostSalesInvoice(var SalesHeader: Record "Sales Header"; var IsHandled: Boolean)
    begin
    end;



    // procedure InvoicePosting(var StudentInvoice: Record "Prescription Header")
    // var
    //     Studsetup: Record "Pharmacy Setup";
    //     GlBatch: Record "Gen. Journal Batch";
    //     LinNo: Integer;
    //     Gln: Record "Gen. Journal Line";
    //     GlReg: Record "G/L Register";
    //     InvText001: Label 'Are you sure you want to post Invoice %1 ?';
    //     StudInv: Record "Prescription Invoice";
    //     CustLedg: Record "Cust. Ledger Entry";
    //     StudInvLines: Record "Prescription Line";
    //     FeeSstru: Record Medicine;
    //     Massage2: Label 'The Invoice %1 has been Posted Successfully!';
    //     Student: Record Customer;
    //     CourseReg: Record Patient;

    // begin
    //     with StudentInvoice do begin
    //         if not Confirm(InvText001, false, "Fee Invoice No.") then
    //             exit;
    //         if Posted then
    //             Error('Invoice is already posted');
    //         Studsetup.Get();
    //         Studsetup.TestField("Revenue G/L Account");

    //         GlBatch.Init();
    //         GlBatch."Journal Template Name" := Studsetup."Journal Template";
    //         GlBatch.Name := "Fee Invoice No.";

    //         if not GlBatch.Get(Studsetup."Journal Template", "Fee Invoice No.") then
    //             GlBatch.Insert();

    //         StudInvLines.Reset();
    //         StudInvLines.SetRange("Fee No.", "Fee Invoice No.");
    //         if StudInvLines.FindSet() then begin
    //             repeat
    //                 FeeSstru.Get(StudInvLines."Fee Code");
    //                 LinNo := LinNo + 10;
    //                 Gln.Init();
    //                 Gln."Journal Template Name" := GlBatch."Journal Template Name";
    //                 Gln."Journal Batch Name" := GlBatch.Name;
    //                 Gln."Line No." := LinNo;
    //                 Gln.Validate("Document Type", Gln."Document Type"::Invoice);

    //                 //credit
    //                 Gln."Account Type" := FeeSstru."Account Type";
    //                 Gln."Account No." := FeeSstru."Account No.";
    //                 Gln."Posting Date" := "Posting Date";
    //                 Gln."Document No." := StudInvLines."Fee No." + ' ' + StudentInvoice."Fee Invoice No." + ' ' + Format(LinNo);

    //                 Gln.Description := StrSubstNo('%1 invoice for reference %2', StudInvLines.Description, StudInvLines."Fee No.");

    //                 //debit
    //                 Gln."Bal. Account Type" := Gln."Bal. Account Type"::Customer;
    //                 Gln."Bal. Account No." := "Adm.";
    //                 Gln.Amount := -Round(StudInvLines.Amount);
    //                 if Gln.Amount <> 0 then
    //                     Gln.Insert();


    //             until StudInvLines.Next() = 0;
    //         end;

    //     end;
    //     Gln.Reset();
    //     Gln.SetRange("Journal Template Name", Studsetup."Journal Template");
    //     Gln.SetRange("Journal Batch Name", StudentInvoice."Fee Invoice No.");
    //     Codeunit.Run(Codeunit::"Gen. Jnl.-Post Batch", Gln);


    //     GlReg.Reset();
    //     GlReg.SetRange("Journal Batch Name", StudentInvoice."Fee Invoice No.");
    //     if GlReg.Find('-') then begin
    //         StudentInvoice.Posted := true;
    //         StudentInvoice.Status := StudentInvoice.Status::Registered;
    //         StudentInvoice.Modify(true);

    //     end;

    //     Student.Reset();
    //     Student.SetRange("No.", StudentInvoice."Adm.");
    //     if Student.FindFirst() then begin
    //         Student.CalcFields("Balance (LCY)");
    //         StudentInvoice.Balance := Student."Balance (LCY)";
    //         StudentInvoice.Modify();

    //         CourseReg.Reset();
    //         CourseReg.SetCurrentKey(CourseReg."Adm.");
    //         CourseReg.SetRange("Adm.", StudentInvoice."Adm.");
    //         if CourseReg.FindFirst() then begin
    //             CourseReg."Fee Balance" := Student."Balance (LCY)";
    //             CourseReg.Modify()
    //         end;
    //     end;
    //     Message(Massage2, StudentInvoice."Fee Invoice No.");
    //  end;
}
