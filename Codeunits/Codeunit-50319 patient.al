codeunit 50319 patient
{
    procedure register(var patient1: Record Patient): Boolean
    var
        customer: Record Customer;
        registrationSuccess: Boolean;
    begin
        if not Validateregisteration(patient1) then
            exit(false);
        if not CreateCustomerFrompatient(patient1, customer) then
            exit(false)

    end;

    var
        myInt: Integer;

    local procedure Validateregisteration(patient: Record Patient): Boolean

    begin
        if patient."Customer No." <> '' then
            Error('This patient has already been registered as a customer.');
        if patient."Phone No." = '' then
            Error('Patient phone number is required for registration.');
        exit(true);

    end;

    local procedure CreateCustomerFrompatient(Patient: Record Patient; Var Customer: record customer): Boolean
    var
        Noseries: Codeunit "No. Series";
        salesSetup: Record "Sales & Receivables Setup";
    begin
        salesSetup.Get();
        salesSetup.TestField("Customer Nos.");
        Customer.Init();
        Customer."No." := Noseries.GetNextNo(salesSetup."Customer Nos.", Today, true);
        Customer.Name := Patient.Name;
        Customer.Address := Patient.Address;
        Customer."Patient No." := Patient."Phone No.";
        Customer."E-Mail" := Patient.Email;
        Customer."Gen. Bus. Posting Group" := GetHealthcareVATPostingGroup();
        Customer."Patient No." := Patient."No.";
        Customer."Is Patient" := true;
        Customer."National ID No." := Patient."National ID";
        Customer."Date of Birth" := Patient."Date of Birth";
        Customer.Gender := Patient.Gender;
        exit(Customer.Insert(true));






    end;

    local procedure GetHealthcareVATPostingGroup(): Code[50]
    var
        VaTBusinessPostingGroup: Record "VAT Business Posting Group";

    begin
        if VaTBusinessPostingGroup.Get('SERVICE') then
            exit('SERVICE')
        else
            exit('');

    end;

    local procedure UpdatePatientWithCustomer(Var Patient: record Patient; customerNo: Code[50])

    begin
        Patient."Customer No." := customerNo;
        Patient."Registration Date" := Today;
        Patient."Created By" := UserId;
        Patient."Creation DateTime" := CurrentDateTime;
        Patient.Modify(true);

    end;


    local procedure sendRegistrationConfirmation(Var Customer: Record Customer; var Patirnt: Record Patient)
    var
        Email: Codeunit Email;
        EmailMessage: Codeunit "Email Message";
        Body: Text;

    begin
        if Customer."E-Mail" = '' then
            exit;


    end;

    [TryFunction]
    local procedure TrySendEmail(var EmailMessage: Codeunit "Email Message")
    var
        Email: Codeunit Email;
    begin
        if not Email.Send(EmailMessage, Enum::"Email Scenario"::Notification) then
            Error(GetLastErrorText());

    end;




}