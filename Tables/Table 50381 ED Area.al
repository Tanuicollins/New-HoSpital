table 50381 "ED Area"
{
    DataClassification = CustomerContent;
    Caption = 'ED Area';

    fields
    {
        field(1; Code; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Code';
        }
        field(2; Name; Text[100])
        {
            DataClassification = CustomerContent;
            Caption = 'Name';
        }
        field(3; "Area Type"; Option)
        {
            DataClassification = CustomerContent;
            Caption = 'Area Type';
            OptionMembers = "Triage","Resuscitation","Major Trauma","Minor Injury","Fast Track","Pediatric","Psychiatric","Observation";
            OptionCaption = 'Triage,Resuscitation,Major Trauma,Minor Injury,Fast Track,Pediatric,Psychiatric,Observation';
        }
        field(4; "Total Beds"; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'Total Beds';
            MinValue = 0;
        }
        field(5; "Available Beds"; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'Available Beds';
            Editable = false;
            MinValue = 0;
        }
        field(6; "Occupied Beds"; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'Occupied Beds';
            Editable = false;
            MinValue = 0;
        }
        field(7; "Nurse Station"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Nurse Station';
        }
        field(8; Status; Option)
        {
            DataClassification = CustomerContent;
            Caption = 'Status';
            OptionMembers = Active,Inactive,Closed;
            OptionCaption = 'Active,Inactive,Closed';
        }
    }

    keys
    {
        key(PK; Code)
        {
            Clustered = true;
        }
        key(AreaType; "Area Type", Status)
        {
        }
    }
}