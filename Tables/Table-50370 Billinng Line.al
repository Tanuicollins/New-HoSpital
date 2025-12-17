table 50370 "Billing Line"
{
    DataClassification = CustomerContent;
    Caption = 'Prescription Line';
    DrillDownPageId = "Prescription Lines";
    LookupPageId = "Prescription Lines";

    fields
    {
        field(1; "Prescription No."; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Prescription No.';
            TableRelation = "Patient Billing";
        }
        field(2; "Line No."; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'Line No.';
        }
        field(3; "Medicine Code"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Medicine Code';
            TableRelation = Medicine;

            trigger OnValidate()
            var
                Medicine: Record Medicine;
            begin
                if "Medicine Code" <> xRec."Medicine Code" then begin
                    if "Medicine Code" = '' then begin
                        ClearMedicineFields();
                    end else begin
                        if Medicine.Get("Medicine Code") then begin
                            "Medicine Name" := Medicine.Description;
                            "Generic Name" := Medicine."Generic Name";
                            "Unit of Measure" := Medicine."Unit of Measure";
                            "Unit Cost" := Medicine."Unit Cost";
                            "Standard Price" := Medicine."Standard Price";
                            Strength := Medicine.Strength;
                            "Dosage Form" := Medicine."Dosage Form";
                            "Route of Administration" := Medicine."Route of Administration";
                            "Gen. Prod. Posting" := Medicine."Gen. Prod. Posting Group";
                            "Prod. Posting Group" := Medicine."VAT Prod. Posting Group";
                            "Inventory Posting " := Medicine."Inventory Posting Group";
                        end else begin
                            ClearMedicineFields();
                        end;
                    end;
                end;
            end;
        }
        field(4; "Medicine Name"; Text[100])
        {
            DataClassification = CustomerContent;
            Caption = 'Medicine Name';
            Editable = false;
        }
        field(5; "Generic Name"; Text[100])
        {
            DataClassification = CustomerContent;
            Caption = 'Generic Name';
            Editable = false;
        }
        field(6; Strength; Text[50])
        {
            DataClassification = CustomerContent;
            Caption = 'Strength';
            Editable = false;
        }
        field(7; "Dosage Form"; Enum "Dosage Form")
        {
            DataClassification = CustomerContent;
            Caption = 'Dosage Form';
            Editable = false;
        }
        field(8; "Route of Administration"; Enum "Route of Administration")
        {
            DataClassification = CustomerContent;
            Caption = 'Route of Administration';
            Editable = false;
        }
        field(9; "Dosage Instructions"; Text[250])
        {
            DataClassification = CustomerContent;
            Caption = 'Dosage Instructions';
        }
        field(10; Quantity; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Quantity';
            DecimalPlaces = 0 : 5;
            MinValue = 0;

            trigger OnValidate()
            begin
                CalculateAmount();
            end;
        }
        field(11; "Unit of Measure"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Unit of Measure';
            TableRelation = "Unit of Measure";
        }
        field(12; "Unit Cost"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Unit Cost';
            Editable = false;
            AutoFormatType = 2;
        }
        field(13; "Standard Price"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Standard Price';
            Editable = false;
            AutoFormatType = 2;
        }
        field(14; Amount; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Amount';
            Editable = false;
            AutoFormatType = 2;
        }
        field(15; Duration; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'Duration (Days)';
            MinValue = 0;
        }
        // field(16; Frequency; Enum "Prescription Frequency")
        // {
        //     DataClassification = CustomerContent;
        //     Caption = 'Frequency';
        // }
        field(17; "Start Date"; Date)
        {
            DataClassification = CustomerContent;
            Caption = 'Start Date';
        }
        field(18; "End Date"; Date)
        {
            DataClassification = CustomerContent;
            Caption = 'End Date';
            Editable = false;
        }
        field(19; "Refills Allowed"; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'Refills Allowed';
            MinValue = 0;
            MaxValue = 10;
        }
        field(20; "Refills Remaining"; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'Refills Remaining';
            Editable = false;
        }

        field(21; Status; Option)
        {
            DataClassification = CustomerContent;
            OptionMembers = Draft,Active,Completed,Cancelled;
            Caption = 'Status';
            Editable = false;
        }
        field(22; "Dispensed Quantity"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Dispensed Quantity';
            Editable = false;
            DecimalPlaces = 0 : 5;
        }
        field(23; "Remaining Quantity"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Remaining Quantity';
            Editable = false;
            DecimalPlaces = 0 : 5;
        }
        field(24; "Last Dispensed Date"; Date)
        {
            DataClassification = CustomerContent;
            Caption = 'Last Dispensed Date';
            Editable = false;
        }
        field(25; "Sales Order No."; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Sales Order No.';
            TableRelation = "Sales Header"."No." where("Document Type" = const(Order));
            // This creates a relationship to the Sales Header table for Sales Orders
        }
        field(26; "Gen. Prod. Posting"; Code[50])
        {
            DataClassification = CustomerContent;
            Caption = 'Last Dispensed Date';
            Editable = false;
        }
        field(27; "Prod. Posting Group"; Code[50])
        {
            DataClassification = CustomerContent;
            Caption = 'Last Dispensed Date';
            Editable = false;
        }
        field(28; "Inventory Posting "; Code[50])
        {
            DataClassification = CustomerContent;
            Caption = 'Last Dispensed Date';
            Editable = false;
        }
        field(29; "GL Account No."; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'GL Account No.';
            TableRelation = "G/L Account";
        }
        field(30; "Charge Type"; Enum "Charge Type")
        {
            DataClassification = CustomerContent;
            Caption = 'Charge Type';
        }


    }

    keys
    {
        key(PK; "Prescription No.", "Line No.")
        {
            Clustered = true;
        }
        key(Medicine; "Medicine Code") { }
        key(Status; Status) { }
    }

    fieldgroups
    {
        fieldgroup(DropDown; "Medicine Code", "Medicine Name", Quantity, Status)
        {
        }
    }

    trigger OnInsert()
    var
        PrescriptionLine: Record "Prescription Line";
    begin

        // Get the next Line No. for this prescription
        if "Line No." = 0 then begin
            PrescriptionLine.SetRange("Prescription No.", "Prescription No.");
            if PrescriptionLine.FindLast() then
                "Line No." := PrescriptionLine."Line No." + 10000
            else
                "Line No." := 10000;
        end;

        //     // Auto-populate Medicine Name if Medicine Code is provided
        //     if ("Medicine Code" <> '') and ("Medicine Name" = '') then begin
        //         if Item.Get("Medicine Code") then
        //             "Medicine Name" := Item.Description;
        //     end;
        // end;
        TestField("Medicine Code");
        TestField(Quantity);
        Status := Status::Active;
        "Refills Remaining" := "Refills Allowed";
        CalculateEndDate();
    end;

    trigger OnModify()
    begin
        TestField("Medicine Code");
        TestField(Quantity);
        CalculateEndDate();
        CalculateAmount();
        CalculateRemainingQuantity();
    end;

    trigger OnDelete()
    begin
        TestField(Status, Status::Active);
    end;

    local procedure ClearMedicineFields()
    begin
        "Medicine Name" := '';
        "Generic Name" := '';
        Strength := '';
        "Dosage Form" := "Dosage Form"::" ";
        "Route of Administration" := "Route of Administration"::Oral;
        "Unit of Measure" := '';
        "Unit Cost" := 0;
        "Standard Price" := 0;
        Clear(Amount);
    end;

    local procedure CalculateAmount()
    begin
        Amount := Quantity * "Standard Price";
    end;

    local procedure CalculateEndDate()
    begin
        if ("Start Date" <> 0D) and (Duration > 0) then
            "End Date" := CalcDate(StrSubstNo('<%1D>', Duration), "Start Date")
        else
            "End Date" := 0D;
    end;

    local procedure CalculateRemainingQuantity()
    begin
        "Remaining Quantity" := Quantity - "Dispensed Quantity";
    end;

    procedure DispenseQuantity(DispenseQty: Decimal)
    begin
        TestField(Status, Status::Active);
        if DispenseQty > "Remaining Quantity" then
            Error('Dispense quantity cannot exceed remaining quantity.');

        "Dispensed Quantity" += DispenseQty;
        "Remaining Quantity" -= DispenseQty;
        "Last Dispensed Date" := WorkDate();

        if "Remaining Quantity" = 0 then
            Status := Status::Completed;

        Modify(true);
    end;

    procedure RefillPrescription()
    begin
        TestField(Status, Status::Active);
        if "Refills Remaining" <= 0 then
            Error('No refills remaining for this prescription.');

        "Dispensed Quantity" := 0;
        "Remaining Quantity" := Quantity;
        "Refills Remaining" -= 1;
        "Last Dispensed Date" := 0D;
        Status := Status::Active;

        Modify(true);
    end;
}