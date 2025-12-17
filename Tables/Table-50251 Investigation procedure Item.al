table 50251 "Investigation Procedure Item"
{
    DataClassification = CustomerContent;
    Caption = 'Investigation Procedure Item';

    fields
    {
        field(1; Code; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Code';
        }
        field(2; Description; Text[100])
        {
            DataClassification = CustomerContent;
            Caption = 'Description';
        }
        field(3; "Item Type"; Option)
        {
            DataClassification = CustomerContent;
            Caption = 'Item Type';
            OptionMembers = Investigation,Procedure,"Radiology","Laboratory","Pathology","Other";
            OptionCaption = 'Investigation,Procedure,Radiology,Laboratory,Pathology,Other';
        }
        field(4; "Default Department"; Code[30])
        {
            DataClassification = CustomerContent;
            Caption = 'Default Department';
            TableRelation = "Department Master";
        }
        field(5; "Estimated Duration"; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'Estimated Duration (min)';
            MinValue = 0;
        }
        field(6; "Standard Cost"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Standard Cost';
            DecimalPlaces = 2;
        }
        field(7; "Active"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Active';
        }
        field(8; "Special Instructions"; Text[250])
        {
            DataClassification = CustomerContent;
            Caption = 'Special Instructions';
        }
        field(9; "Preparation Required"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Preparation Required';
        }
        field(10; "Preparation Instructions"; Text[250])
        {
            DataClassification = CustomerContent;
            Caption = 'Preparation Instructions';
        }
    }

    keys
    {
        key(PK; Code)
        {
            Clustered = true;
        }
        key(Description; Description)
        {
        }
        key(Type; "Item Type")
        {
        }
    }

    fieldgroups
    {
        fieldgroup(DropDown; Code, Description, "Item Type")
        {
        }
        fieldgroup(Brick; Code, Description, "Standard Cost")
        {
        }
    }
    trigger OnInsert()
    var
        Noseries: Codeunit "No. Series";
        Human: Record "Human Resources Setup";
    begin
        if "Code" = '' then
            Human.Get();
        // Get Patient No. from No. Series
        // if "No." = '' then begin
        //     PatientSetup.Get();
        human.TestField("Code");
        //     PatientSetup.TestField("Patient Nos.");
        "Code" := Noseries.GetNextNo(Human.Code, 0D, true);
        //     NoSeriesMgt.InitSeries(PatientSetup."Patient Nos.", xRec."No. Series", 0D, "No.", "No. Series");
    end;
}