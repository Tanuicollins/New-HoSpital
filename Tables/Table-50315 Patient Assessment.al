table 50315 "Patient Assessment"
{
    DataClassification = ToBeClassified;
    Caption = 'Patient Assessment';

    fields
    {
        field(1; "Assessment No."; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Assessment No.';
        }
        field(2; "Patient No."; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Patient No.';
            TableRelation = Customer;
        }
        field(3; "Assessment Date"; Date)
        {
            DataClassification = CustomerContent;
            Caption = 'Assessment Date';
        }
        field(4; Status; Option)
        {
            DataClassification = CustomerContent;
            Caption = 'Status';
            OptionMembers = "Open","In Progress","Completed","Cancelled";
            OptionCaption = 'Open,In Progress,Completed,Cancelled';
        }
        field(5; "Blood Pressure"; Text[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Blood Pressure';
        }
        field(6; "Heart Rate"; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'Heart Rate';
        }
        field(7; Temperature; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Temperature';
        }
        field(8; Notes; Text[500])
        {
            DataClassification = CustomerContent;
            Caption = 'Notes';
        }
        field(9; "Created By"; Code[50])
        {
            DataClassification = EndUserIdentifiableInformation;
            Caption = 'Created By';
        }
        field(10; "Created DateTime"; DateTime)
        {
            DataClassification = CustomerContent;
            Caption = 'Created DateTime';
        }
    }

    keys
    {
        key(PK; "Assessment No.")
        {
            Clustered = true;
        }
        key(Patient; "Patient No.", "Assessment Date")
        {
        }
        key(Date; "Assessment Date")
        {
        }
    }

    fieldgroups
    {
        fieldgroup(DropDown; "Assessment No.", "Patient No.", "Assessment Date")
        {
        }
    }

    trigger OnInsert()
    begin
        "Created By" := UserId;
        "Created DateTime" := CurrentDateTime;
    end;
}