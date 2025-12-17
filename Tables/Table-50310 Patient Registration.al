table 50310 "Patient Registration"
{
    DataClassification = CustomerContent;
    Caption = 'Patient Registration';

    fields
    {
        field(1; "Registration No."; Code[20])
        {
            Caption = 'Registration No.';
            DataClassification = CustomerContent;
        }
        field(2; "Patient No."; Code[20])
        {
            Caption = 'Patient No.';
            DataClassification = CustomerContent;
            TableRelation = Patient;
        }
        field(3; "Patient Name"; Text[100])
        {
            Caption = 'Patient Name';
            DataClassification = CustomerContent;
        }
        field(4; "Registration Date"; Date)
        {
            Caption = 'Registration Date';
            DataClassification = CustomerContent;
        }
        field(5; Status; Option)
        {
            Caption = 'Status';
            OptionMembers = "Pending","In Progress","Completed","Cancelled";
            OptionCaption = 'Pending,In Progress,Completed,Cancelled';
            DataClassification = CustomerContent;
        }
        field(6; "Queue Position"; Integer)
        {
            Caption = 'Queue Position';
            DataClassification = CustomerContent;
        }
        field(7; "Estimated Wait Time"; Duration)
        {
            Caption = 'Estimated Wait Time';
            DataClassification = CustomerContent;
        }
        field(8; "Priority Code"; Code[10])
        {
            Caption = 'Priority Code';
            DataClassification = CustomerContent;
            // TableRelation = "Priority Setup";
        }
    }

    keys
    {
        key(PK; "Registration No.")
        {
            Clustered = true;
        }
        key(QueueOrder; "Queue Position", Status)
        {
        }
        key(PatientOrder; "Patient No.")
        {
        }
    }
}