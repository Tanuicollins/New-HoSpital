table 50320 "Department Master"
{
    DataClassification = ToBeClassified;

    fields
    {
        field(1; "Department Code"; Code[50])
        {
            DataClassification = ToBeClassified;

        }
        field(2; "Department Name"; Text[100])
        {
            DataClassification = ToBeClassified;
        }
        field(3; "Description"; Text[150])
        {
            DataClassification = ToBeClassified;
        }
        field(4; "Head Of Department"; Code[50])
        {
            DataClassification = ToBeClassified;
        }
        field(5; "Location"; Text[100])
        {
            DataClassification = ToBeClassified;
        }
        field(6; "Phone No"; Code[20])
        {
            DataClassification = ToBeClassified;
        }
        field(7; "Email"; Text[100])
        {
            DataClassification = ToBeClassified;
        }
        field(8; "Status"; Option)
        {
            DataClassification = ToBeClassified;
            OptionMembers = Active,Inactive;
        }
    }

    keys
    {
        key(pk; "Department Code")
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