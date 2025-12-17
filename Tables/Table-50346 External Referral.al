table 50346 "External Referral"
{
    DataClassification = CustomerContent;
    Caption = 'External Referral';

    fields
    {
        field(1; "External Referral No."; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'External Referral No.';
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
        field(7; "Referral Date"; Date)
        {
            DataClassification = CustomerContent;
            Caption = 'Referral Date';
        }
        field(8; "Referral Time"; Time)
        {
            DataClassification = CustomerContent;
            Caption = 'Referral Time';
        }
        field(9; "External Facility Code"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'External Facility Code';
            TableRelation = "External Facility".Code;
        }
        field(10; "External Facility Name"; Text[100])
        {
            DataClassification = CustomerContent;
            Caption = 'External Facility Name';
            Editable = false;
        }
        field(11; "External Facility Address"; Text[200])
        {
            DataClassification = CustomerContent;
            Caption = 'External Facility Address';
            Editable = false;
        }
        field(12; "External Facility Phone"; Text[20])
        {
            DataClassification = CustomerContent;
            Caption = 'External Facility Phone';
            Editable = false;
        }
        field(13; "Contact Person"; Text[100])
        {
            DataClassification = CustomerContent;
            Caption = 'Contact Person';
        }
        field(14; "Contact Phone"; Text[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Contact Phone';
        }
        field(15; "Referral Reason"; Option)
        {
            DataClassification = CustomerContent;
            Caption = 'Referral Reason';
            OptionMembers = "Specialized Care","Advanced Diagnostics","Unavailable Service","Patient Preference","Insurance Requirement","Second Opinion";
            OptionCaption = 'Specialized Care,Advanced Diagnostics,Unavailable Service,Patient Preference,Insurance Requirement,Second Opinion';
        }
        field(16; "Referral Specialty"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Referral Specialty';
            // TableRelation = "Medical Specialty".Code;
        }
        field(17; "Referral Specialty Description"; Text[100])
        {
            DataClassification = CustomerContent;
            Caption = 'Referral Specialty Description';
            Editable = false;
        }
        field(18; "Urgency"; Option)
        {
            DataClassification = CustomerContent;
            Caption = 'Urgency';
            OptionMembers = "Routine","Urgent","Emergency";
            OptionCaption = 'Routine,Urgent,Emergency';
        }
        field(19; "Clinical Summary"; Text[1024])
        {
            DataClassification = CustomerContent;
            Caption = 'Clinical Summary';
        }
        field(20; "Reason for Referral"; Text[500])
        {
            DataClassification = CustomerContent;
            Caption = 'Reason for Referral';
        }
        field(21; "Relevant Findings"; Text[500])
        {
            DataClassification = CustomerContent;
            Caption = 'Relevant Findings';
        }
        field(22; "Current Medications"; Text[500])
        {
            DataClassification = CustomerContent;
            Caption = 'Current Medications';
        }
        field(23; "Allergies"; Text[250])
        {
            DataClassification = CustomerContent;
            Caption = 'Allergies';
        }
        field(24; "Investigation Results"; Text[500])
        {
            DataClassification = CustomerContent;
            Caption = 'Investigation Results';
        }
        field(25; "Specific Questions"; Text[500])
        {
            DataClassification = CustomerContent;
            Caption = 'Specific Questions';
        }
        field(26; "Treatment Given"; Text[500])
        {
            DataClassification = CustomerContent;
            Caption = 'Treatment Given';
        }
        field(27; "Medical Records Sent"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Medical Records Sent';
        }
        field(28; "Records Sent Date"; Date)
        {
            DataClassification = CustomerContent;
            Caption = 'Records Sent Date';
        }
        field(29; "Appointment Date"; Date)
        {
            DataClassification = CustomerContent;
            Caption = 'Appointment Date';
        }
        field(30; "Appointment Time"; Time)
        {
            DataClassification = CustomerContent;
            Caption = 'Appointment Time';
        }
        field(31; "Transportation Arranged"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Transportation Arranged';
        }
        field(32; "Transportation Type"; Option)
        {
            DataClassification = CustomerContent;
            Caption = 'Transportation Type';
            OptionMembers = " ","Ambulance","Private Vehicle","Hospital Transport","Air Ambulance";
            OptionCaption = ' ,Ambulance,Private Vehicle,Hospital Transport,Air Ambulance';
        }
        field(33; "Insurance Coverage"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Insurance Coverage';
        }
        field(34; "Insurance Authorization No."; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Insurance Authorization No.';
        }
        field(35; "Estimated Cost"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Estimated Cost';
        }
        field(36; "Patient Accepted"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Patient Accepted Referral';
        }
        field(37; "Status"; Option)
        {
            DataClassification = CustomerContent;
            Caption = 'Status';
            OptionMembers = "Draft","Submitted","Accepted","Rejected","In Progress","Completed","Cancelled";
            OptionCaption = 'Draft,Submitted,Accepted,Rejected,In Progress,Completed,Cancelled';
        }
        field(38; "External Reference No."; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'External Reference No.';
        }
        field(39; "Follow-up Required"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Follow-up Required';
        }
        field(40; "Follow-up Date"; Date)
        {
            DataClassification = CustomerContent;
            Caption = 'Follow-up Date';
        }
        field(41; "Outcome Notes"; Text[1024])
        {
            DataClassification = CustomerContent;
            Caption = 'Outcome Notes';
        }
        field(42; "Created By"; Code[50])
        {
            DataClassification = EndUserIdentifiableInformation;
            Caption = 'Created By';
            Editable = false;
        }
        field(43; "Created DateTime"; DateTime)
        {
            DataClassification = EndUserIdentifiableInformation;
            Caption = 'Created DateTime';
            Editable = false;
        }
    }

    keys
    {
        key(PK; "External Referral No.")
        {
            Clustered = true;
        }
        key(Patient; "Patient No.", "Referral Date")
        {
        }
        key(Status; Status, "Referral Date")
        {
        }
        key(Facility; "External Facility Code", Status)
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
        // Auto-update status when appointment is scheduled
        if ("Appointment Date" <> 0D) and (Status = Status::Accepted) then
            Status := Status::"In Progress";
    end;

    local procedure SetReferringDoctor()
    var
        Doctor: Record Doctor;
        UserSetup: Record "User Setup";
    begin
        // // Get doctor ID from user setup
        // if UserSetup.Get(UserId) then begin
        //     "Referring Doctor ID" := UserSetup."Doctor ID";
        //     if Doctor.Get("Referring Doctor ID") then
        //         "Referring Doctor Name" := Doctor.Name;
        // end;
    end;
}