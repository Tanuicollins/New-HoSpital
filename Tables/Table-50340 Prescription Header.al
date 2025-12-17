table 50340 "Prescription Header"
{
    DataClassification = ToBeClassified;
    Caption = 'Prescription Header';

    fields
    {
        field(1; "No."; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'No.';
            Editable = false;
        }
        field(2; "Patient No."; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Patient No.';
            TableRelation = Customer where("Is Patient" = const(true));

            trigger OnValidate()
            var
                Customer: Record Customer;
            begin
                if "Patient No." <> '' then begin
                    Customer.Get("Patient No.");
                    if not Customer."Is Patient" then
                        Error('Customer %1 is not marked as a patient.', "Patient No.");
                end;
            end;
        }
        field(3; "Patient Name"; Text[100])
        {
            DataClassification = CustomerContent;
            Caption = 'Patient Name';
        }
        field(4; "Physician No."; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Physician No.';
            TableRelation = Doctor;
        }
        field(5; "Physician Name"; Text[100])
        {
            DataClassification = CustomerContent;
            Caption = 'Physician Name';
        }
        field(6; "Prescription Date"; Date)
        {
            DataClassification = CustomerContent;
            Caption = 'Prescription Date';
        }
        field(7; Status; Option)
        {
            DataClassification = CustomerContent;
            Caption = 'Status';
            OptionMembers = Open,Released,"Pending Approval",Completed,Cancelled,posted;
            OptionCaption = 'Open,Released,Pending Approval,Completed,Cancelled';
        }
        field(8; "Total Amount"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Total Amount';
        }
        field(9; "Sales Order No."; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Sales Order No.';
            TableRelation = "Sales Header"."No." where("Document Type" = const(Order));
            // This creates a relationship to the Sales Header table for Sales Orders
        }
        field(10; "Sales Order Date"; Date)
        {
            DataClassification = CustomerContent;
            Caption = 'Sales Order Date';
        }

        field(11; "Posted Invoice No."; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Posted Invoice No.';
        }

        field(12; "Posted Invoice Date"; Date)
        {
            DataClassification = CustomerContent;
            Caption = 'Posted Invoice Date';
        }
        field(50360; "Discount Percent"; Decimal)
        {
            Caption = 'Discount Percent';
            DataClassification = CustomerContent;
            MinValue = 0;
            MaxValue = 100;
            DecimalPlaces = 2 : 2;
        }
        field(50361; "Receipt Amount"; Decimal)
        {
            Caption = 'Receipt Amount';
            DataClassification = CustomerContent;
            Editable = false;
        }
        field(50362; "Receipt Date"; Date)
        {
            Caption = 'Receipt Date';
            DataClassification = CustomerContent;
            Editable = false;
        }
        field(50363; "Insurance Covered Amount"; Decimal)
        {
            Caption = 'Insurance Covered Amount';
            DataClassification = CustomerContent;
            Editable = false;
        }
        field(50364; "Patient Copay Amount"; Decimal)
        {
            Caption = 'Patient Copay Amount';
            DataClassification = CustomerContent;
            Editable = false;
        }
        field(35; "Prescription No."; Code[20])
        {
            Caption = 'Prescription No.';
            DataClassification = CustomerContent;
            TableRelation = "Prescription Header";
        }
    }





    keys
    {
        key(PK; "No.")
        {
            Clustered = true;
        }
    }
    trigger OnInsert()
    var
        Noseries: Codeunit "No. Series";
        Human: Record "Human Resources Setup";
    begin
        if "No." = '' then
            Human.Get();
        // Get Patient No. from No. Series
        // if "No." = '' then begin
        //     PatientSetup.Get();
        human.TestField("No.");
        //     PatientSetup.TestField("Patient Nos.");
        "No." := Noseries.GetNextNo(Human."No.", 0D, true);

        //     NoSeriesMgt.InitSeries(PatientSetup."Patient Nos.", xRec."No. Series", 0D, "No.", "No. Series");
    end;
}