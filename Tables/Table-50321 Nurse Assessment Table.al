table 50321 "Nurse Assment Table"
{
    DataClassification = ToBeClassified;

    fields
    {
        field(1; "Assessment ID"; Code[50])
        {
            DataClassification = ToBeClassified;

        }
        field(2; "Visit No"; Code[50])
        {
            DataClassification = ToBeClassified;
        }
        field(3; "Allergies"; text[250])
        {
            DataClassification = ToBeClassified;
        }
        field(4; "Current Medication"; Text[250])
        {
            DataClassification = ToBeClassified;
        }
        field(5; "Chief Complaint"; Text[250])
        {
            DataClassification = ToBeClassified;
        }
        field(6; "Present illness"; Text[250])
        {
            DataClassification = ToBeClassified;
        }
        field(7; "Blood pressure"; Text[100])
        {
            DataClassification = ToBeClassified;
        }
        field(8; "Temperature"; Decimal)
        {
            DataClassification = ToBeClassified;
        }
        field(9; "Pulse Rate"; Integer)
        {
            DataClassification = ToBeClassified;
        }
        field(10; "Respiratory Rate"; Integer)
        {
            DataClassification = ToBeClassified;
        }
        field(11; "Weight"; Decimal)
        {
            DataClassification = ToBeClassified;
        }
    }

    keys
    {
        key(Pk; "Assessment ID")
        {
            Clustered = true;
        }
    }

    fieldgroups
    {
        // Add changes to field groups here
    }

    var
        myInt: Integer;

    trigger OnInsert()
    begin

    end;

    trigger OnModify()
    begin

    end;

    trigger OnDelete()
    begin

    end;

    trigger OnRename()
    begin

    end;

}