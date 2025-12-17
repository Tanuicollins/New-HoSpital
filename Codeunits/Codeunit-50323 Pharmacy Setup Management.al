codeunit 50323 "Pharmacy Setup Management"
{
    procedure EnsurePharmacySetup(): Boolean
    var
        PharmacySetup: Record "Pharmacy Setup";
        NoSeries: Record "No. Series";
        NoSeriesLine: Record "No. Series Line";
        GLAccount: Record "G/L Account";
    begin
        // If setup already exists, return true
        if PharmacySetup.Get() then
            exit(true);

        // Create the setup record
        PharmacySetup.Init();
        PharmacySetup."Primary Key" := 'PHARMACY';

        // Create number series if it doesn't exist
        if not NoSeries.Get('P-RX') then begin
            NoSeries.Init();
            NoSeries.Code := 'P-RX';
            NoSeries.Description := 'Prescription Numbers';
            NoSeries."Default Nos." := true;
            NoSeries."Manual Nos." := true;
            if NoSeries.Insert() then;
        end;

        PharmacySetup."Prescription No" := 'P-RX';

        // Set default G/L accounts (use first available revenue accounts)
        if GLAccount.FindFirst() then begin
            PharmacySetup."Revenue G/L Account" := GLAccount."No.";
            PharmacySetup."Medication G/L Account" := GLAccount."No.";
            PharmacySetup."Consultation G/L Account" := GLAccount."No.";
            PharmacySetup."Service G/L Account" := GLAccount."No.";
            PharmacySetup."Test G/L Account" := GLAccount."No.";
            PharmacySetup."Other G/L Account" := GLAccount."No.";
        end;


        if PharmacySetup.Insert() then;

        // Verify the record was created
        exit(PharmacySetup.Get());
    end;
}