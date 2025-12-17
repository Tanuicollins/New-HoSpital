table 50330 "Radiology Result"
{
    DataClassification = ToBeClassified;

    fields
    {
        field(1; "Request ID"; Code[50])
        {
            DataClassification = ToBeClassified;

        }
        field(2; "Request No"; Code[50])
        {
            DataClassification = ToBeClassified;
        }
        field(3; "Findings"; Text[250])
        {
            DataClassification = ToBeClassified;
        }
        field(4; "Impression"; text[250])
        {
            DataClassification = ToBeClassified;
        }
        field(5; "Attachment"; Blob)
        {
            DataClassification = ToBeClassified;
        }
        field(6; "Reported By"; Code[50])
        {
            DataClassification = ToBeClassified;
        }
        field(7; "Report Date"; DateTime)
        {
            DataClassification = ToBeClassified;
        }
    }

    keys
    {
        key(Pk; "Request ID")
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