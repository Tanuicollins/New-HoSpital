table 50322 "Doctor Consultation"
{
    DataClassification = ToBeClassified;

    fields
    {
        field(1; "Consult ID"; Code[50])
        {
            DataClassification = ToBeClassified;

        }
        field(2; "Visit No"; Code[50])
        {
            DataClassification = ToBeClassified;
        }
        field(3; "Patient No"; Code[50])
        {
            DataClassification = ToBeClassified;
        }
        field(4; "Doctor ID"; Code[50])
        {
            DataClassification = ToBeClassified;
        }
        field(5; "Diagnosis"; text[250])
        {
            DataClassification = ToBeClassified;
        }
        field(6; "Notes"; Text[250])
        {
            DataClassification = ToBeClassified;
        }
        field(7; "procedure"; Text[150])
        {
            DataClassification = ToBeClassified;
        }
        field(8; "Treatment Plan"; Text[250])
        {
            DataClassification = ToBeClassified;
        }
        field(9; "Followup Date"; Date)
        {
            DataClassification = ToBeClassified;
        }
    }

    keys
    {
        key(pk; "Consult ID")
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