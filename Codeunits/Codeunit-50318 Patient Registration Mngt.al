codeunit 50318 "Patient Registration Mngt"
{
    procedure RegisterPatient(var Patient: Record Patient): Boolean
    var
        Customer: Record Customer;
        RegistrationSuccess: Boolean;
    begin
        // STEP 1: Validate if patient can be registered as customer
        if not ValidateRegistrationPrerequisites(Patient) then
            exit(false);


        // STEP 2: Create Customer record from Patient
        if not CreateCustomerFromPatient(Patient, Customer) then
            exit(false);

        // STEP 3: Update patient with customer reference
        UpdatePatientWithCustomerNo(Patient, Customer."No.");

        // STEP 4: Send registration confirmation
        SendRegistrationConfirmation(Customer, Patient);

        OnAfterPatientRegistered(Customer, Patient);

        exit(true);
    end;

    local procedure ValidateRegistrationPrerequisites(Patient: Record Patient): Boolean
    begin
        if Patient."Customer No." <> '' then
            Error('This patient has already been registered as a customer.');

        if Patient.Name = '' then
            Error('Patient name is required for registration.');

        if Patient."Phone No." = '' then
            Error('Patient phone number is required for registration.');

        exit(true);
    end;

    local procedure CreateCustomerFromPatient(Patient: Record Patient; var Customer: Record Customer): Boolean
    var
        NoSeriesMgt: Codeunit "No. Series";
        SalesSetup: Record "Sales & Receivables Setup";

    begin

        SalesSetup.Get();
        SalesSetup.TestField("Customer Nos.");

        Customer.Init();
        Customer.TransferFields(Patient);
        Customer."No." := NoSeriesMgt.GetNextNo(SalesSetup."Customer Nos.", Today, true);
        Customer.Name := Patient.Name;
        Customer.Address := Patient.Address;
        Customer."Phone No." := Patient."Phone No.";
        Customer."E-Mail" := Patient.Email;


        Customer."Gen. Bus. Posting Group" := GetHealthcareBusPostingGroup();
        Customer."VAT Bus. Posting Group" := GetHealthcareVATPostingGroup();
        Customer."Patient No." := Patient."No.";
        Customer."Is Patient" := true;
        Customer."National ID No." := Patient."National ID";
        Customer."Date of Birth" := Patient."Date of Birth";
        Customer.Gender := Patient.Gender;
        Customer."Partner Type" := Patient."Payment Type";



        exit(Customer.Insert(true));
    end;

    local procedure UpdatePatientWithCustomerNo(var Patient: Record Patient; CustomerNo: Code[20])
    begin
        Patient."Customer No." := CustomerNo;
        Patient."Registration Date" := Today;
        Patient."Created By" := UserId;
        Patient."Creation DateTime" := CurrentDateTime;
        Patient.Modify(true);
    end;

    local procedure SendRegistrationConfirmation(var Customer: Record Customer; var Patient: Record Patient)
    var
        Email: Codeunit "Email";
        EmailMessage: Codeunit "Email Message";
        Body: Text;
    begin
        if Customer."E-Mail" = '' then
            exit;

        Body := StrSubstNo(
            'Dear %1,<br><br>' +
            'Welcome to our Healthcare System! Your patient registration is complete.<br><br>' +
            '<strong>Registration Details:</strong><br>' +
            'Patient Number: <strong>%2</strong><br>' +
            'Customer Number: <strong>%3</strong><br>' +
            'Registration Date: %4<br><br>' +
            '<strong>Important:</strong> Use your Customer number for all billing and insurance communications.<br><br>' +
            'You can now:<br>' +
            '1. Schedule appointments using your customer number<br>' +
            '2. Process insurance claims<br>' +
            '3. Receive billing statements<br><br>' +
            'If you have any questions, please contact our billing department.<br><br>' +
            'Best regards,<br>' +
            'Healthcare Administration',
            Customer.Name,
            Patient."No.",
            Customer."No.",
            Format(Patient."Registration Date"));

        EmailMessage.Create(Customer."E-Mail", 'Patient Registration Confirmation - Healthcare System', Body, true);

        TrySendEmail(EmailMessage);
    end;

    [TryFunction]
    local procedure TrySendEmail(var EmailMessage: Codeunit "Email Message")
    var
        Email: Codeunit "Email";
    begin
        if not Email.Send(EmailMessage, Enum::"Email Scenario"::Notification) then
            Error(GetLastErrorText());
    end;

    local procedure GetHealthcareBusPostingGroup(): Code[20]
    var
        GenBusinessPostingGroup: Record "Gen. Business Posting Group";
    begin
        // Try to find healthcare-specific posting group
        if GenBusinessPostingGroup.Get('HEALTHCARE') then
            exit('HEALTHCARE')
        else
            exit('DOMESTIC'); // Fallback to domestic
    end;

    local procedure GetHealthcareVATPostingGroup(): Code[20]
    var
        VATBusinessPostingGroup: Record "VAT Business Posting Group";
    begin
        // Try to find healthcare-specific VAT posting group
        if VATBusinessPostingGroup.Get('SERVICE') then
            exit('SERVICE')
        else
            exit(''); // Use default
    end;

    [IntegrationEvent(false, false)]
    local procedure OnAfterPatientRegistered(var Customer: Record Customer; Patient: Record Patient)
    begin
    end;
}