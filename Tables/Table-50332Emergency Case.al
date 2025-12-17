table 50332 "Emergency Case"
{
    DataClassification = ToBeClassified;

    fields
    {
        field(1; "ER Case ID"; Code[50])
        {
            DataClassification = ToBeClassified;

        }
        field(2; "patient No"; Code[50])
        {
            DataClassification = ToBeClassified;
        }
        field(3; "Arrival Mode"; Option)
        {
            DataClassification = ToBeClassified;
            OptionMembers = "Walk-in",Ambulance,Refferal;
        }
        field(4; "Arrival time"; DateTime)
        {
            DataClassification = ToBeClassified;
        }
        field(5; "Diagnosis"; Text[150])
        {
            DataClassification = ToBeClassified;
        }
        field(6; "Outcome"; Option)
        {
            DataClassification = ToBeClassified;
            OptionMembers = Admitted,Discharged,Reffered,Deceased;
        }
    }

    keys
    {
        key(Pk; "ER Case ID")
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