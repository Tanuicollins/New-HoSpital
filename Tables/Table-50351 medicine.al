table 50352 "Medicine"
{
    DataClassification = CustomerContent;
    Caption = 'Medicine';
    LookupPageId = "Medicine List";
    DrillDownPageId = "Medicine List";

    fields
    {
        field(1; "No."; Code[20])
        {
            Caption = 'No.';
            DataClassification = CustomerContent;

            // trigger OnValidate()
            // begin
            //     if "No." <> xRec."No." then begin
            //         MedicineSetup.Get();
            //         NoSeriesMgt.TestManual(MedicineSetup."Medicine Nos.");
            //         "No. Series" := '';
            //     end;
            // end;
        }

        field(2; Description; Text[100])
        {
            Caption = 'Description';
            DataClassification = CustomerContent;

            trigger OnValidate()
            begin
                "Search Description" := Description;
            end;
        }

        field(3; "Search Description"; Code[100])
        {
            Caption = 'Search Description';
            DataClassification = CustomerContent;
        }

        field(4; "Generic Name"; Text[100])
        {
            Caption = 'Generic Name';
            DataClassification = CustomerContent;
        }

        field(5; "Medicine Type"; Enum "Medicine Type")
        {
            Caption = 'Medicine Type';
            DataClassification = CustomerContent;
        }

        field(6; "Therapeutic Class"; Code[20])
        {
            Caption = 'Therapeutic Class';
            DataClassification = CustomerContent;
            TableRelation = "Therapeutic Class";
        }

        field(7; "Pharmacological Class"; Code[20])
        {
            Caption = 'Pharmacological Class';
            DataClassification = CustomerContent;
            TableRelation = "Pharmacological Class";
        }

        field(8; "Manufacturer Code"; Code[20])
        {
            Caption = 'Manufacturer Code';
            DataClassification = CustomerContent;
            TableRelation = "Medicine Manufacturer";
        }

        field(9; "Unit of Measure"; Code[10])
        {
            Caption = 'Unit of Measure';
            DataClassification = CustomerContent;
            TableRelation = "Unit of Measure";
        }

        field(10; "Base Unit of Measure"; Code[10])
        {
            Caption = 'Base Unit of Measure';
            DataClassification = CustomerContent;
            TableRelation = "Unit of Measure";
            InitValue = 'PCS';
        }

        field(11; "Shelf No."; Code[20])
        {
            Caption = 'Shelf No.';
            DataClassification = CustomerContent;
        }

        field(12; "Storage Condition"; Enum "Storage Condition")
        {
            Caption = 'Storage Condition';
            DataClassification = CustomerContent;
        }

        field(13; "Requires Refrigeration"; Boolean)
        {
            Caption = 'Requires Refrigeration';
            DataClassification = CustomerContent;
        }

        field(14; "Dosage Form"; Enum "Dosage Form")
        {
            Caption = 'Dosage Form';
            DataClassification = CustomerContent;
        }

        field(15; Strength; Text[50])
        {
            Caption = 'Strength';
            DataClassification = CustomerContent;
        }

        field(16; "Active Ingredient"; Text[100])
        {
            Caption = 'Active Ingredient';
            DataClassification = CustomerContent;
        }

        field(17; "Route of Administration"; Enum "Route of Administration")
        {
            Caption = 'Route of Administration';
            DataClassification = CustomerContent;
        }

        field(18; "Prescription Required"; Boolean)
        {
            Caption = 'Prescription Required';
            DataClassification = CustomerContent;
        }

        field(19; "Controlled Substance"; Boolean)
        {
            Caption = 'Controlled Substance';
            DataClassification = CustomerContent;
        }

        field(20; "Schedule"; Enum "Medicine Schedule")
        {
            Caption = 'Schedule';
            DataClassification = CustomerContent;
        }

        field(21; "Reorder Level"; Decimal)
        {
            Caption = 'Reorder Level';
            DataClassification = CustomerContent;
            DecimalPlaces = 0 : 5;
        }

        field(22; "Reorder Quantity"; Decimal)
        {
            Caption = 'Reorder Quantity';
            DataClassification = CustomerContent;
            DecimalPlaces = 0 : 5;
        }

        field(23; "Maximum Stock Level"; Decimal)
        {
            Caption = 'Maximum Stock Level';
            DataClassification = CustomerContent;
            DecimalPlaces = 0 : 5;
        }

        field(24; "Costing Method"; Enum "Costing Method")
        {
            Caption = 'Costing Method';
            DataClassification = CustomerContent;
        }

        field(25; "Unit Cost"; Decimal)
        {
            Caption = 'Unit Cost';
            DataClassification = CustomerContent;
            AutoFormatType = 2;
        }

        field(26; "Last Direct Cost"; Decimal)
        {
            Caption = 'Last Direct Cost';
            DataClassification = CustomerContent;
            AutoFormatType = 2;
        }

        field(27; "Standard Price"; Decimal)
        {
            Caption = 'Standard Price';
            DataClassification = CustomerContent;
            AutoFormatType = 2;
        }

        field(28; "VAT Prod. Posting Group"; Code[20])
        {
            Caption = 'VAT Prod. Posting Group';
            DataClassification = CustomerContent;
            TableRelation = "VAT Product Posting Group";
        }

        field(29; "Inventory Posting Group"; Code[20])
        {
            Caption = 'Inventory Posting Group';
            DataClassification = CustomerContent;
            TableRelation = "Inventory Posting Group";
        }

        field(30; "Gen. Prod. Posting Group"; Code[20])
        {
            Caption = 'Gen. Prod. Posting Group';
            DataClassification = CustomerContent;
            TableRelation = "Gen. Product Posting Group";
        }

        field(31; "Item Category Code"; Code[20])
        {
            Caption = 'Item Category Code';
            DataClassification = CustomerContent;
            TableRelation = "Item Category";
        }

        field(32; "Blocked"; Boolean)
        {
            Caption = 'Blocked';
            DataClassification = CustomerContent;
        }

        field(33; "Last Date Modified"; Date)
        {
            Caption = 'Last Date Modified';
            DataClassification = CustomerContent;
            Editable = false;
        }

        field(34; "No. Series"; Code[20])
        {
            Caption = 'No. Series';
            DataClassification = CustomerContent;
            Editable = false;
            TableRelation = "No. Series";
        }

        field(35; "Created By"; Code[50])
        {
            Caption = 'Created By';
            DataClassification = EndUserIdentifiableInformation;
            Editable = false;
        }

        field(36; "Created DateTime"; DateTime)
        {
            Caption = 'Created DateTime';
            DataClassification = CustomerContent;
            Editable = false;
        }

        field(37; "Last Modified By"; Code[50])
        {
            Caption = 'Last Modified By';
            DataClassification = EndUserIdentifiableInformation;
            Editable = false;
        }

        field(38; "Last Modified DateTime"; DateTime)
        {
            Caption = 'Last Modified DateTime';
            DataClassification = CustomerContent;
            Editable = false;
        }

        field(39; "Inventory"; Decimal)
        {
            Caption = 'Inventory';
            // FieldClass = FlowField;
            // CalcFormula = sum("Medicine Ledger Entry".Quantity where("Medicine No." = field("No.")));
            Editable = false;
        }

        field(40; "Picture"; Media)
        {
            Caption = 'Picture';
            DataClassification = CustomerContent;
        }
    }

    keys
    {
        key(PK; "No.")
        {
            Clustered = true;
        }
        key(Description; Description) { }
        key(SearchDescription; "Search Description") { }
        key(GenericName; "Generic Name") { }
        key(MedicineType; "Medicine Type") { }
        key(Manufacturer; "Manufacturer Code") { }
        key(TherapeuticClass; "Therapeutic Class") { }
    }

    fieldgroups
    {
        fieldgroup(DropDown; "No.", Description, "Generic Name", "Medicine Type")
        {
        }
        fieldgroup(Brick; "No.", Description, "Inventory", "Unit Cost")
        {
        }
    }

    trigger OnInsert()
    var
        Noseries: Codeunit "No. Series";
        Medicine: Record "Medicine Setup";
    begin
        if "No." = '' then
            Medicine.Get();
        // Get Patient No. from No. Series
        // if "No." = '' then begin
        //     PatientSetup.Get();
        Medicine.TestField("Medicine Nos.");
        //     PatientSetup.TestField("Patient Nos.");
        "No." := Noseries.GetNextNo(Medicine."Medicine Nos.", 0D, true);
        //     NoSeriesMgt.InitSeries(PatientSetup."Patient Nos.", xRec."No. Series", 0D, "No.", "No. Series");


        // Set default values
        if "Base Unit of Measure" = '' then
            "Base Unit of Measure" := 'PCS';
        if "Unit of Measure" = '' then
            "Unit of Measure" := "Base Unit of Measure";

        // Audit Fields
        "Created By" := UserId;
        "Created DateTime" := CurrentDateTime;
        "Last Date Modified" := Today;
    end;

    trigger OnModify()
    begin
        // Audit Fields
        "Last Modified By" := UserId;
        "Last Modified DateTime" := CurrentDateTime;
        "Last Date Modified" := Today;
    end;

    trigger OnDelete()
    begin
        TestField("Inventory", 0);
    end;

    var
        MedicineSetup: Record "Medicine Setup";
        NoSeriesMgt: Codeunit "NoSeriesManagement";

    procedure AssistEdit(): Boolean
    begin
        MedicineSetup.Get();
        MedicineSetup.TestField("Medicine Nos.");
        if NoSeriesMgt.SelectSeries(MedicineSetup."Medicine Nos.", xRec."No. Series", "No. Series") then begin
            NoSeriesMgt.SetSeries("No.");
            exit(true);
        end;
    end;
}