tableextension 50360 "Sales Header Ext" extends "Sales Header"
{
    fields
    {
        field(50100; "Patient No."; Code[20])
        {
            DataClassification = CustomerContent;
            TableRelation = Customer; // Or your Patient table
        }
        field(50101; "Prescription No."; Text[100])
        {
            DataClassification = CustomerContent;
            Editable = false;
        }
        field(50102; "Physician No."; Code[20])
        {
            DataClassification = CustomerContent;
            TableRelation = Resource where(Type = const(Person)); // Or your Physician table
        }
        field(50103; "Physician Name"; Text[100])
        {
            DataClassification = CustomerContent;
            Editable = false;
        }
        field(50104; "Prescription Date"; Date)
        {
            DataClassification = CustomerContent;
        }
        field(50105; "Total Amount"; Decimal)
        {
            DataClassification = CustomerContent;
            Editable = false;
        }
    }
}
