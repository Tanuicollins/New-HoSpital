tableextension 50362 "Sales Line Ext" extends "Sales Line"
{
    fields
    {
        field(50100; "Medicine Code"; Code[20])
        {
            DataClassification = CustomerContent;
            TableRelation = Item; // Or your Medicine table
        }
        field(50101; "Medicine Name"; Text[100])
        {
            DataClassification = CustomerContent;
            Editable = false;
        }
        field(50102; "Generic Name"; Text[100])
        {
            DataClassification = CustomerContent;
            Editable = false;
        }
        field(50103; Strength; Text[50])
        {
            DataClassification = CustomerContent;
            Editable = false;
        }
        field(50104; "Dosage Form"; Text[30])
        {
            DataClassification = CustomerContent;
            Editable = false;
        }
        field(50105; "Dosage Instructions"; Text[250])
        {
            DataClassification = CustomerContent;
        }
        field(50106; Duration; Integer)
        {
            DataClassification = CustomerContent;
            MinValue = 0;
        }
        field(50107; "Start Date"; Date)
        {
            DataClassification = CustomerContent;
        }
        field(50108; "End Date"; Date)
        {
            DataClassification = CustomerContent;
            Editable = false;
        }
        field(50109; "Refills Allowed"; Integer)
        {
            DataClassification = CustomerContent;
            MinValue = 0;
        }
        field(50110; "Standard Price"; Decimal)
        {
            DataClassification = CustomerContent;
            Editable = false;
        }
        field(50111; "Dispensed Quantity"; Decimal)
        {
            DataClassification = CustomerContent;
            Editable = false;
        }
        field(50112; "Remaining Quantity"; Decimal)
        {
            DataClassification = CustomerContent;
            Editable = false;
        }
    }
}