table 50371 "External Facility"
{
    DataClassification = CustomerContent;
    Caption = 'External Facility';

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
        field(3; "Facility Type"; Option)
        {
            DataClassification = CustomerContent;
            Caption = 'Facility Type';
            OptionMembers = Hospital,"Specialty Center","Diagnostic Center","Rehabilitation Center","Research Institute";
            OptionCaption = 'Hospital,Specialty Center,Diagnostic Center,Rehabilitation Center,Research Institute';
        }
        field(4; Address; Text[200])
        {
            DataClassification = CustomerContent;
            Caption = 'Address';
        }
        field(5; "Address 2"; Text[50])
        {
            DataClassification = CustomerContent;
            Caption = 'Address 2';
        }
        field(6; City; Text[30])
        {
            DataClassification = CustomerContent;
            Caption = 'City';
        }
        field(7; "Post Code"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Post Code';
        }
        field(8; "Country/Region Code"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Country/Region Code';
            TableRelation = "Country/Region";
        }
        field(9; "Phone No."; Text[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Phone No.';
        }
        field(10; "Email Address"; Text[80])
        {
            DataClassification = CustomerContent;
            Caption = 'Email Address';
        }
        field(11; "Website"; Text[80])
        {
            DataClassification = CustomerContent;
            Caption = 'Website';
        }
        field(12; "Contact Person"; Text[100])
        {
            DataClassification = CustomerContent;
            Caption = 'Contact Person';
        }
        field(13; "Contact Phone"; Text[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Contact Phone';
        }
        field(14; "Specialties Available"; Text[250])
        {
            DataClassification = CustomerContent;
            Caption = 'Specialties Available';
        }
        field(15; "Services Offered"; Text[500])
        {
            DataClassification = CustomerContent;
            Caption = 'Services Offered';
        }
        field(16; "Accreditation"; Text[100])
        {
            DataClassification = CustomerContent;
            Caption = 'Accreditation';
        }
        field(17; "Distance (km)"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Distance (km)';
            DecimalPlaces = 1;
        }
        field(18; "Travel Time (minutes)"; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'Travel Time (minutes)';
            MinValue = 0;
        }
        field(19; Status; Option)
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
        key(FacilityType; "Facility Type", Status)
        {
        }
    }
}