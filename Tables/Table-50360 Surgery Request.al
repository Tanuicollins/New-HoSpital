table 50360 "Surgery Request"
{
    DataClassification = CustomerContent;
    Caption = 'Surgery Request';

    fields
    {
        field(1; "Surgery Request No."; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Surgery Request No.';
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
        field(5; "Requesting Doctor ID"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Requesting Doctor ID';
            TableRelation = Doctor."Doctor ID";
        }
        field(6; "Requesting Doctor Name"; Text[100])
        {
            DataClassification = CustomerContent;
            Caption = 'Requesting Doctor Name';
            Editable = false;
        }
        field(7; "Request Date"; Date)
        {
            DataClassification = CustomerContent;
            Caption = 'Request Date';
        }
        field(8; "Request Time"; Time)
        {
            DataClassification = CustomerContent;
            Caption = 'Request Time';
        }
        field(9; "Surgery Type"; Option)
        {
            DataClassification = CustomerContent;
            Caption = 'Surgery Type';
            OptionMembers = "Elective","Emergency","Urgent","Scheduled";
            OptionCaption = 'Elective,Emergency,Urgent,Scheduled';
        }
        field(10; "Surgery Priority"; Option)
        {
            DataClassification = CustomerContent;
            Caption = 'Surgery Priority';
            OptionMembers = "Routine","Urgent","Critical";
            OptionCaption = 'Routine,Urgent,Critical';
        }
        field(11; "Procedure Code"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Procedure Code';
            TableRelation = "Surgical Procedure".Code;
        }
        field(12; "Procedure Description"; Text[100])
        {
            DataClassification = CustomerContent;
            Caption = 'Procedure Description';
            Editable = false;
        }
        field(13; "Procedure Category"; Option)
        {
            DataClassification = CustomerContent;
            Caption = 'Procedure Category';
            OptionMembers = "Minor","Major","Intermediate","Complex";
            OptionCaption = 'Minor,Major,Intermediate,Complex';
        }
        field(14; "Estimated Duration"; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'Estimated Duration (Minutes)';
            MinValue = 0;
        }
        field(15; "Anesthesia Type"; Option)
        {
            DataClassification = CustomerContent;
            Caption = 'Anesthesia Type';
            OptionMembers = " ","Local","Regional","General","Sedation";
            OptionCaption = ' ,Local,Regional,General,Sedation';
        }
        field(16; "Requested Surgeon ID"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Requested Surgeon ID';
            TableRelation = Doctor."Doctor ID" where("Is Surgeon" = const(true));
        }
        field(17; "Requested Surgeon Name"; Text[100])
        {
            DataClassification = CustomerContent;
            Caption = 'Requested Surgeon Name';
            Editable = false;
        }
        field(18; "Requested Anesthesiologist ID"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Requested Anesthesiologist ID';
            // TableRelation = Doctor."Doctor ID" where("Is Anesthesiologist" = const(true));
        }
        field(19; "Requested Anesthesiologist Name"; Text[100])
        {
            DataClassification = CustomerContent;
            Caption = 'Requested Anesthesiologist Name';
            Editable = false;
        }
        field(20; "Requested Theater"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Requested Theater';
            // TableRelation = "Operating Theater".Code;
        }
        field(21; "Requested Theater Name"; Text[100])
        {
            DataClassification = CustomerContent;
            Caption = 'Requested Theater Name';
            Editable = false;
        }
        field(22; "Requested Date"; Date)
        {
            DataClassification = CustomerContent;
            Caption = 'Requested Date';
        }
        field(23; "Requested Time"; Time)
        {
            DataClassification = CustomerContent;
            Caption = 'Requested Time';
        }
        field(24; "Diagnosis"; Text[250])
        {
            DataClassification = CustomerContent;
            Caption = 'Diagnosis';
        }
        field(25; "Clinical Indication"; Text[1024])
        {
            DataClassification = CustomerContent;
            Caption = 'Clinical Indication';
        }
        field(26; "Pre-op Assessment"; Text[500])
        {
            DataClassification = CustomerContent;
            Caption = 'Pre-operative Assessment';
        }
        field(27; "Allergies"; Text[250])
        {
            DataClassification = CustomerContent;
            Caption = 'Allergies';
        }
        field(28; "Current Medications"; Text[500])
        {
            DataClassification = CustomerContent;
            Caption = 'Current Medications';
        }
        field(29; "Lab Results"; Text[500])
        {
            DataClassification = CustomerContent;
            Caption = 'Lab Results';
        }
        field(30; "Imaging Results"; Text[500])
        {
            DataClassification = CustomerContent;
            Caption = 'Imaging Results';
        }
        field(31; "Special Requirements"; Text[500])
        {
            DataClassification = CustomerContent;
            Caption = 'Special Requirements';
        }
        field(32; "Consent Obtained"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Consent Obtained';
        }
        field(33; "Consent Date"; Date)
        {
            DataClassification = CustomerContent;
            Caption = 'Consent Date';
        }
        field(34; "Blood Crossmatched"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Blood Crossmatched';
        }
        field(35; "Blood Units Required"; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'Blood Units Required';
            MinValue = 0;
        }
        field(36; "Insurance Preauthorization"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Insurance Preauthorization';
        }
        field(37; "Insurance Authorization No."; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Insurance Authorization No.';
        }
        field(38; "Status"; Option)
        {
            DataClassification = CustomerContent;
            Caption = 'Status';
            OptionMembers = "Pending","Approved","Scheduled","In Progress","Completed","Cancelled","Postponed";
            OptionCaption = 'Pending,Approved,Scheduled,In Progress,Completed,Cancelled,Postponed';
        }
        field(39; "Approved By"; Code[50])
        {
            DataClassification = EndUserIdentifiableInformation;
            Caption = 'Approved By';
            TableRelation = "User Setup"."User ID";
        }
        field(40; "Approval Date"; Date)
        {
            DataClassification = CustomerContent;
            Caption = 'Approval Date';
        }
        field(41; "Scheduled Date"; Date)
        {
            DataClassification = CustomerContent;
            Caption = 'Scheduled Date';
        }
        field(42; "Scheduled Time"; Time)
        {
            DataClassification = CustomerContent;
            Caption = 'Scheduled Time';
        }
        field(43; "Actual Start DateTime"; DateTime)
        {
            DataClassification = CustomerContent;
            Caption = 'Actual Start DateTime';
        }
        field(44; "Actual End DateTime"; DateTime)
        {
            DataClassification = CustomerContent;
            Caption = 'Actual End DateTime';
        }
        field(45; "Assigned Surgeon ID"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Assigned Surgeon ID';
            // TableRelation = Doctor."Doctor ID" where("Is Surgeon" = const(true));
        }
        field(46; "Assigned Surgeon Name"; Text[100])
        {
            DataClassification = CustomerContent;
            Caption = 'Assigned Surgeon Name';
            Editable = false;
        }
        field(47; "Assigned Anesthesiologist ID"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Assigned Anesthesiologist ID';
            // TableRelation = Doctor."Doctor ID" where("Is Anesthesiologist" = const(true));
        }
        field(48; "Assigned Anesthesiologist Name"; Text[100])
        {
            DataClassification = CustomerContent;
            Caption = 'Assigned Anesthesiologist Name';
            Editable = false;
        }
        field(49; "Assigned Theater"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Assigned Theater';
            // TableRelation = "Operating Theater".Code;
        }
        field(50; "Assigned Theater Name"; Text[100])
        {
            DataClassification = CustomerContent;
            Caption = 'Assigned Theater Name';
            Editable = false;
        }
        field(51; "Surgery Outcome"; Option)
        {
            DataClassification = CustomerContent;
            Caption = 'Surgery Outcome';
            OptionMembers = " ","Successful","Complications","Cancelled Intra-op","Converted";
            OptionCaption = ' ,Successful,Complications,Cancelled Intra-op,Converted';
        }
        field(52; "Complications"; Text[500])
        {
            DataClassification = CustomerContent;
            Caption = 'Complications';
        }
        field(53; "Post-op Instructions"; Text[1024])
        {
            DataClassification = CustomerContent;
            Caption = 'Post-operative Instructions';
        }
        field(54; "Created By"; Code[50])
        {
            DataClassification = EndUserIdentifiableInformation;
            Caption = 'Created By';
            Editable = false;
        }
        field(55; "Created DateTime"; DateTime)
        {
            DataClassification = EndUserIdentifiableInformation;
            Caption = 'Created DateTime';
            Editable = false;
        }
    }

    keys
    {
        key(PK; "Surgery Request No.")
        {
            Clustered = true;
        }
        key(Patient; "Patient No.", "Request Date")
        {
        }
        key(Status; Status, "Request Date")
        {
        }
        key(Scheduled; "Scheduled Date", Status)
        {
        }
        key(Surgeon; "Assigned Surgeon ID", "Scheduled Date")
        {
        }
    }

    trigger OnInsert()
    begin
        "Request Date" := Today;
        "Request Time" := Time;
        "Created By" := UserId;
        "Created DateTime" := CurrentDateTime;

        // Set requesting doctor from current user context
        SetRequestingDoctor();
    end;

    trigger OnModify()
    begin
        // Auto-update status when scheduled
        if ("Scheduled Date" <> 0D) and (Status = Status::Approved) then
            Status := Status::Scheduled;

        // Auto-update status when surgery starts
        if ("Actual Start DateTime" <> 0DT) and (Status = Status::Scheduled) then
            Status := Status::"In Progress";

        // Auto-update status when surgery ends
        if ("Actual End DateTime" <> 0DT) and (Status = Status::"In Progress") then
            Status := Status::Completed;
    end;

    local procedure SetRequestingDoctor()
    var
        Doctor: Record Doctor;
        UserSetup: Record "User Setup";
    begin
        // Get doctor ID from user setup
        // if UserSetup.Get(UserId) then begin
        //     "Requesting Doctor ID" := UserSetup."Doctor ID";
        //     if Doctor.Get("Requesting Doctor ID") then
        //         "Requesting Doctor Name" := Doctor.Name;
        // end;
    end;
}