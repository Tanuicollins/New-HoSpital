table 50342 "Specialist Referral"
{
    DataClassification = CustomerContent;
    Caption = 'Specialist Referral';

    fields
    {
        field(1; "Referral No."; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Referral No.';
        }
        field(2; "Visit No."; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Visit No.';
            TableRelation = Visit."Visit No.";
        }
        field(3; "Patient No."; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Patient No.';
            TableRelation = Patient."No.";
        }
        field(4; "Patient Name"; Text[100])
        {
            DataClassification = CustomerContent;
            Caption = 'Patient Name';
            Editable = false;
        }
        field(5; "Referring Doctor ID"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Referring Doctor ID';
            TableRelation = Doctor."Doctor ID";
        }
        field(6; "Referring Doctor Name"; Text[100])
        {
            DataClassification = CustomerContent;
            Caption = 'Referring Doctor Name';
            Editable = false;
        }
        field(7; "Specialty Code"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Specialty Code';
            // TableRelation = "Medical Specialty".Code;
        }
        field(8; "Specialty Description"; Text[100])
        {
            DataClassification = CustomerContent;
            Caption = 'Specialty Description';
            Editable = false;
        }
        field(9; "Referred Doctor ID"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Referred Doctor ID';
            // TableRelation = Doctor."Doctor ID" where("Specialization" = field("Specialty Code"));
        }
        field(10; "Referred Doctor Name"; Text[100])
        {
            DataClassification = CustomerContent;
            Caption = 'Referred Doctor Name';
            Editable = false;
        }
        field(11; "Referral Date"; Date)
        {
            DataClassification = CustomerContent;
            Caption = 'Referral Date';
        }
        field(12; "Referral Time"; Time)
        {
            DataClassification = CustomerContent;
            Caption = 'Referral Time';
        }
        field(13; "Urgency"; Option)
        {
            DataClassification = CustomerContent;
            Caption = 'Urgency';
            OptionMembers = "Routine","Urgent","Emergency";
            OptionCaption = 'Routine,Urgent,Emergency';
        }
        field(14; "Reason for Referral"; Text[500])
        {
            DataClassification = CustomerContent;
            Caption = 'Reason for Referral';
        }
        field(15; "Clinical Summary"; Text[1024])
        {
            DataClassification = CustomerContent;
            Caption = 'Clinical Summary';
        }
        field(16; "Relevant Findings"; Text[500])
        {
            DataClassification = CustomerContent;
            Caption = 'Relevant Findings';
        }
        field(17; "Current Medications"; Text[500])
        {
            DataClassification = CustomerContent;
            Caption = 'Current Medications';
        }
        field(18; "Allergies"; Text[250])
        {
            DataClassification = CustomerContent;
            Caption = 'Allergies';
        }
        field(19; "Investigation Results"; Text[500])
        {
            DataClassification = CustomerContent;
            Caption = 'Investigation Results';
        }
        field(20; "Specific Questions"; Text[500])
        {
            DataClassification = CustomerContent;
            Caption = 'Specific Questions';
        }
        field(21; "Appointment Date"; Date)
        {
            DataClassification = CustomerContent;
            Caption = 'Appointment Date';
        }
        field(22; "Appointment Time"; Time)
        {
            DataClassification = CustomerContent;
            Caption = 'Appointment Time';
        }
        field(23; Status; Option)
        {
            DataClassification = CustomerContent;
            Caption = 'Status';
            OptionMembers = "Pending","Scheduled","In Progress","Completed","Cancelled";
            OptionCaption = 'Pending,Scheduled,In Progress,Completed,Cancelled';
        }
        field(24; "Accepted Date"; Date)
        {
            DataClassification = CustomerContent;
            Caption = 'Accepted Date';
        }
        field(25; "Completed Date"; Date)
        {
            DataClassification = CustomerContent;
            Caption = 'Completed Date';
        }
        field(26; "Specialist Notes"; Text[1024])
        {
            DataClassification = CustomerContent;
            Caption = 'Specialist Notes';
        }
        field(27; "Recommendations"; Text[1024])
        {
            DataClassification = CustomerContent;
            Caption = 'Recommendations';
        }
        field(28; "Follow-up Required"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Follow-up Required';
        }
        field(29; "Follow-up Instructions"; Text[500])
        {
            DataClassification = CustomerContent;
            Caption = 'Follow-up Instructions';
        }
        field(30; "Created By"; Code[50])
        {
            DataClassification = EndUserIdentifiableInformation;
            Caption = 'Created By';
            Editable = false;
        }
        field(31; "Created DateTime"; DateTime)
        {
            DataClassification = EndUserIdentifiableInformation;
            Caption = 'Created DateTime';
            Editable = false;
        }
    }

    keys
    {
        key(PK; "Referral No.")
        {
            Clustered = true;
        }
        key(Patient; "Patient No.", "Referral Date")
        {
        }
        key(Doctor; "Referring Doctor ID", "Referral Date")
        {
        }
        key(Status; Status, "Referral Date")
        {
        }
        key(Specialty; "Specialty Code", Status)
        {
        }
    }

    trigger OnInsert()
    begin
        "Referral Date" := Today;
        "Referral Time" := Time;
        "Created By" := UserId;
        "Created DateTime" := CurrentDateTime;

        // Set referring doctor from current user context
        SetReferringDoctor();
    end;

    trigger OnModify()
    begin
        // Update status based on appointment date
        if ("Appointment Date" <> 0D) and (Status = Status::Pending) then
            Status := Status::Scheduled;
    end;

    local procedure SetReferringDoctor()
    var
        Doctor: Record Doctor;
        UserSetup: Record "User Setup";
    begin
        // Get doctor ID from user setup
        // if UserSetup.Get(UserId) then begin
        //     "Referring Doctor ID" := UserSetup."Doctor ID";
        //     if Doctor.Get("Referring Doctor ID") then
        //         "Referring Doctor Name" := Doctor.Name;
        // end;
    end;
}