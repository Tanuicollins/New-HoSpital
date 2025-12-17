table 50327 "Lab Sample Line"
{
    DataClassification = ToBeClassified;

    fields
    {
        field(1; "Line No"; Integer)
        {
            DataClassification = ToBeClassified;

        }
        field(2; "Request No"; Code[50])
        {
            DataClassification = ToBeClassified;
        }
        field(3; "Test Code"; Code[50])
        {
            DataClassification = ToBeClassified;
        }
        field(4; "Priority"; Option)
        {
            DataClassification = ToBeClassified;
            OptionMembers = Routine,Urgent,Immediate;
        }
        field(5; "status"; Option)
        {
            DataClassification = ToBeClassified;
            OptionMembers = Requested,"Sample Collected","In Progress",Completed,cancelled;
        }
        field(6; "Remarks"; Text[150])
        {
            DataClassification = ToBeClassified;
        }
        field(7; "Sample Type"; Option)
        {
            DataClassification = ToBeClassified;
            OptionMembers = Blood,Urine,Stool,Swap,Other;
        }
        field(8; "Creatd By"; Code[50])
        {
            DataClassification = ToBeClassified;
        }
        field(9; "Creation DateTime"; DateTime)
        {
            DataClassification = ToBeClassified;
        }
    }

    keys
    {
        key(Pk; "Line No")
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