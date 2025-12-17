table 50353 "Medicine Setup"
{
    DataClassification = CustomerContent;
    Caption = 'Medicine Setup';

    fields
    {
        field(1; "Primary Key"; Code[10])
        {
            Caption = 'Primary Key';
            DataClassification = CustomerContent;
        }
        field(2; "Medicine Nos."; Code[20])
        {
            Caption = 'Medicine Nos.';
            DataClassification = CustomerContent;
            TableRelation = "No. Series";
        }
        field(3; "Medicine Ledger Nos."; Code[20])
        {
            Caption = 'Medicine Ledger Nos.';
            DataClassification = CustomerContent;
            TableRelation = "No. Series";
        }
        field(4; "Medicine Journal Template"; Code[10])
        {
            Caption = 'Medicine Journal Template';
            DataClassification = CustomerContent;
            TableRelation = "Item Journal Template";
        }
        field(5; "Medicine Journal Batch"; Code[10])
        {
            Caption = 'Medicine Journal Batch';
            DataClassification = CustomerContent;
            TableRelation = "Item Journal Batch".Name where("Journal Template Name" = field("Medicine Journal Template"));
        }
        field(6; "Default Storage Condition"; Enum "Storage Condition")
        {
            Caption = 'Default Storage Condition';
            DataClassification = CustomerContent;
        }
        field(7; "Default Unit of Measure"; Code[10])
        {
            Caption = 'Default Unit of Measure';
            DataClassification = CustomerContent;
            TableRelation = "Unit of Measure";
        }
        field(8; "Auto Create Ledger Entry"; Boolean)
        {
            Caption = 'Auto Create Ledger Entry';
            DataClassification = CustomerContent;
        }
        field(9; "Require Expiry Date"; Boolean)
        {
            Caption = 'Require Expiry Date';
            DataClassification = CustomerContent;
        }
        field(10; "Warn Before Expiry Days"; Integer)
        {
            Caption = 'Warn Before Expiry Days';
            DataClassification = CustomerContent;
            MinValue = 0;
        }
        field(11; "Default Costing Method"; Enum "Costing Method")
        {
            Caption = 'Default Costing Method';
            DataClassification = CustomerContent;
        }
        field(12; "Default VAT Prod. Posting Group"; Code[20])
        {
            Caption = 'Default VAT Prod. Posting Group';
            DataClassification = CustomerContent;
            TableRelation = "VAT Product Posting Group";
        }
        field(13; "Default Inventory Posting Group"; Code[20])
        {
            Caption = 'Default Inventory Posting Group';
            DataClassification = CustomerContent;
            TableRelation = "Inventory Posting Group";
        }
    }

    keys
    {
        key(PK; "Primary Key")
        {
            Clustered = true;
        }
    }

    trigger OnInsert()
    begin
        "Primary Key" := 'MEDICINE';
    end;
}