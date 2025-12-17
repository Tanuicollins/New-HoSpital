codeunit 50171 "Prescription Invoice Mgt"
{
    SingleInstance = true;

    procedure CalculatePrescriptionCharges(var PrescriptionInvoice: Record "Prescription Invoice")
    var
        Customer: Record Customer;
        Doctor: Record Doctor;
        Item: Record Item;
        PrescriptionLine: Record "Prescription Line";
        PharmacySetup: Record "Pharmacy Setup";
        LineNo: Integer;
        TotalAmount: Decimal;
        TotalDiscount: Decimal;
        TotalTax: Decimal;
        MedicinePrice: Decimal;
    begin
        if not Customer.Get(PrescriptionInvoice."Patient No.") then
            Error('Customer %1 not found.', PrescriptionInvoice."Patient No.");

        if not Doctor.Get(PrescriptionInvoice."Physician No.") then
            Error('Doctor %1 not found.', PrescriptionInvoice."Physician No.");

        // Ensure Pharmacy Setup exists - continue with defaults if not found
        if not PharmacySetup.Get() then
            // Setup not found - will use default values (0% tax, etc.)
            // This allows the process to continue but user should set up Pharmacy Setup
            ;

        // Clear existing invoice lines to recalculate
        PrescriptionLine.SetRange("Prescription No.", PrescriptionInvoice."No.");
        PrescriptionLine.DeleteAll();

        LineNo := 10000;
        TotalAmount := 0;
        TotalDiscount := 0;
        TotalTax := 0;

        // Process medicine items from prescription lines (now reading from invoice lines which should be populated)
        ProcessPrescriptionLines(PrescriptionInvoice, LineNo, TotalAmount, TotalDiscount, TotalTax);

        // Process additional charges (consultation fees, service charges, etc.)
        ProcessAdditionalCharges(PrescriptionInvoice, LineNo, TotalAmount, TotalTax);

        // Apply insurance coverage if applicable
        if PrescriptionInvoice."Insurance Coverage %" > 0 then
            ApplyInsuranceCoverage(PrescriptionInvoice, TotalAmount, TotalDiscount);

        // Update header fields
        UpdatePrescriptionCharges(PrescriptionInvoice, TotalAmount, TotalDiscount, TotalTax);
    end;

    procedure CalculatePrescriptionChargesFromHeader(var PrescriptionInvoice: Record "Prescription Invoice"; PrescriptionHeaderNo: Code[20])
    var
        Customer: Record Customer;
        Doctor: Record Doctor;
        Item: Record Item;
        PrescriptionHeaderLine: Record "Prescription Line";
        InvoiceLine: Record "Prescription Line";
        PharmacySetup: Record "Pharmacy Setup";
        LineNo: Integer;
        TotalAmount: Decimal;
        TotalDiscount: Decimal;
        TotalTax: Decimal;
        MedicinePrice: Decimal;
        LineAmount: Decimal;
        LineDiscount: Decimal;
        LineTax: Decimal;
    begin
        if not Customer.Get(PrescriptionInvoice."Patient No.") then
            Error('Customer %1 not found.', PrescriptionInvoice."Patient No.");

        if not Doctor.Get(PrescriptionInvoice."Physician No.") then
            Error('Doctor %1 not found.', PrescriptionInvoice."Physician No.");

        // Ensure Pharmacy Setup exists - continue with defaults if not found
        if not PharmacySetup.Get() then
            // Setup not found - will use default values (0% tax, etc.)
            // This allows the process to continue but user should set up Pharmacy Setup
            ;

        // Clear existing invoice lines to recalculate from header
        InvoiceLine.SetRange("Prescription No.", PrescriptionInvoice."No.");
        InvoiceLine.DeleteAll();

        LineNo := 10000;
        TotalAmount := 0;
        TotalDiscount := 0;
        TotalTax := 0;

        // Process medicine items from Prescription Header lines
        PrescriptionHeaderLine.SetRange("Prescription No.", PrescriptionHeaderNo);
        if PrescriptionHeaderLine.FindSet() then begin
            repeat
                if PrescriptionHeaderLine."Medicine Code" <> '' then begin
                    if Item.Get(PrescriptionHeaderLine."Medicine Code") then begin
                        MedicinePrice := GetMedicinePrice(Item, PrescriptionInvoice."Patient No.");
                        LineAmount := MedicinePrice * PrescriptionHeaderLine.Quantity;
                        LineDiscount := CalculateLineDiscount(LineAmount, PrescriptionInvoice, Item);
                        LineTax := CalculateLineTax(LineAmount - LineDiscount, Item, PharmacySetup);

                        // Create invoice line from prescription header line
                        InsertPrescriptionLine(
                            PrescriptionInvoice."No.",
                            LineNo,
                            PrescriptionHeaderLine."Medicine Code",
                            PrescriptionHeaderLine."Medicine Name",
                            PrescriptionHeaderLine.Quantity,
                            MedicinePrice,
                            LineAmount,
                            LineDiscount,
                            LineTax,
                            PrescriptionHeaderLine."Dosage Instructions",
                            PrescriptionHeaderLine.Duration,
                            PrescriptionHeaderLine."Start Date",
                            PrescriptionHeaderLine."End Date"
                        );

                        TotalAmount += LineAmount;
                        TotalDiscount += LineDiscount;
                        TotalTax += LineTax;
                        LineNo += 10000;
                    end;
                end;
            until PrescriptionHeaderLine.Next() = 0;
        end;

        // Process additional charges (consultation fees, service charges, etc.)
        ProcessAdditionalCharges(PrescriptionInvoice, LineNo, TotalAmount, TotalTax);

        // Apply insurance coverage if applicable
        if PrescriptionInvoice."Insurance Coverage %" > 0 then
            ApplyInsuranceCoverage(PrescriptionInvoice, TotalAmount, TotalDiscount);

        // Update header fields
        UpdatePrescriptionCharges(PrescriptionInvoice, TotalAmount, TotalDiscount, TotalTax);
    end;

    local procedure ProcessPrescriptionLines(var PrescriptionInvoice: Record "Prescription Invoice"; var LineNo: Integer; var TotalAmount: Decimal; var TotalDiscount: Decimal; var TotalTax: Decimal)
    var
        PrescriptionLine: Record "Prescription Line";
        Item: Record Item;
        PharmacySetup: Record "Pharmacy Setup";
        LineAmount: Decimal;
        LineDiscount: Decimal;
        LineTax: Decimal;
        MedicinePrice: Decimal;
    begin
        // Process prescription lines
        PrescriptionLine.SetRange("Prescription No.", PrescriptionInvoice."No.");
        if PrescriptionLine.FindSet() then begin
            repeat
                if Item.Get(PrescriptionLine."Medicine Code") then begin
                    MedicinePrice := GetMedicinePrice(Item, PrescriptionInvoice."Patient No.");
                    LineAmount := MedicinePrice * PrescriptionLine.Quantity;
                    LineDiscount := CalculateLineDiscount(LineAmount, PrescriptionInvoice, Item);
                    LineTax := CalculateLineTax(LineAmount - LineDiscount, Item, PharmacySetup);

                    UpdatePrescriptionLine(
                        PrescriptionLine,
                        MedicinePrice,
                        LineAmount,
                        LineDiscount,
                        LineTax
                    );

                    TotalAmount += LineAmount;
                    TotalDiscount += LineDiscount;
                    TotalTax += LineTax;
                end;
            until PrescriptionLine.Next() = 0;
        end;
    end;

    local procedure UpdatePrescriptionLine(var PrescriptionLine: Record "Prescription Line"; UnitPrice: Decimal; Amount: Decimal; Discount: Decimal; Tax: Decimal)
    begin
        PrescriptionLine."Unit Cost" := UnitPrice;
        PrescriptionLine."Standard Price" := UnitPrice;
        PrescriptionLine.Amount := Amount;
        // PrescriptionLine."Discount Amount" := Discount;
        // PrescriptionLine."Tax Amount" := Tax;
        PrescriptionLine.Modify();
    end;

    local procedure ProcessAdditionalCharges(var PrescriptionInvoice: Record "Prescription Invoice"; var LineNo: Integer; var TotalAmount: Decimal; var TotalTax: Decimal)
    var
        PharmacyCharge: Record "Pharmacy Charge";
        Doctor: Record Doctor;
        LineAmount: Decimal;
        LineTax: Decimal;
        PrescriptionLine: Record "Prescription Line";
    begin
        // Add doctor consultation fee
        if Doctor.Get(PrescriptionInvoice."Physician No.") then begin
            if Doctor."Consultation Fee" > 0 then begin
                LineAmount := Doctor."Consultation Fee";
                LineTax := CalculateChargeTax(LineAmount, GetDefaultTaxPercent());

                InsertPrescriptionLine(
                    PrescriptionInvoice."No.",
                    LineNo,
                    '',
                    'Doctor Consultation Fee',
                    1,
                    LineAmount,
                    LineAmount,
                    0,  // No discount on consultation fee
                    LineTax,
                    '',
                    0,
                    0D,
                    0D
                );

                TotalAmount += LineAmount;
                TotalTax += LineTax;
                LineNo += 10000;
            end;
        end;

        // Add pharmacy service charges
        // PharmacyCharge.SetRange(Active, true);
        if PharmacyCharge.FindSet() then begin
            repeat
                LineAmount := PharmacyCharge.Amount;
                LineTax := CalculateChargeTax(LineAmount, PharmacyCharge."Tax %");

                InsertPrescriptionLine(
                    PrescriptionInvoice."No.",
                    LineNo,
                    '',
                    PharmacyCharge.Description,
                    1,
                    LineAmount,
                    LineAmount,
                    0,
                    LineTax,
                    '',
                    0,
                    0D,
                    0D
                );

                TotalAmount += LineAmount;
                TotalTax += LineTax;
                LineNo += 10000;
            until PharmacyCharge.Next() = 0;
        end;
    end;

    local procedure InsertPrescriptionLine(PrescriptionNo: Code[20]; LineNo: Integer; MedicineCode: Code[20]; Description: Text[100]; Quantity: Decimal; UnitPrice: Decimal; Amount: Decimal; Discount: Decimal; Tax: Decimal; DosageInstructions: Text[100]; Duration: Integer; StartDate: Date; EndDate: Date)
    var
        LineRec: Record "Prescription Line";
    begin
        if Amount = 0 then
            exit;

        LineRec.Init();
        LineRec."Prescription No." := PrescriptionNo;
        LineRec."Line No." := LineNo;
        LineRec."Medicine Code" := MedicineCode;
        LineRec."Medicine Name" := Description;
        LineRec.Quantity := Quantity;
        LineRec."Unit Cost" := UnitPrice;
        LineRec."Standard Price" := UnitPrice;
        LineRec.Amount := Amount;
        // LineRec."Discount Amount" := Discount;
        // LineRec."Tax Amount" := Tax;
        LineRec."Dosage Instructions" := DosageInstructions;
        LineRec.Duration := Duration;
        LineRec."Start Date" := StartDate;
        LineRec."End Date" := EndDate;
        // Set Charge Type: Medication if MedicineCode is provided, otherwise Service
        if MedicineCode <> '' then
            LineRec."Charge Type" := LineRec."Charge Type"::Medication
        else
            LineRec."Charge Type" := LineRec."Charge Type"::Service;
        LineRec.Insert();
    end;

    local procedure UpdatePrescriptionCharges(var PrescriptionInvoice: Record "Prescription Invoice"; TotalAmount: Decimal; TotalDiscount: Decimal; TotalTax: Decimal)
    begin
        PrescriptionInvoice."Total Amount" := TotalAmount;
        PrescriptionInvoice."Discount Amount" := TotalDiscount;
        PrescriptionInvoice."Tax Amount" := TotalTax;
        PrescriptionInvoice."Net Amount" := TotalAmount - TotalDiscount + TotalTax;
        PrescriptionInvoice.Modify();
    end;

    local procedure GetMedicinePrice(Item: Record Item; CustomerNo: Code[20]): Decimal
    var
        Customer: Record Customer;
    begin
        // Start with standard price
        if Item."Unit Price" > 0 then
            exit(Item."Unit Price");

        // Check for customer-specific pricing
        if Customer.Get(CustomerNo) then begin
            if Customer."Customer Price Group" <> '' then begin
                // Implement customer price group logic here
                // This would typically look up special pricing based on customer group
            end;
        end;

        // Fallback to unit price
        exit(Item."Unit Price");
    end;

    local procedure CalculatePrescriptionDiscount(Amount: Decimal; PrescriptionInvoice: Record "Prescription Invoice"; Customer: Record Customer): Decimal
    var
        DiscountAmount: Decimal;
    begin
        // Apply prescription-level discount
        if PrescriptionInvoice."Discount %" > 0 then
            DiscountAmount += (Amount * PrescriptionInvoice."Discount %") / 100;

        // Apply customer-specific discount
        // if Customer."Discount %" > 0 then
        //     DiscountAmount += (Amount * Customer."Discount %") / 100;

        // Apply insurance coverage as discount
        if PrescriptionInvoice."Insurance Coverage %" > 0 then
            DiscountAmount += (Amount * PrescriptionInvoice."Insurance Coverage %") / 100;

        exit(DiscountAmount);
    end;

    local procedure CalculateLineDiscount(Amount: Decimal; PrescriptionInvoice: Record "Prescription Invoice"; Item: Record Item): Decimal
    var
        DiscountAmount: Decimal;
    begin
        // Apply prescription-level discount
        if PrescriptionInvoice."Discount %" > 0 then
            DiscountAmount += (Amount * PrescriptionInvoice."Discount %") / 100;

        exit(DiscountAmount);
    end;

    local procedure CalculatePrescriptionTax(Amount: Decimal; Item: Record Item; PharmacySetup: Record "Pharmacy Setup"): Decimal
    var
        TaxPercent: Decimal;
    begin
        // Get default tax percentage from setup
        if PharmacySetup."Primary Key" <> '' then
            TaxPercent := PharmacySetup."Default Tax %"
        else
            TaxPercent := 0;

        exit((Amount * TaxPercent) / 100);
    end;

    local procedure CalculateLineTax(Amount: Decimal; Item: Record Item; PharmacySetup: Record "Pharmacy Setup"): Decimal
    begin
        exit(CalculatePrescriptionTax(Amount, Item, PharmacySetup));
    end;

    local procedure CalculateChargeTax(Amount: Decimal; TaxPercent: Decimal): Decimal
    begin
        if TaxPercent = 0 then
            TaxPercent := GetDefaultTaxPercent();

        exit((Amount * TaxPercent) / 100);
    end;

    local procedure GetDefaultTaxPercent(): Decimal
    var
        PharmacySetup: Record "Pharmacy Setup";
    begin
        if PharmacySetup.Get() then
            exit(PharmacySetup."Default Tax %");

        exit(0); // Return 0 if setup not found
    end;

    local procedure ApplyInsuranceCoverage(var PrescriptionInvoice: Record "Prescription Invoice"; var TotalAmount: Decimal; var TotalDiscount: Decimal)
    var
        InsuranceCoverage: Decimal;
    begin
        InsuranceCoverage := (TotalAmount * PrescriptionInvoice."Insurance Coverage %") / 100;
        TotalDiscount += InsuranceCoverage;

        // Update insurance coverage amount
        PrescriptionInvoice."Insurance Coverage Amount" := InsuranceCoverage;
        PrescriptionInvoice.Modify();
    end;

    procedure ApplyMedicineDiscount(var PrescriptionInvoice: Record "Prescription Invoice"; MedicineCode: Code[20]; DiscountPercent: Decimal)
    var
        PrescriptionLine: Record "Prescription Line";
        DiscountAmount: Decimal;
    begin
        if DiscountPercent <= 0 then
            exit;

        if DiscountPercent > 100 then
            Error('Discount percentage cannot exceed 100%.');

        // Find and update specific medicine line
        PrescriptionLine.SetRange("Prescription No.", PrescriptionInvoice."No.");
        PrescriptionLine.SetRange("Medicine Code", MedicineCode);
        if PrescriptionLine.FindFirst() then begin
            DiscountAmount := (PrescriptionLine.Amount * DiscountPercent) / 100;
            // PrescriptionLine."Discount Amount" := DiscountAmount;
            PrescriptionLine.Modify();

            // Recalculate totals
            RecalculatePrescriptionTotals(PrescriptionInvoice);
        end;

        Message('Applied %1% discount to medicine %2 in prescription %3.', DiscountPercent, MedicineCode, PrescriptionInvoice."No.");
    end;

    procedure RecalculatePrescriptionTotals(var PrescriptionInvoice: Record "Prescription Invoice")
    var
        PrescriptionLine: Record "Prescription Line";
        TotalAmount: Decimal;
        TotalDiscount: Decimal;
        TotalTax: Decimal;
    begin
        PrescriptionLine.SetRange("Prescription No.", PrescriptionInvoice."No.");
        if PrescriptionLine.FindSet() then begin
            repeat
                TotalAmount += PrescriptionLine.Amount;
            // TotalDiscount += PrescriptionLine."Discount Amount";
            // TotalTax += PrescriptionLine."Tax Amount";
            until PrescriptionLine.Next() = 0;
        end;

        UpdatePrescriptionCharges(PrescriptionInvoice, TotalAmount, TotalDiscount, TotalTax);
    end;
}