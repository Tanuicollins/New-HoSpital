table 50323 "Prescription Order"
{
    DataClassification = ToBeClassified;

    fields
    {
        field(1; "Prescription ID"; Code[20])
        {
            DataClassification = ToBeClassified;

        }
        field(2; "Consult ID"; Code[50])
        {
            DataClassification = ToBeClassified;
        }
        field(3; "Patient No"; Code[50])
        {
            DataClassification = ToBeClassified;
        }
        field(4; "Drug Code"; Code[50])
        {
            DataClassification = ToBeClassified;
        }
        field(5; "Dosage"; Text[50])
        {
            DataClassification = ToBeClassified;
        }
        field(6; "Frequency"; Option)
        {
            DataClassification = ToBeClassified;
            OptionMembers = "Once Daily","Twice Daily","Thrice Daily";
        }
    }

    keys
    {
        key(Pk; "Prescription ID")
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