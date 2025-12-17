table 50319 "Doctor Master"
{
    DataClassification = ToBeClassified;

    fields
    {
        field(1; "Doctor ID"; Code[20])
        {
            DataClassification = ToBeClassified;

        }
        field(2; " Full Name"; Text[100])
        {
            DataClassification = ToBeClassified;
        }
        field(3; Gender; option)
        {
            DataClassification = ToBeClassified;
            OptionMembers = Male,Female,Other;
        }
        field(4; "Date Of Birth"; Date)
        {
            DataClassification = ToBeClassified;
        }
        field(5; "Department"; Code[30])
        {
            DataClassification = ToBeClassified;
        }
        field(6; "Phone No"; Code[50])
        {
            DataClassification = ToBeClassified;
        }
        field(7; "Email"; Text[100])
        {
            DataClassification = ToBeClassified;
        }
        field(8; "License No"; Blob)
        {
            DataClassification = ToBeClassified;
        }
        field(9; "Joining Date"; Date)
        {
            DataClassification = ToBeClassified;
        }
        field(10; "Status"; Option)
        {
            DataClassification = ToBeClassified;
            OptionMembers = Active,Onleave,Retired,Suspended;
        }
        field(11; "Created By"; Code[50])
        {
            DataClassification = ToBeClassified;
        }
        field(12; "Creation Date"; DateTime)
        {
            DataClassification = ToBeClassified;
        }
    }

    keys
    {
        key(pk; "Doctor ID")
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