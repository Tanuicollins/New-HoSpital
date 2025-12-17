table 50349 "Lab Result"
{
    DataClassification = CustomerContent;
    Caption = 'Lab Result';

    fields
    {
        field(1; "Test No."; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Test No.';
        }
        field(2; "Patient No."; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Patient No.';
            TableRelation = Patient;
        }
        field(3; "Patient Name"; Text[100])
        {
            DataClassification = CustomerContent;
            Caption = 'Patient Name';
        }
        field(4; "Visit Date"; Date)
        {
            DataClassification = CustomerContent;
            Caption = 'Visit Date';
        }
        field(5; "Test Date"; Date)
        {
            DataClassification = CustomerContent;
            Caption = 'Test Date';
        }
        field(6; "Test Code"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Test Code';
            TableRelation = "Investigation Procedure Item";
        }
        field(7; "Test Description"; Text[100])
        {
            DataClassification = CustomerContent;
            Caption = 'Test Description';
        }
        field(8; "Result Status"; Option)
        {
            DataClassification = CustomerContent;
            Caption = 'Result Status';
            OptionMembers = "Pending","Completed","Abnormal","Critical";
            OptionCaption = 'Pending,Completed,Abnormal,Critical';
        }
        field(9; "Result Value"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Result Value';
            DecimalPlaces = 2 : 4;
        }
        field(10; "Result Text"; Text[250])
        {
            DataClassification = CustomerContent;
            Caption = 'Result Text';
        }
        field(11; "Normal Range"; Text[100])
        {
            DataClassification = CustomerContent;
            Caption = 'Normal Range';
        }
        field(12; "Abnormal Flag"; Option)
        {
            DataClassification = CustomerContent;
            Caption = 'Abnormal Flag';
            OptionMembers = "Normal","Abnormal","Critical";
            OptionCaption = 'Normal,Abnormal,Critical';
        }
        field(13; "Units"; Text[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Units';
        }
        field(14; "Approved By"; Code[50])
        {
            DataClassification = CustomerContent;
            Caption = 'Approved By';
            TableRelation = "User Setup";
        }
        field(15; "Approved Date"; DateTime)
        {
            DataClassification = CustomerContent;
            Caption = 'Approved Date';
        }
        field(16; "Comments"; Text[500])
        {
            DataClassification = CustomerContent;
            Caption = 'Comments';
        }
        field(17; "Collection Date"; DateTime)
        {
            DataClassification = CustomerContent;
            Caption = 'Collection Date';
        }
        field(18; "Received Date"; DateTime)
        {
            DataClassification = CustomerContent;
            Caption = 'Received Date';
        }
        field(20; "Dispatched To Dashboard"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Received Date';
        }
    }

    keys
    {
        key(PK; "Test No.")
        {
            Clustered = true;
        }
        key(Patient; "Patient No.", "Test Date")
        {
        }
        key(Visit; "Visit Date", "Test Code")
        {
        }
        key(Status; "Result Status")
        {
        }
    }

    fieldgroups
    {
        fieldgroup(DropDown; "Test No.", "Patient Name", "Test Description", "Result Status")
        {
        }
    }
    trigger OnInsert()
    var
        Noseries: Codeunit "No. Series";
        Human: Record "Human Resources Setup";
    begin
        if "Test No." = '' then
            Human.Get();
        // Get Patient No. from No. Series
        // if "No." = '' then begin
        //     PatientSetup.Get();
        human.TestField("No.");
        //     PatientSetup.TestField("Patient Nos.");
        "Test No." := Noseries.GetNextNo(Human."No.", 0D, true);
        //     NoSeriesMgt.InitSeries(PatientSetup."Patient Nos.", xRec."No. Series", 0D, "No.", "No. Series");
    end;
}