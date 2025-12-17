table 50364 "Prescription Invoice"
{
    DataClassification = CustomerContent;
    Caption = 'Prescription Invoice';


    fields
    {
        field(1; "No."; Code[20])
        {
            Caption = 'No.';
            DataClassification = CustomerContent;
        }
        field(2; "Patient No."; Code[20])
        {
            Caption = 'Patient No.';
            DataClassification = CustomerContent;
            TableRelation = Customer where("Is Patient" = const(true));
        }
        field(3; "Patient Name"; Text[100])
        {
            Caption = 'Patient Name';

            FieldClass = FlowField;
            CalcFormula = lookup(Customer.Name where("No." = field("Patient No.")));
            Editable = false;
        }
        field(4; "Physician No."; Code[20])
        {
            Caption = 'Physician No.';
            DataClassification = CustomerContent;
            TableRelation = Doctor;
        }
        // field(5; "Physician Name"; Text[100])
        // {
        //     Caption = 'Physician Name';

        //     FieldClass = FlowField;
        //     CalcFormula = lookup(Physician.Name where("No." = field("Physician No.")));
        //     Editable = false;
        // }
        field(6; "Prescription Date"; Date)
        {
            Caption = 'Prescription Date';
            DataClassification = CustomerContent;
        }
        field(7; "Posting Date"; Date)
        {
            Caption = 'Posting Date';
            DataClassification = CustomerContent;
        }
        field(8; "Due Date"; Date)
        {
            Caption = 'Due Date';
            DataClassification = CustomerContent;
        }
        field(9; "Status"; Option)
        {
            Caption = 'Status';
            DataClassification = CustomerContent;
            OptionMembers = Open,Released,"Sent to Pharmacy",Completed,Cancelled;
            OptionCaption = 'Open,Released,Sent to Pharmacy,Completed,Cancelled';
        }
        field(10; "Total Amount"; Decimal)
        {
            Caption = 'Total Amount';
            DataClassification = CustomerContent;
            AutoFormatType = 1;
            Editable = false;
        }
        field(11; "Discount Amount"; Decimal)
        {
            Caption = 'Discount Amount';
            DataClassification = CustomerContent;
            AutoFormatType = 1;
            Editable = false;
        }
        field(12; "Tax Amount"; Decimal)
        {
            Caption = 'Tax Amount';
            DataClassification = CustomerContent;
            AutoFormatType = 1;
            Editable = false;
        }
        field(13; "Net Amount"; Decimal)
        {
            Caption = 'Net Amount';
            DataClassification = CustomerContent;
            AutoFormatType = 1;
            Editable = false;
        }
        field(14; "Discount %"; Decimal)
        {
            Caption = 'Discount %';
            DataClassification = CustomerContent;
            DecimalPlaces = 2 : 2;
            MinValue = 0;
            MaxValue = 100;
        }
        field(15; "Insurance Coverage %"; Decimal)
        {
            Caption = 'Insurance Coverage %';
            DataClassification = CustomerContent;
            DecimalPlaces = 2 : 2;
            MinValue = 0;
            MaxValue = 100;
        }
        field(16; "Insurance Coverage Amount"; Decimal)
        {
            Caption = 'Insurance Coverage Amount';
            DataClassification = CustomerContent;
            AutoFormatType = 1;
            Editable = false;
        }
        field(17; "Sales Order No."; Code[20])
        {
            Caption = 'Sales Order No.';
            DataClassification = CustomerContent;
            TableRelation = "Sales Header" where("Document Type" = const(Order));
            Editable = false;
        }
        field(18; "Sales Order Date"; Date)
        {
            Caption = 'Sales Order Date';
            DataClassification = CustomerContent;
            Editable = false;
        }
        field(19; "Posted Invoice No."; Code[20])
        {
            Caption = 'Posted Invoice No.';
            DataClassification = CustomerContent;
            TableRelation = "Sales Invoice Header";
            Editable = false;
        }
        field(20; "Posted Invoice Date"; Date)
        {
            Caption = 'Posted Invoice Date';
            DataClassification = CustomerContent;
            Editable = false;
        }
        field(21; "Receipt Amount"; Decimal)
        {
            Caption = 'Receipt Amount';
            DataClassification = CustomerContent;
            AutoFormatType = 1;
        }
        field(22; "Receipt Date"; Date)
        {
            Caption = 'Receipt Date';
            DataClassification = CustomerContent;
        }
        field(23; "Payment Method"; Code[10])
        {
            Caption = 'Payment Method';
            DataClassification = CustomerContent;
            TableRelation = "Payment Method";
        }
        field(24; "Created By"; Code[50])
        {
            Caption = 'Created By';
            DataClassification = EndUserIdentifiableInformation;
            Editable = false;
        }
        field(25; "Created DateTime"; DateTime)
        {
            Caption = 'Created DateTime';
            DataClassification = CustomerContent;
            Editable = false;
        }
        field(26; "Modified By"; Code[50])
        {
            Caption = 'Modified By';
            DataClassification = EndUserIdentifiableInformation;
            Editable = false;
        }
        field(27; "Last Modified DateTime"; DateTime)
        {
            Caption = 'Last Modified DateTime';
            DataClassification = CustomerContent;
            Editable = false;
        }
        field(28; "No. Series"; Code[20])
        {
            Caption = 'No. Series';
            DataClassification = CustomerContent;
            TableRelation = "No. Series";
        }
        field(29; "Comments"; Text[250])
        {
            Caption = 'Comments';
            DataClassification = CustomerContent;
        }
        field(30; "Priority"; Option)
        {
            Caption = 'Priority';
            DataClassification = CustomerContent;
            OptionMembers = Normal,Urgent,Emergency;
            OptionCaption = 'Normal,Urgent,Emergency';
        }
        field(31; "Diagnosis Code"; Code[20])
        {
            Caption = 'Diagnosis Code';
            DataClassification = CustomerContent;
            // TableRelation = "Diagnosis Code";
        }
        field(32; "Diagnosis Description"; Text[100])
        {
            Caption = 'Diagnosis Description';
            DataClassification = CustomerContent;
        }
        field(33; "Document Status"; Option)
        {
            DataClassification = CustomerContent;
            Caption = 'Document Status';
            OptionMembers = Draft,Posted,Cancelled;
            OptionCaption = 'Draft,Posted,Cancelled';
        }

        field(34; "Posted Date"; Date)
        {
            DataClassification = CustomerContent;
            Caption = 'Posted Date';
        }
    }

    keys
    {
        key(PK; "No.")
        {
            Clustered = true;
        }
        key(Patient; "Patient No.")
        {
        }
        key(Physician; "Physician No.")
        {
        }
        key(Status; "Status")
        {
        }
        key(PrescriptionDate; "Prescription Date")
        {
        }
        key(PostingDate; "Posting Date")
        {
        }
    }

    fieldgroups
    {
        fieldgroup(DropDown; "No.", "Patient Name", "Prescription Date", "Net Amount")
        {
        }
        fieldgroup(Brick; "No.", "Patient Name", "Net Amount", "Status")
        {
        }
    }

    trigger OnInsert()
    var
        PharmacySetup: Record "Pharmacy Setup";
        NoSeriesMgt: Codeunit NoSeriesManagement;
    begin
        // Get No. Series
        if "No." = '' then begin
            // PharmacySetup.Get();
            // PharmacySetup.TestField("Prescription Nos.");
            // NoSeriesMgt.InitSeries(PharmacySetup."Prescription Nos.", xRec."No. Series", 0D, "No.", "No. Series");
        end;

        // Set default dates
        if "Prescription Date" = 0D then
            "Prescription Date" := WorkDate();
        if "Posting Date" = 0D then
            "Posting Date" := WorkDate();
        if "Due Date" = 0D then
            "Due Date" := CalcDate('<+30D>', WorkDate());

        // Set creation info
        "Created By" := UserId;
        "Created DateTime" := CurrentDateTime;
        "Modified By" := UserId;
        "Last Modified DateTime" := CurrentDateTime;

        // Set default status
        if "Status" = "Status"::Open then
            "Status" := "Status"::Open;
    end;

    trigger OnModify()
    begin
        // Set modification info
        "Modified By" := UserId;
        "Last Modified DateTime" := CurrentDateTime;
    end;

    trigger OnDelete()
    var
        PrescriptionLine: Record "Prescription Line";
    begin
        // Check if completed or posted
        if "Status" = "Status"::Completed then
            Error('Cannot delete a completed prescription invoice.');

        if "Posted Invoice No." <> '' then
            Error('Cannot delete a prescription with posted invoice.');

        // Delete related lines
        PrescriptionLine.SetRange("Prescription No.", "No.");
        PrescriptionLine.DeleteAll();
    end;

    procedure CalculateTotalAmount()
    var
        PrescriptionLine: Record "Prescription Line";
        TotalAmt: Decimal;
        TotalDiscount: Decimal;
        TotalTax: Decimal;
    begin
        // Calculate totals from lines
        PrescriptionLine.SetRange("Prescription No.", "No.");
        if PrescriptionLine.FindSet() then
            repeat
                TotalAmt += PrescriptionLine.Amount;
            // TotalDiscount += PrescriptionLine."Discount Amount";
            // TotalTax += PrescriptionLine."Tax Amount";
            until PrescriptionLine.Next() = 0;

        "Total Amount" := TotalAmt;
        "Discount Amount" := TotalDiscount;
        "Tax Amount" := TotalTax;
        "Net Amount" := TotalAmt - TotalDiscount + TotalTax;
        Modify();
    end;

    procedure ReleasePrescription()
    begin
        TestField("Status", "Status"::Open);
        TestField("Patient No.");
        TestField("Physician No.");
        TestField("Prescription Date");

        // Calculate total amount before release
        CalculateTotalAmount();
        // TestField("Net Amount", 0, 0);

        "Status" := "Status"::Released;
        Modify();

        Message('Prescription %1 has been released.', "No.");
    end;

    procedure SendToPharmacy()
    begin
        TestField("Status", "Status"::Released);
        "Status" := "Status"::"Sent to Pharmacy";
        Modify();

        Message('Prescription %1 has been sent to pharmacy.', "No.");
    end;

    procedure CompletePrescription()
    begin
        TestField("Status", "Status"::"Sent to Pharmacy");
        "Status" := "Status"::Completed;
        Modify();

        Message('Prescription %1 has been completed.', "No.");
    end;

    procedure ReopenPrescription()
    begin
        TestField("Status", "Status"::Released);
        "Status" := "Status"::Open;
        Modify();

        Message('Prescription %1 has been reopened.', "No.");
    end;

    procedure CancelPrescription()
    begin
        TestField("Status", "Status"::Open);
        "Status" := "Status"::Cancelled;
        Modify();

        Message('Prescription %1 has been cancelled.', "No.");
    end;

    procedure GetStatusText(): Text[30]
    begin
        exit(Format("Status"));
    end;

    procedure ShowPostedInvoice()
    var
        SalesInvoiceHeader: Record "Sales Invoice Header";
    begin
        if "Posted Invoice No." = '' then
            exit;

        SalesInvoiceHeader.Get("Posted Invoice No.");
        Page.Run(Page::"Sales Invoice", SalesInvoiceHeader);
    end;

    procedure ShowSalesOrder()
    var
        SalesHeader: Record "Sales Header";
    begin
        if "Sales Order No." = '' then
            exit;

        SalesHeader.Get(SalesHeader."Document Type"::Order, "Sales Order No.");
        Page.Run(Page::"Sales Order", SalesHeader);
    end;

    // procedure ApplyDiscount(DiscountPercent: Decimal)
    // var
    //     PrescriptionBilling: Codeunit "Prescription Billing";
    // begin
    //     PrescriptionBilling.ApplyPrescriptionDiscount(Rec, DiscountPercent);
    // end;
}