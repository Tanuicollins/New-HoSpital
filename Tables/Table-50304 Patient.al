table 50304 "Patient"
{
    DataClassification = CustomerContent;
    Caption = 'Patient';
    DrillDownPageId = "Registration Patient List";
    LookupPageId = "Registration Patient List";

    fields
    {
        field(1; "No."; Code[20])
        {
            Caption = 'Patient No.';
            DataClassification = CustomerContent;
            Editable = false;

            trigger OnValidate()
            begin
                // if "No." <> xRec."No." then begin
                //     PatientSetup.Get();
                //     NoSeriesMgt.TestManual(PatientSetup."Patient Nos.");
                //     "No. Series" := '';
            end;
            // end;
        }

        field(2; "No. Series"; Code[20])
        {
            Caption = 'No. Series';
            DataClassification = CustomerContent;
            TableRelation = "No. Series";
            Editable = false;
        }

        field(50102; Name; Text[100])
        {
            Caption = 'Name';
            DataClassification = CustomerContent;

            trigger OnValidate()
            begin
                if Name <> '' then
                    Name := ConvertStr(Name, ' ', ' ');

                // Update search name for better filtering
                UpdateSearchName();
            end;
        }

        field(50103; Gender; Option)
        {
            Caption = 'Gender';
            DataClassification = CustomerContent;
            OptionMembers = Male,Female,Other;
            OptionCaption = 'Male,Female,Other';
        }

        field(50104; "Date of Birth"; Date)
        {
            Caption = 'Date of Birth';
            DataClassification = CustomerContent;

            trigger OnValidate()
            begin
                if "Date of Birth" > Today then
                    FieldError("Date of Birth", 'Date of birth cannot be in the future');

                // Recalculate age when DOB changes
                CalculateAge();
            end;
        }

        field(50105; Address; Text[100])
        {
            Caption = 'Address';
            DataClassification = CustomerContent;
        }
        field(6; "Phone No."; Text[30])
        {
            Caption = 'Phone No.';
            DataClassification = CustomerContent;
            NotBlank = true;

            trigger OnValidate()
            var
                Char: DotNet Char;
                i: Integer;
                PhoneNoCannotContainLettersErr: Label 'must not contain letters';
            begin
                for i := 1 to StrLen("Phone No.") do
                    if Char.IsLetter("Phone No."[i]) then
                        FieldError("Phone No.", PhoneNoCannotContainLettersErr);

            end;
        }


        field(50107; "Email"; Text[80])
        {
            Caption = 'Email';
            DataClassification = CustomerContent;
            ExtendedDatatype = EMail;

            trigger OnValidate()
            var
                MailManagement: Codeunit "Mail Management";
            begin
                if Email <> '' then
                    MailManagement.CheckValidEmailAddress(Email);
            end;
        }

        field(50108; "SHA No."; Code[20])
        {
            Caption = 'NHIF No.';
            DataClassification = CustomerContent;

            trigger OnValidate()
            begin
                // NHIF number validation
                if "SHA No." <> '' then
                    ValidateNHIFNumber();
            end;
        }

        field(50109; "National ID"; Code[20])
        {
            Caption = 'National ID';
            DataClassification = CustomerContent;

            trigger OnValidate()
            begin
                // National ID validation
                if "National ID" <> '' then
                    ValidateNationalID();
            end;
        }

        field(50110; "Emergency Contact Name"; Text[100])
        {
            Caption = 'Emergency Contact Name';
            DataClassification = CustomerContent;
        }

        field(50111; "Emergency Contact Phone"; Text[30])
        {
            Caption = 'Emergency Contact Phone';
            DataClassification = CustomerContent;
            ExtendedDatatype = PhoneNo;

            trigger OnValidate()
            begin
                if "Emergency Contact Phone" <> '' then
                    ValidatePhoneNumber("Emergency Contact Phone");
            end;
        }

        field(50112; "Marital Status"; Option)
        {
            Caption = 'Marital Status';
            DataClassification = CustomerContent;
            OptionMembers = Single,Married,Divorced,Widowed;
            OptionCaption = 'Single,Married,Divorced,Widowed';
        }

        field(50113; "Blood Group"; Option)
        {
            Caption = 'Blood Group';
            DataClassification = CustomerContent;
            OptionMembers = "A+","A-","B+","B-","AB+","AB-","O+","O-";
            OptionCaption = 'A+,A-,B+,B-,AB+,AB-,O+,O-';
        }

        field(50114; Occupation; Text[50])
        {
            Caption = 'Occupation';
            DataClassification = CustomerContent;
        }

        field(50115; "Primary Doctor ID"; Code[20])
        {
            Caption = 'Primary Doctor ID';
            DataClassification = CustomerContent;
            TableRelation = "Resource"."No." where(Type = const(Person));
        }

        field(50116; "Registration Date"; Date)
        {
            Caption = 'Registration Date';
            DataClassification = CustomerContent;
            Editable = false;
        }

        field(50117; "Patient Status"; Option)
        {
            Caption = 'Patient Status';
            DataClassification = CustomerContent;
            OptionMembers = Active,Inactive,Deceased;
            OptionCaption = 'Active,Inactive,Deceased';
        }

        field(50118; Photo; BLOB)
        {
            Caption = 'Photo';
            DataClassification = CustomerContent;
            SubType = Bitmap;
        }

        field(50119; "Created By"; Code[50])
        {
            Caption = 'Created By';
            DataClassification = EndUserIdentifiableInformation;
            TableRelation = User."User Name";
            Editable = false;
        }

        field(50120; "Creation DateTime"; DateTime)
        {
            Caption = 'Creation DateTime';
            DataClassification = CustomerContent;
            Editable = false;
        }

        field(50121; "Age"; Integer)
        {
            Caption = 'Age';
            DataClassification = CustomerContent;
            Editable = false;
        }

        field(50122; "Emergency Contact Address"; Text[100])
        {
            Caption = 'Emergency Contact Address';
            DataClassification = CustomerContent;
        }

        field(50123; "Emergency Contact Relationship"; Option)
        {
            Caption = 'Emergency Contact Relationship';
            DataClassification = CustomerContent;
            OptionMembers = " ","Spouse","Parent","Child","Sibling","Other Relative","Friend","Other";
            OptionCaption = ' ,Spouse,Parent,Child,Sibling,Other Relative,Friend,Other';
        }


        field(50124; "Search Name"; Code[100])
        {
            Caption = 'Search Name';
            DataClassification = CustomerContent;
            Editable = false;
        }

        field(50125; "Last Modified DateTime"; DateTime)
        {
            Caption = 'Last Modified DateTime';
            DataClassification = CustomerContent;
            Editable = false;
        }

        field(50126; "Last Modified By"; Code[50])
        {
            Caption = 'Last Modified By';
            DataClassification = EndUserIdentifiableInformation;
            TableRelation = User."User Name";
            Editable = false;
        }

        field(50127; "Address 2"; Text[50])
        {
            Caption = 'Address 2';
            DataClassification = CustomerContent;
        }

        field(50128; City; Text[30])
        {
            Caption = 'City';
            DataClassification = CustomerContent;
        }

        field(50129; "Post Code"; Code[20])
        {
            Caption = 'Post Code';
            DataClassification = CustomerContent;
            TableRelation = "Post Code";
            ValidateTableRelation = false;
        }

        field(50130; County; Text[30])
        {
            Caption = 'County';
            DataClassification = CustomerContent;
        }

        field(50131; "Country/Region Code"; Code[10])
        {
            Caption = 'Country/Region Code';
            DataClassification = CustomerContent;
            TableRelation = "Country/Region";
        }

        field(50132; "Allergies"; Text[250])
        {
            Caption = 'Allergies';
            DataClassification = CustomerContent;
        }

        field(50133; "Chronic Conditions"; Text[250])
        {
            Caption = 'Chronic Conditions';
            DataClassification = CustomerContent;
        }

        field(50134; "Preferred Language"; Code[10])
        {
            Caption = 'Preferred Language';
            DataClassification = CustomerContent;
            TableRelation = Language;
        }

        field(50135; "Communication Preferences"; Option)
        {
            Caption = 'Communication Preferences';
            DataClassification = CustomerContent;
            OptionMembers = "Any","SMS","Email","Phone","Mail";
            OptionCaption = 'Any,SMS,Email,Phone,Mail';
        }

        field(50136; "Deceased Date"; Date)
        {
            Caption = 'Deceased Date';
            DataClassification = CustomerContent;

            trigger OnValidate()
            begin
                if "Deceased Date" <> 0D then begin
                    if "Deceased Date" > Today then
                        FieldError("Deceased Date", 'Deceased date cannot be in the future');

                    if ("Date of Birth" <> 0D) and ("Deceased Date" < "Date of Birth") then
                        FieldError("Deceased Date", 'Deceased date cannot be before date of birth');

                    "Patient Status" := "Patient Status"::Deceased;
                end;
            end;
        }

        field(50137; "Next of Kin Name"; Text[100])
        {
            Caption = 'Next of Kin Name';
            DataClassification = CustomerContent;
        }

        field(50138; "Next of Kin Phone"; Text[30])
        {
            Caption = 'Next of Kin Phone';
            DataClassification = CustomerContent;
            ExtendedDatatype = PhoneNo;
        }

        field(50139; "Next of Kin Relationship"; Text[30])
        {
            Caption = 'Next of Kin Relationship';
            DataClassification = CustomerContent;
        }
        field(50140; "Customer No."; Text[30])
        {
            Caption = 'Next of Kin Relationship';
            DataClassification = CustomerContent;
        }
        field(50320; "Payment Type"; Enum "Payment Type")
        {
            Caption = 'Payment Type';
            Description = 'Preferred payment method for medical services';
            ;

            // trigger OnValidate()
            // begin
            //     ValidatePaymentType();
            // end;
        }
        field(18; Status; Option)
        {
            Caption = 'Status';
            Editable = false;
            OptionMembers = Draft,Summited,"In Triage","Seen Doctor","Completed ";
            OptionCaption = 'Draft,Submitted,Under Review,Approved,Rejected';
            DataClassification = CustomerContent;

        }
    }

    keys
    {
        key(PK; "No.")
        {
            Clustered = true;
        }
        key(Name; Name)
        {
        }
        key(SearchName; "Search Name")
        {
        }
        key(NationalID; "National ID")
        {
        }
        key(NHIF; "SHA No.")
        {
        }
        key(RegistrationDate; "Registration Date")
        {
        }
        key(Status; "Patient Status")
        {
        }
        key(Doctor; "Primary Doctor ID")
        {
        }
        key(City; City)
        {
        }
        key(DOB; "Date of Birth")
        {
        }
    }

    fieldgroups
    {
        fieldgroup(DropDown; "No.", Name, "Phone No.", "Patient Status")
        {
        }
        fieldgroup(Brick; "No.", Name, "Patient Status", "Blood Group", "Age")
        {
        }
        fieldgroup(Details; "No.", Name, "Date of Birth", "Phone No.", Email, Address, "Patient Status", "Primary Doctor ID")
        {
        }
    }

    var
        // PatientSetup: Record "Patient Setup";
        // NoSeriesMgt: Codeunit NoSeriesManagement;
        Text001: Label 'Phone number must contain only numbers and optional + prefix.';
        Text002: Label 'NHIF number format is invalid.';
        Text003: Label 'National ID format is invalid.';

    trigger OnInsert()
    var
        Noseries: Codeunit "No. Series";
        Human: Record "Human Resources Setup";
    begin
        if "No." = '' then
            Human.Get();
        // Get Patient No. from No. Series
        // if "No." = '' then begin
        //     PatientSetup.Get();
        human.TestField("Patient No.");
        //     PatientSetup.TestField("Patient Nos.");
        "No." := Noseries.GetNextNo(Human."Patient No.", 0D, true);
        "Created By" := UserId;
        "Registration Date" := Today;
        "Creation DateTime" := CurrentDateTime;
        //     NoSeriesMgt.InitSeries(PatientSetup."Patient Nos.", xRec."No. Series", 0D, "No.", "No. Series");
    end;

    // Set registration date and creation details
    // "Registration Date" := Today;
    // "Created By" := UserId;
    // "Creation DateTime" := CurrentDateTime;
    // "Last Modified DateTime" := CurrentDateTime;
    // "Last Modified By" := UserId;

    // Calculate age
    // CalculateAge();

    // Update search name
    //     UpdateSearchName();

    //     // Set default status
    //     if "Patient Status" = "Patient Status"::Active then
    //         "Patient Status" := "Patient Status"::Active;
    // end;

    trigger OnModify()
    begin
        // Update last modified details
        "Last Modified DateTime" := CurrentDateTime;
        "Last Modified By" := UserId;

        // Recalculate age if Date of Birth changed
        if "Date of Birth" <> xRec."Date of Birth" then
            CalculateAge();

        // Update search name if name changed
        if Name <> xRec.Name then
            UpdateSearchName();
    end;

    trigger OnDelete()
    begin
        // Prevent deletion if patient has related records
        CheckIfCanDelete();
    end;

    local procedure CalculateAge()
    begin
        if "Date of Birth" = 0D then
            "Age" := 0
        else
            "Age" := (Today - "Date of Birth") div 365;
    end;

    local procedure UpdateSearchName()
    begin
        "Search Name" := CopyStr(Name, 1, MaxStrLen("Search Name"));
    end;

    local procedure ValidatePhoneNumber(PhoneNumber: Text[30])
    var
        i: Integer;
    begin
        if PhoneNumber = '' then
            exit;

        // Remove spaces and dashes
        PhoneNumber := DelChr(PhoneNumber, '=', ' -');

        // Check if starts with + (international format)
        if CopyStr(PhoneNumber, 1, 1) = '+' then
            PhoneNumber := CopyStr(PhoneNumber, 2);

        // Check if all remaining characters are digits
        for i := 1 to StrLen(PhoneNumber) do
            if not (PhoneNumber[i] in ['0' .. '9']) then
                Error(Text001);
    end;

    local procedure ValidateNHIFNumber()
    var
        i: Integer;
    begin
        // Basic NHIF validation - adjust based on your country's format
        if StrLen("SHA No.") < 5 then
            Error(Text002);

        // Check if contains only alphanumeric characters
        for i := 1 to StrLen("SHA No.") do
            if not ("SHA No."[i] in ['0' .. '9', 'A' .. 'Z', 'a' .. 'z']) then
                Error(Text002);
    end;

    local procedure ValidateNationalID()
    var
        i: Integer;
    begin
        // Basic National ID validation - adjust based on your country's format
        if StrLen("National ID") < 5 then
            Error(Text003);

        // Check if contains only numbers
        for i := 1 to StrLen("National ID") do
            if not ("National ID"[i] in ['0' .. '9']) then
                Error(Text003);
    end;

    local procedure CheckIfCanDelete()
    var
    // PatientVisit: Record "Patient Visit";
    // Appointment: Record Appointment;
    begin
        // Check for existing patient visits
        // PatientVisit.SetRange("Patient No.", "No.");
        // if not PatientVisit.IsEmpty then
        //     Error('Cannot delete patient with existing visits.');

        // // Check for existing appointments
        // Appointment.SetRange("Patient No.", "No.");
        // if not Appointment.IsEmpty then
        //     Error('Cannot delete patient with existing appointments.');

        // Add more checks for other related records as needed
    end;

    procedure UpdatePatientStatus(NewStatus: Option Active,Inactive,Deceased)
    begin
        "Patient Status" := NewStatus;
        Modify(true);
    end;

    procedure CalculateExactAge(): Decimal
    var
        Years: Integer;
        Months: Integer;
        Days: Integer;
    begin
        if "Date of Birth" = 0D then
            exit(0);

        CalculateAgeComponents("Date of Birth", Today, Years, Months, Days);
        exit(Years + (Months / 12) + (Days / 365));
    end;

    procedure CalculateAgeComponents(BirthDate: Date; CurrentDate: Date; var Years: Integer; var Months: Integer; var Days: Integer)
    begin
        if BirthDate > CurrentDate then begin
            Years := 0;
            Months := 0;
            Days := 0;
            exit;
        end;

        Years := CurrentDate - BirthDate;
        // Months := (Date2DMY(CurrentDate, 2) - Date2DMY(BirthDate, 2));
        Days := (Date2DMY(CurrentDate, 1) - Date2DMY(BirthDate, 1));
        Months := (Date2DMY(CurrentDate, 2) - Date2DMY(BirthDate, 2));

        if Days < 0 then begin
            Months -= 1;
            Days += Date2DMY(DMY2Date(1, Date2DMY(CurrentDate, 2), Date2DMY(CurrentDate, 3)), 1);
        end;

        if Months < 0 then begin
            Years -= 1;
            Months += 12;
        end;
    end;

    procedure HasValidContactInfo(): Boolean
    begin
        exit(("Phone No." <> '') or (Email <> ''));
    end;

    procedure GetAgeDescription(): Text[50]
    var
        Years: Integer;
        Months: Integer;
        Days: Integer;
    begin
        if "Date of Birth" = 0D then
            exit('Unknown');

        CalculateAgeComponents("Date of Birth", Today, Years, Months, Days);

        if Years < 1 then
            if Months < 1 then
                exit(StrSubstNo('%1 days old', Days))
            else
                exit(StrSubstNo('%1 months old', Months))
        else
            exit(StrSubstNo('%1 years old', Years));
    end;
}