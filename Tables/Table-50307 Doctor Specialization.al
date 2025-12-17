table 50307 "Doctor Specialization"
{
    DataClassification = ToBeClassified;
    Caption = 'Doctor Specialization';

    fields
    {
        field(1; Code; Code[20])
        {
            Caption = 'Code';
        }
        field(2; Description; Text[100])
        {
            Caption = 'Description';
        }
        field(3; "Department Code"; Code[20])
        {
            Caption = 'Department Code';
            // TableRelation = Department.Code;
        }
        field(4; "Average Consultation Time"; Integer)
        {
            Caption = 'Average Consultation Time (min)';
            MinValue = 5;
        }
        field(5; "Is Surgical"; Boolean)
        {
            Caption = 'Is Surgical Specialization';
        }
        field(6; "Requires Operation Theater"; Boolean)
        {
            Caption = 'Requires Operation Theater';
        }
    }

    keys
    {
        key(PK; Code)
        {
            Clustered = true;
        }
    }
}
