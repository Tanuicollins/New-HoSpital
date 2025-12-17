table 50270 "Patient Transfer History"
{
    DataClassification = CustomerContent;
    Caption = 'Patient Transfer History';

    fields
    {
        field(1; "Transfer No."; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Transfer No.';
        }
        field(2; "Admission No."; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Admission No.';
            TableRelation = "Admission Header"."Admission No.";
        }
        field(3; "Patient No."; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Patient No.';
        }
        field(4; "From Ward"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'From Ward';
        }
        field(5; "From Bed No."; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'From Bed No.';
        }
        field(6; "To Ward"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'To Ward';
        }
        field(7; "To Bed No."; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'To Bed No.';
        }
        field(8; "Transfer Date"; Date)
        {
            DataClassification = CustomerContent;
            Caption = 'Transfer Date';
        }
        field(9; "Transfer Time"; Time)
        {
            DataClassification = CustomerContent;
            Caption = 'Transfer Time';
        }
        field(10; "Transfer Reason"; Text[250])
        {
            DataClassification = CustomerContent;
            Caption = 'Transfer Reason';
        }
        field(11; "Transferring Physician"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Transferring Physician';
        }
        field(12; "Billing Category"; Enum "Bill Category")
        {
            DataClassification = CustomerContent;
            Caption = 'Billing Category';
        }
        field(13; "Transfer Charges"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Transfer Charges';
            DecimalPlaces = 2 : 2;
        }
        field(14; "Entered By"; Code[50])
        {
            DataClassification = CustomerContent;
            Caption = 'Entered By';
        }
    }

    keys
    {
        key(PK; "Transfer No.")
        {
            Clustered = true;
        }
        key(Admission; "Admission No.", "Transfer Date") { }
        key(Patient; "Patient No.", "Transfer Date") { }
    }
}
