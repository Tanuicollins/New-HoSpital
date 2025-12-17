table 50361 "Surgical Procedure"
{
    DataClassification = CustomerContent;
    Caption = 'Surgical Procedure';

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
        field(3; "Procedure Category"; Option)
        {
            DataClassification = CustomerContent;
            Caption = 'Procedure Category';
            OptionMembers = "Minor","Major","Intermediate","Complex";
            OptionCaption = 'Minor,Major,Intermediate,Complex';
        }
        field(4; "Specialty Code"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Specialty Code';
            // TableRelation = "Medical Specialty".Code;
        }
        field(5; "Estimated Duration"; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'Estimated Duration (Minutes)';
            MinValue = 0;
        }
        field(6; "Standard Anesthesia"; Option)
        {
            DataClassification = CustomerContent;
            Caption = 'Standard Anesthesia';
            OptionMembers = " ","Local","Regional","General","Sedation";
            OptionCaption = ' ,Local,Regional,General,Sedation';
        }
        field(7; "Theater Type"; Option)
        {
            DataClassification = CustomerContent;
            Caption = 'Theater Type';
            OptionMembers = "Standard","Minor","Major","Cardiac","Neuro","Ortho";
            OptionCaption = 'Standard,Minor,Major,Cardiac,Neuro,Ortho';
        }
        field(8; "Consent Required"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Consent Required';
        }
        field(9; "Pre-op Requirements"; Text[500])
        {
            DataClassification = CustomerContent;
            Caption = 'Pre-op Requirements';
        }
        field(10; Status; Option)
        {
            DataClassification = CustomerContent;
            Caption = 'Status';
            OptionMembers = Active,Inactive;
            OptionCaption = 'Active,Inactive';
        }
    }

    keys
    {
        key(PK; Code)
        {
            Clustered = true;
        }
        key(Specialty; "Specialty Code", Status)
        {
        }
    }
}