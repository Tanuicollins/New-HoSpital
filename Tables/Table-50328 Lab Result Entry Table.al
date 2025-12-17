table 50328 "Lab Result Entry Table"
{
    DataClassification = ToBeClassified;

    fields
    {
        field(1; "Result ID"; Code[50])
        {
            DataClassification = ToBeClassified;

        }
        field(2; "Sample ID"; Code[50])
        {
            DataClassification = ToBeClassified;
        }
        field(3; "Result"; Text[250])
        {
            DataClassification = ToBeClassified;
        }
        field(4; "Normal Range"; Text[100])
        {
            DataClassification = ToBeClassified;
        }
        field(5; "Atttachment"; Media)
        {
            DataClassification = ToBeClassified;
        }
        field(6; "validated By"; Code[50])
        {
            DataClassification = ToBeClassified;
        }
        field(7; "Validated Date"; Date)
        {
            DataClassification = ToBeClassified;
        }
        field(8; "Status"; Option)
        {
            DataClassification = ToBeClassified;
            OptionMembers = Pending,Validated,Released,Cancelled;
        }
        field(9; "Remarks"; Text[50])
        {
            DataClassification = ToBeClassified;
        }
        field(10; "Created By"; Code[50])
        {
            DataClassification = ToBeClassified;
        }
        field(11; "Creation DateTime"; DateTime)
        {
            DataClassification = ToBeClassified;
        }
    }

    keys
    {
        key(Pk; "Result ID")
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