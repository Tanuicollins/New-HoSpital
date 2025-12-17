table 50377 "Radiology Request"
{
    DataClassification = CustomerContent;
    Caption = 'Radiology Request';

    fields
    {
        field(1; "Request No."; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Request No.';
        }
        field(2; "Patient No."; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Patient No.';
            TableRelation = Patient."No.";
        }
        field(3; "Patient Name"; Text[100])
        {
            DataClassification = CustomerContent;
            Caption = 'Patient Name';
        }
        field(4; "Procedure Code"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Procedure Code';
            // TableRelation = "Radiology Procedure";
        }
        field(5; "Procedure Description"; Text[100])
        {
            DataClassification = CustomerContent;
            Caption = 'Procedure Description';
        }
        field(6; "Request Date"; Date)
        {
            DataClassification = CustomerContent;
            Caption = 'Request Date';
        }
        field(7; "Requested By"; Code[50])
        {
            DataClassification = CustomerContent;
            Caption = 'Requested By';
        }
        field(8; Status; Option)
        {
            DataClassification = CustomerContent;
            Caption = 'Status';
            OptionMembers = "Pending","Scheduled","In Progress","Completed","Cancelled","Report Ready";
            OptionCaption = 'Pending,Scheduled,In Progress,Completed,Cancelled,Report Ready';
        }
        field(9; Priority; Option)
        {
            DataClassification = CustomerContent;
            Caption = 'Priority';
            OptionMembers = Routine,Urgent,STAT;
            OptionCaption = 'Routine,Urgent,STAT';
        }
        field(10; "Scheduled Date"; Date)
        {
            DataClassification = CustomerContent;
            Caption = 'Scheduled Date';
        }
        field(11; "Scheduled Time"; Time)
        {
            DataClassification = CustomerContent;
            Caption = 'Scheduled Time';
        }
        field(12; "Completed Date"; Date)
        {
            DataClassification = CustomerContent;
            Caption = 'Completed Date';
        }
        field(13; "Completed Time"; Time)
        {
            DataClassification = CustomerContent;
            Caption = 'Completed Time';
        }
        field(14; "Procedure Type"; Option)
        {
            DataClassification = CustomerContent;
            Caption = 'Procedure Type';
            OptionMembers = XRay,CTScan,MRI,Ultrasound,Mammography,"Nuclear Medicine",Fluoroscopy;
            OptionCaption = 'X-Ray,CT Scan,MRI,Ultrasound,Mammography,Nuclear Medicine,Fluoroscopy';
        }
        field(15; "Body Part"; Text[100])
        {
            DataClassification = CustomerContent;
            Caption = 'Body Part';
        }
        field(16; "Clinical Information"; Text[500])
        {
            DataClassification = CustomerContent;
            Caption = 'Clinical Information';
        }
        field(17; "Radiologist"; Code[50])
        {
            DataClassification = CustomerContent;
            Caption = 'Radiologist';
        }
        field(18; "Technician"; Code[50])
        {
            DataClassification = CustomerContent;
            Caption = 'Technician';
        }
        field(19; "Contrast Used"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Contrast Used';
        }
        field(20; "Contrast Type"; Text[50])
        {
            DataClassification = CustomerContent;
            Caption = 'Contrast Type';
        }
        field(21; "Radiation Dose"; Text[50])
        {
            DataClassification = CustomerContent;
            Caption = 'Radiation Dose';
        }
        field(22; "Duration"; Duration)
        {
            DataClassification = CustomerContent;
            Caption = 'Duration';
        }
        field(23; "Results Description"; Text[1000])
        {
            DataClassification = CustomerContent;
            Caption = 'Results Description';
        }
        field(24; "Findings"; Text[1000])
        {
            DataClassification = CustomerContent;
            Caption = 'Findings';
        }
        field(25; "Impression"; Text[1000])
        {
            DataClassification = CustomerContent;
            Caption = 'Impression';
        }
        field(26; "Report Verified By"; Code[50])
        {
            DataClassification = CustomerContent;
            Caption = 'Report Verified By';
        }
        field(27; "Report Verification Date"; Date)
        {
            DataClassification = CustomerContent;
            Caption = 'Report Verification Date';
        }
        field(28; "Ready for Dispatch"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Ready for Dispatch';
            Editable = false;
        }
        field(29; "Results Dispatched"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Results Dispatched';
            Editable = false;
        }
        field(30; "Dispatched Date"; Date)
        {
            DataClassification = CustomerContent;
            Caption = 'Dispatched Date';
            Editable = false;
        }
        field(31; "Dispatched Time"; Time)
        {
            DataClassification = CustomerContent;
            Caption = 'Dispatched Time';
            Editable = false;
        }
        field(32; "Dispatched By"; Code[50])
        {
            DataClassification = EndUserIdentifiableInformation;
            Caption = 'Dispatched By';
            Editable = false;
        }
        field(33; "Patient Location"; Text[100])
        {
            DataClassification = CustomerContent;
            Caption = 'Patient Location';
        }
        field(34; "Order From"; Text[100])
        {
            DataClassification = CustomerContent;
            Caption = 'Order From';
        }
        field(35; "Special Instructions"; Text[500])
        {
            DataClassification = CustomerContent;
            Caption = 'Special Instructions';
        }
        field(36; "Visit No."; Code[50])
        {
            DataClassification = CustomerContent;
            Caption = 'Comments';
        }
    }

    keys
    {
        key(PK; "Request No.")
        {
            Clustered = true;
        }
        key(Patient; "Patient No.", "Request Date") { }
        key(Status; Status, "Scheduled Date") { }
        key(Scheduled; "Scheduled Date", "Scheduled Time") { }
        key(Procedur; "Procedure Code", "Request Date") { }
    }

    fieldgroups
    {
        fieldgroup(DropDown; "Request No.", "Patient Name", Status, "Scheduled Date")
        {
        }
        fieldgroup(Brick; "Request No.", "Patient Name", Status, "Procedure Description")
        {
        }
    }


    trigger OnInsert()
    var
        Noseries: Codeunit "No. Series";
        Human: Record "Human Resources Setup";
    begin
        if "Request No." = '' then begin
            Human.Get();
            Human.TestField("Request No.");
            "Request No." := Noseries.GetNextNo(Human."Request No.", 0D, true);
        end;

        // Set default values


    end;

    procedure ProcessRequest()
    begin
        TestField(Status, Status::Pending);
        Status := Status::Scheduled;
        Modify();
    end;

    procedure CompleteRequest()
    begin
        TestField(Status, Status::"In Progress");
        Status := Status::Completed;
        "Completed Date" := Today();
        "Completed Time" := Time();
        Modify();
    end;

    procedure MarkAsReportReady()
    begin
        TestField(Status, Status::Completed);
        Status := Status::"Report Ready";
        "Ready for Dispatch" := true;
        Modify();
    end;

    procedure DispatchResults()
    begin
        TestField("Ready for Dispatch", true);
        "Results Dispatched" := true;
        "Dispatched Date" := Today();
        "Dispatched Time" := Time();
        "Dispatched By" := UserId();
        Modify();
    end;

    // procedure ViewResults()
    // var
    //     RadiologyResults: Page "Radiology Results";
    // begin
    //     // This would open a page showing detailed results
    //     Message('Viewing results for request %1', "Request No.");
    // end;
}