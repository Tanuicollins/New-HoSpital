table 50366 "Pharmacy Charge"
{
    DataClassification = CustomerContent;
    Caption = 'Pharmacy Charge';
    // DrillDownPageId = "Pharmacy Charges";
    // LookupPageId = "Pharmacy Charges";

    fields
    {
        field(1; "Charge Code"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Charge Code';
        }
        field(2; Description; Text[100])
        {
            DataClassification = CustomerContent;
            Caption = 'Description';
        }
        field(3; Amount; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Amount';
            DecimalPlaces = 0 : 5;
            MinValue = 0;
        }
        field(4; "Charge Type"; Option)
        {
            DataClassification = CustomerContent;
            Caption = 'Charge Type';
            OptionMembers = "Service","Fee","Penalty","Other";
            OptionCaption = 'Service,Fee,Penalty,Other';
        }
        field(5; "Tax %"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Tax %';
            DecimalPlaces = 0 : 5;
            MinValue = 0;
            MaxValue = 100;
        }
        field(6; Active; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Active';
        }
        field(7; "GL Account No."; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'G/L Account No.';
            TableRelation = "G/L Account" where("Account Type" = const(Posting),
                                                "Direct Posting" = const(true));
        }
        field(8; "Default Quantity"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Default Quantity';
            DecimalPlaces = 0 : 5;
            MinValue = 0;
            InitValue = 1;
        }
        field(9; "Auto Apply"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Auto Apply';
        }
        field(10; "Apply To"; Option)
        {
            DataClassification = CustomerContent;
            Caption = 'Apply To';
            OptionMembers = "All","Walk-in","Appointment","Delivery","Emergency";
            OptionCaption = 'All,Walk-in,Appointment,Delivery,Emergency';
        }
        field(11; "Minimum Amount"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Minimum Amount';
            DecimalPlaces = 0 : 5;
            MinValue = 0;
        }
        field(12; "Maximum Amount"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Maximum Amount';
            DecimalPlaces = 0 : 5;
            MinValue = 0;
        }
        field(13; "Start Date"; Date)
        {
            DataClassification = CustomerContent;
            Caption = 'Start Date';
        }
        field(14; "End Date"; Date)
        {
            DataClassification = CustomerContent;
            Caption = 'End Date';
        }
        field(15; "Priority"; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'Priority';
            MinValue = 1;
            MaxValue = 999;
        }
    }

    keys
    {
        key(PK; "Charge Code")
        {
            Clustered = true;
        }
        key(Active; Active, "Charge Type") { }
        key(Priority; Priority) { }
    }

    fieldgroups
    {
        fieldgroup(DropDown; "Charge Code", Description, Amount, Active)
        {
        }
    }

    trigger OnInsert()
    begin
        ValidateCharge();
    end;

    trigger OnModify()
    begin
        ValidateCharge();
    end;

    trigger OnDelete()
    begin
        // Prevent deletion if charge is being used in transactions
        if IsChargeInUse() then
            Error('Cannot delete charge %1 because it is being used in transactions.', "Charge Code");
    end;

    local procedure ValidateCharge()
    begin
        if "Minimum Amount" > "Maximum Amount" then
            Error('Minimum Amount cannot be greater than Maximum Amount.');

        if ("Start Date" <> 0D) and ("End Date" <> 0D) and ("Start Date" > "End Date") then
            Error('Start Date cannot be after End Date.');

        if Amount < 0 then
            Error('Amount cannot be negative.');
    end;

    local procedure IsChargeInUse(): Boolean
    var
        PrescriptionLine: Record "Prescription Line";
    begin
        // Check if charge is used in any prescription lines
        PrescriptionLine.SetRange("Medicine Code", "Charge Code");
        PrescriptionLine.SetRange("Charge Type", PrescriptionLine."Charge Type"::Service);
        exit(not PrescriptionLine.IsEmpty);
    end;

    procedure IsActiveForDate(CheckDate: Date): Boolean
    begin
        if not Active then
            exit(false);

        if ("Start Date" <> 0D) and (CheckDate < "Start Date") then
            exit(false);

        if ("End Date" <> 0D) and (CheckDate > "End Date") then
            exit(false);

        exit(true);
    end;

    // procedure GetChargeAmount(CustomerNo: Code[20]; PrescriptionType: Option): Decimal
    // var
    //     Customer: Record Customer;
    //     DiscountAmount: Decimal;
    // begin
    //     // Apply customer-specific discounts if any
    //     // if Customer.Get(CustomerNo) then begin
    //     //     if Customer."Discount %" > 0 then
    //     //         DiscountAmount := (Amount * Customer."Discount %") / 100;
    //     end;

    //     // Apply any other business rules based on prescription type
    //     case PrescriptionType of
    //         // Add specific logic for different prescription types
    //         else
    //             exit(Amount - DiscountAmount);
    //     end;
    // end;

    procedure CreatePrescriptionChargeLine(var PrescriptionLine: Record "Prescription Line"; PrescriptionNo: Code[20]; LineNo: Integer)
    begin
        PrescriptionLine.Init();
        PrescriptionLine."Prescription No." := PrescriptionNo;
        PrescriptionLine."Line No." := LineNo;
        PrescriptionLine."Medicine Code" := "Charge Code";
        PrescriptionLine."Medicine Name" := Description;
        PrescriptionLine."Charge Type" := PrescriptionLine."Charge Type"::Service;
        PrescriptionLine.Quantity := "Default Quantity";
        PrescriptionLine.Amount := Amount;
        PrescriptionLine."Unit Cost" := Amount;
        PrescriptionLine."Standard Price" := Amount;
        // PrescriptionLine."Tax Amount" := (Amount * "Tax %") / 100;
        PrescriptionLine.Insert();
    end;
}