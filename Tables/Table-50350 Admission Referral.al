table 50350 "Admission Referral"
{
    DataClassification = CustomerContent;
    Caption = 'Admission Referral';

    fields
    {
        field(1; "Admission Referral No."; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Admission Referral No.';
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
        field(9; "Admission Type"; Option)
        {
            DataClassification = CustomerContent;
            Caption = 'Admission Type';
            OptionMembers = "Emergency","Elective","Transfer","Day Care";
            OptionCaption = 'Emergency,Elective,Transfer,Day Care';
        }
        field(10; "Admission Priority"; Option)
        {
            DataClassification = CustomerContent;
            Caption = 'Admission Priority';
            OptionMembers = "Routine","Urgent","Critical";
            OptionCaption = 'Routine,Urgent,Critical';
        }
        field(11; "Requested Ward"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Requested Ward';
            // TableRelation = Ward.Code;
        }
        field(12; "Requested Ward Name"; Text[100])
        {
            DataClassification = CustomerContent;
            Caption = 'Requested Ward Name';
            Editable = false;
        }
        field(13; "Requested Bed"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Requested Bed';
            // TableRelation = Bed.Code where("Ward Code" = field("Requested Ward"));
        }
        field(14; "Reason for Admission"; Text[500])
        {
            DataClassification = CustomerContent;
            Caption = 'Reason for Admission';
        }
        field(15; "Clinical Justification"; Text[1024])
        {
            DataClassification = CustomerContent;
            Caption = 'Clinical Justification';
        }
        field(16; "Current Condition"; Text[500])
        {
            DataClassification = CustomerContent;
            Caption = 'Current Condition';
        }
        field(17; "Vital Signs"; Text[500])
        {
            DataClassification = CustomerContent;
            Caption = 'Vital Signs';
        }
        field(18; "Diagnosis"; Text[250])
        {
            DataClassification = CustomerContent;
            Caption = 'Diagnosis';
        }
        field(19; "Treatment Given"; Text[500])
        {
            DataClassification = CustomerContent;
            Caption = 'Treatment Given';
        }
        field(20; "Investigation Results"; Text[500])
        {
            DataClassification = CustomerContent;
            Caption = 'Investigation Results';
        }
        field(21; "Allergies"; Text[250])
        {
            DataClassification = CustomerContent;
            Caption = 'Allergies';
        }
        field(22; "Current Medications"; Text[500])
        {
            DataClassification = CustomerContent;
            Caption = 'Current Medications';
        }
        field(23; "Special Instructions"; Text[500])
        {
            DataClassification = CustomerContent;
            Caption = 'Special Instructions';
        }
        field(24; "Isolation Required"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Isolation Required';
        }
        field(25; "Isolation Type"; Option)
        {
            DataClassification = CustomerContent;
            Caption = 'Isolation Type';
            OptionMembers = " ","Contact","Droplet","Airborne","Protective";
            OptionCaption = ' ,Contact,Droplet,Airborne,Protective';
        }
        field(26; "Estimated LOS"; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'Estimated Length of Stay (Days)';
            MinValue = 0;
        }
        field(27; "Insurance Preauthorization"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Insurance Preauthorization';
        }
        field(28; "Insurance Authorization No."; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Insurance Authorization No.';
        }
        field(29; "Status"; Option)
        {
            DataClassification = CustomerContent;
            Caption = 'Status';
            OptionMembers = "Pending","Approved","Bed Assigned","Admitted","Rejected","Cancelled";
            OptionCaption = 'Pending,Approved,Bed Assigned,Admitted,Rejected,Cancelled';
        }
        field(30; "Approved By"; Code[50])
        {
            DataClassification = EndUserIdentifiableInformation;
            Caption = 'Approved By';
            TableRelation = "User Setup"."User ID";
        }
        field(31; "Approval Date"; Date)
        {
            DataClassification = CustomerContent;
            Caption = 'Approval Date';
        }
        field(32; "Approval Time"; Time)
        {
            DataClassification = CustomerContent;
            Caption = 'Approval Time';
        }
        field(33; "Rejection Reason"; Text[250])
        {
            DataClassification = CustomerContent;
            Caption = 'Rejection Reason';
        }
        field(34; "Assigned Ward"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Assigned Ward';
            // TableRelation = Ward.Code;
        }
        field(35; "Assigned Ward Name"; Text[100])
        {
            DataClassification = CustomerContent;
            Caption = 'Assigned Ward Name';
            Editable = false;
        }
        field(36; "Assigned Bed"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Assigned Bed';
            // TableRelation = Bed.Code where("Ward Code" = field("Assigned Ward"));
        }
        field(37; "Admission DateTime"; DateTime)
        {
            DataClassification = CustomerContent;
            Caption = 'Admission DateTime';
        }
        field(38; "Created By"; Code[50])
        {
            DataClassification = EndUserIdentifiableInformation;
            Caption = 'Created By';
            Editable = false;
        }
        field(39; "Created DateTime"; DateTime)
        {
            DataClassification = EndUserIdentifiableInformation;
            Caption = 'Created DateTime';
            Editable = false;
        }
    }

    keys
    {
        key(PK; "Admission Referral No.")
        {
            Clustered = true;
        }
        key(Patient; "Patient No.", "Referral Date")
        {
        }
        key(Status; Status, "Referral Date")
        {
        }
        key(Doctor; "Referring Doctor ID", "Referral Date")
        {
        }
        key(Ward; "Requested Ward", Status)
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
        // Auto-update status when bed is assigned
        if ("Assigned Bed" <> '') and (Status = Status::Approved) then
            Status := Status::"Bed Assigned";

        // Auto-update status when admission datetime is set
        if ("Admission DateTime" <> 0DT) and (Status = Status::"Bed Assigned") then
            Status := Status::Admitted;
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