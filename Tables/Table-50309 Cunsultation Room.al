table 50309 "Consultation Room"
{
    DataClassification = ToBeClassified;
    Caption = 'Consultation Room';

    fields
    {
        field(1; "Room No."; Code[20])
        {
            Caption = 'Room No.';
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
        field(4; "Room Type"; Option)
        {
            Caption = 'Room Type';
            OptionMembers = Consultation,Examination,Procedure,Therapy;
            OptionCaption = 'Consultation,Examination,Procedure,Therapy';
        }
        field(5; Status; Option)
        {
            Caption = 'Status';
            OptionMembers = Available,Occupied,Maintenance,Cleaning;
            OptionCaption = 'Available,Occupied,Maintenance,Cleaning';
        }
        field(6; "Current Appointment No."; Code[20])
        {
            Caption = 'Current Appointment No.';
            TableRelation = "Appointment Header"."Appointment No.";
        }
        field(7; "Equipment Available"; Text[250])
        {
            Caption = 'Equipment Available';
        }
    }

    keys
    {
        key(PK; "Room No.")
        {
            Clustered = true;
        }
        key(Department; "Department Code") { }
        key(Status; Status) { }
    }
}
