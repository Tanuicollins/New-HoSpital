table 50359 "Pharmacy Setup"
{
    Caption = 'Pharmacy Setup';
    DataClassification = ToBeClassified;
    LookupPageId = "Pharmacy Setup";
    DrillDownPageId = "Pharmacy Setup";

    fields
    {
        field(1; "Primary Key"; Code[10])
        {
            Caption = 'Primary Key';
            DataClassification = SystemMetadata;
        }
        field(10; "Prescription No"; Code[20])
        {
            Caption = 'Prescription No. Series';
            TableRelation = "No. Series";
        }
        field(20; "Default Tax %"; Decimal)
        {
            Caption = 'Default Tax %';
            DecimalPlaces = 2 : 5;
            MinValue = 0;
            MaxValue = 100;
        }
        field(30; "Default Bank Account"; Code[20])
        {
            Caption = 'Default Bank Account';
            TableRelation = "Bank Account";
        }
        field(40; "Revenue G/L Account"; Code[20])
        {
            Caption = 'Revenue G/L Account';
            TableRelation = "G/L Account"; //where("Account Type" = const(Posting));
            NotBlank = true;
        }
        field(50; "Medication G/L Account"; Code[20])
        {
            Caption = 'Medication G/L Account';
            TableRelation = "G/L Account";// where("Account Type" = const(Posting));
        }
        field(60; "Consultation G/L Account"; Code[20])
        {
            Caption = 'Consultation G/L Account';
            TableRelation = "G/L Account";// where("Account Type" = const(Posting));
        }
        field(70; "Service G/L Account"; Code[20])
        {
            Caption = 'Service G/L Account';
            TableRelation = "G/L Account";// where("Account Type" = const(Posting));
        }
        field(80; "Test G/L Account"; Code[20])
        {
            Caption = 'Test G/L Account';
            TableRelation = "G/L Account";// where("Account Type" = const(Posting));
        }
        field(90; "Other G/L Account"; Code[20])
        {
            Caption = 'Other G/L Account';
            TableRelation = "G/L Account";// where("Account Type" = const(Posting));
        }
    }

    keys
    {
        key(Key1; "Primary Key")
        {
            Clustered = true;
        }
    }

    trigger OnInsert()
    var
        Noseries: Codeunit "No. Series";
        Human: Record "Human Resources Setup";
    begin
        if "Primary Key" = '' then
            Human.Get();
        // Get Patient No. from No. Series
        // if "No." = '' then begin
        //     PatientSetup.Get();
        // human.TestField("Appointment No.");
        //     PatientSetup.TestField("Patient Nos.");
        "Primary Key" := Noseries.GetNextNo(Human."Appointment No.", 0D, true);
        //     NoSeriesMgt.InitSeries(PatientSetup."Patient Nos.", xRec."No. Series", 0D, "No.", "No. Series");
    end;
}

