table 50335 "Phlebotomy Request"
{
    DataClassification = CustomerContent;
    Caption = 'Phlebotomy Request';

    fields
    {
        field(1; "Request No."; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Request No.';
        }
        field(2; "Lab No."; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Lab No.';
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
        }
        field(5; "Patient Type"; Option)
        {
            DataClassification = CustomerContent;
            Caption = 'Patient Type';
            OptionMembers = Inpatient,Outpatient,Emergency,"Day Care";
            OptionCaption = 'Inpatient,Outpatient,Emergency,Day Care';
        }
        field(6; Age; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'Age';
        }
        field(7; Gender; Option)
        {
            DataClassification = CustomerContent;
            Caption = 'Gender';
            OptionMembers = Male,Female;
            OptionCaption = 'Male,Female';
        }
        field(8; "Order Date"; Date)
        {
            DataClassification = CustomerContent;
            Caption = 'Order Date';
        }
        field(9; "Order Time"; Time)
        {
            DataClassification = CustomerContent;
            Caption = 'Order Time';
        }
        field(10; "Order From"; Text[100])
        {
            DataClassification = CustomerContent;
            Caption = 'Order From';
        }
        field(11; "Requested By"; Code[50])
        {
            DataClassification = CustomerContent;
            Caption = 'Requested By';
        }
        field(12; "Collection Location"; Text[100])
        {
            DataClassification = CustomerContent;
            Caption = 'Collection Location';
        }
        field(13; "Scheduled Date"; Date)
        {
            DataClassification = CustomerContent;
            Caption = 'Scheduled Date';
        }
        field(14; "Scheduled Time"; Time)
        {
            DataClassification = CustomerContent;
            Caption = 'Scheduled Time';
        }
        field(15; "Tests Requested"; Text[250])
        {
            DataClassification = CustomerContent;
            Caption = 'Tests Requested';
        }
        field(16; "Tube Types"; Text[100])
        {
            DataClassification = CustomerContent;
            Caption = 'Tube Types';
        }
        field(17; "Volume Required"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Volume Required';
            DecimalPlaces = 2 : 2;
        }
        field(18; Status; Option)
        {
            DataClassification = CustomerContent;
            Caption = 'Status';
            OptionMembers = "Pending","Scheduled","In Progress","Collected","Failed","Cancelled";
            OptionCaption = 'Pending,Scheduled,In Progress,Collected,Failed,Cancelled';
        }
        field(19; "Assigned Phlebotomist"; Code[50])
        {
            DataClassification = CustomerContent;
            Caption = 'Assigned Phlebotomist';
        }
        field(20; "Collection Date"; Date)
        {
            DataClassification = CustomerContent;
            Caption = 'Collection Date';
        }
        field(21; "Collection Time"; Time)
        {
            DataClassification = CustomerContent;
            Caption = 'Collection Time';
        }
        field(22; "Collection Start Time"; Time)
        {
            DataClassification = CustomerContent;
            Caption = 'Collection Start Time';
        }
        field(23; "Collected By"; Code[50])
        {
            DataClassification = CustomerContent;
            Caption = 'Collected By';
        }
        field(25; "Visit No."; Code[250])
        {
            DataClassification = CustomerContent;
            Caption = 'Visit No.';
        }
        field(26; "Test Code"; Code[250])
        {
            DataClassification = CustomerContent;
            Caption = 'Test Code';
        }
        field(27; "Test Description"; Text[250])
        {
            DataClassification = CustomerContent;
            Caption = 'Test Description';
        }
        field(28; "Request Date"; Date)
        {
            DataClassification = CustomerContent;
            Caption = 'Request Date';
        }
        field(30; "Collection Status"; Option)
        {
            DataClassification = CustomerContent;
            OptionMembers = "Partial","Sample Collected","Fully Collected","Dispatched";
            OptionCaption = 'Partial,Sample Collected,Fully Collected,Dispatched';
            Caption = 'Collection Status';
        }
        field(31; "Partial Collection Date"; Date)
        {
            DataClassification = CustomerContent;
            Caption = 'Partial Collection Date';
        }
        field(32; "Partial Collection Time"; Time)
        {
            DataClassification = CustomerContent;
            Caption = 'Partial Collection Time';
        }
        field(33; "Collected Volume"; Code[50])
        {
            DataClassification = CustomerContent;
            Caption = 'Collected Volume';
        }
        field(34; "Remaining Volume"; Code[50])
        {
            DataClassification = CustomerContent;
            Caption = 'Remaining Volume';
        }
        field(35; "Request Time"; Time)
        {
            DataClassification = CustomerContent;
            Caption = 'Request Time';
        }
        field(36; "Tube Types Collected"; Code[50])
        {
            DataClassification = CustomerContent;
            Caption = 'Tube Types Collected';
        }

        // NEW FIELDS FOR COMPLETE FUNCTIONALITY
        field(37; "Collection End Time"; Time)
        {
            DataClassification = CustomerContent;
            Caption = 'Collection End Time';
        }
        field(38; "Failure Reason"; Text[250])
        {
            DataClassification = CustomerContent;
            Caption = 'Failure Reason';
        }
        field(39; "Attempts Count"; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'Attempts Count';
            MinValue = 0;
        }
        field(40; "Next Attempt Date"; Date)
        {
            DataClassification = CustomerContent;
            Caption = 'Next Attempt Date';
        }
        field(41; "Date of Birth"; Date)
        {
            DataClassification = CustomerContent;
            Caption = 'Date of Birth';
        }
        field(42; "Patient Location"; Text[100])
        {
            DataClassification = CustomerContent;
            Caption = 'Patient Location';
        }
        field(43; Priority; Option)
        {
            DataClassification = CustomerContent;
            Caption = 'Priority';
            OptionMembers = Routine,Urgent,STAT;
            OptionCaption = 'Routine,Urgent,STAT';
        }
        field(44; "Fasting Required"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Fasting Required';
        }
        field(45; "Special Instructions"; Text[500])
        {
            DataClassification = CustomerContent;
            Caption = 'Special Instructions';
        }
        field(46; "Number of Tubes"; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'Number of Tubes';
            MinValue = 0;
        }
        field(47; "Ready for Dispatch"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Ready for Dispatch';
            Editable = false;
        }
        field(48; "Results Dispatched"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Results Dispatched';
            Editable = false;
        }
        field(49; "Dispatched Date"; Date)
        {
            DataClassification = CustomerContent;
            Caption = 'Dispatched Date';
            Editable = false;
        }
        field(50; "Dispatched Time"; Time)
        {
            DataClassification = CustomerContent;
            Caption = 'Dispatched Time';
            Editable = false;
        }
        field(51; "Dispatched By"; Code[50])
        {
            DataClassification = EndUserIdentifiableInformation;
            Caption = 'Dispatched By';
            Editable = false;
        }
        field(52; "Sample Quality"; Option)
        {
            DataClassification = CustomerContent;
            Caption = 'Sample Quality';
            OptionMembers = " ",Good,Fair,Poor,Rejected;
            OptionCaption = ' ,Good,Fair,Poor,Rejected';
        }
        field(53; "Sample Condition"; Text[100])
        {
            DataClassification = CustomerContent;
            Caption = 'Sample Condition';
        }
        field(54; "Remaining Tubes"; Text[100])
        {
            DataClassification = CustomerContent;
            Caption = 'Remaining Tubes';
        }
        field(55; "Next Collection Schedule"; DateTime)
        {
            DataClassification = CustomerContent;
            Caption = 'Next Collection Schedule';
        }
        field(56; Comments; Text[500])
        {
            DataClassification = CustomerContent;
            Caption = 'Comments';
        }
        field(57; "Clinical Notes"; Text[500])
        {
            DataClassification = CustomerContent;
            Caption = 'Clinical Notes';
        }
        field(58; "Collection Quality"; Option)
        {
            DataClassification = CustomerContent;
            Caption = 'Collection Quality';
            OptionMembers = " ",Good,Fair,Poor;
            OptionCaption = ' ,Good,Fair,Poor';
        }
        field(59; "Patient Response"; Option)
        {
            DataClassification = CustomerContent;
            Caption = 'Patient Response';
            OptionMembers = " ",Cooperative,Anxious,Uncooperative;
            OptionCaption = ' ,Cooperative,Anxious,Uncooperative';
        }
        field(60; "Complications"; Text[500])
        {
            DataClassification = CustomerContent;
            Caption = 'Complications';
        }
        field(61; "Reattempt Scheduled"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Reattempt Scheduled';
        }
        field(62; "Reattempt Date"; Date)
        {
            DataClassification = CustomerContent;
            Caption = 'Reattempt Date';
        }
        field(63; "Estimated Duration"; Duration)
        {
            DataClassification = CustomerContent;
            Caption = 'Estimated Duration';
        }
        field(64; "Actual Volume Collected"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Actual Volume Collected';
            DecimalPlaces = 0 : 2;
        }
        field(65; "Authorization No."; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Authorization No.';
        }
        field(66; "Insurance Covered"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Insurance Covered';
        }
        field(67; "Standard Cost"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Standard Cost';
            DecimalPlaces = 2 : 2;
        }
        field(68; "Verification Date"; Date)
        {
            DataClassification = CustomerContent;
            Caption = 'Verification Date';
        }
        field(69; "Verified By"; Code[50])
        {
            DataClassification = CustomerContent;
            Caption = 'Verified By';
        }
        field(70; "Received Date"; Date)
        {
            DataClassification = CustomerContent;
            Caption = 'Received Date';
        }
        field(71; "Received Time"; Time)
        {
            DataClassification = CustomerContent;
            Caption = 'Received Time';
        }
        field(72; "Received By"; Code[50])
        {
            DataClassification = CustomerContent;
            Caption = 'Received By';
        }
        field(73; "Started Date"; Date)
        {
            DataClassification = CustomerContent;
            Caption = 'Started Date';
        }
        field(74; "Started Time"; Time)
        {
            DataClassification = CustomerContent;
            Caption = 'Started Time';
        }
        field(75; "Started By"; Code[50])
        {
            DataClassification = CustomerContent;
            Caption = 'Started By';
        }
        field(76; "Completed Date"; Date)
        {
            DataClassification = CustomerContent;
            Caption = 'Completed Date';
        }
        field(77; "Completed Time"; Time)
        {
            DataClassification = CustomerContent;
            Caption = 'Completed Time';
        }
        field(78; "Completed By"; Code[50])
        {
            DataClassification = CustomerContent;
            Caption = 'Completed By';
        }
        field(79; "Remaining Tubes Count"; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'Remaining Tubes Count';
            MinValue = 0;
        }
        field(80; "Collected Tubes Count"; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'Collected Tubes Count';
            MinValue = 0;
        }
    }

    keys
    {
        key(PK; "Request No.")
        {
            Clustered = true;
        }
        key(LabNo; "Lab No.") { }
        key(Patient; "Patient No.", "Order Date") { }
        key(Status; Status, "Scheduled Date") { }
        key(Scheduled; "Scheduled Date", "Scheduled Time") { }
        key(Dispatch; "Ready for Dispatch", "Results Dispatched") { }
        key(CollectionDate; "Collection Date", "Collection Time") { }
    }

    fieldgroups
    {
        fieldgroup(DropDown; "Request No.", "Patient Name", Status, "Scheduled Date")
        {
        }
        fieldgroup(Brick; "Request No.", "Patient Name", Status, "Collection Date")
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
        if "Order Date" = 0D then
            "Order Date" := Today();
        if "Order Time" = 0T then
            "Order Time" := Time();
        if "Requested By" = '' then
            "Requested By" := UserId();

    end;

    trigger OnModify()
    begin
        // Validate business rules when modifying
        // ValidateBusinessRules();
    end;

    local procedure ValidateBusinessRules()
    begin
        // Collection date cannot be before order date
        if ("Collection Date" <> 0D) and ("Order Date" <> 0D) then
            if "Collection Date" < "Order Date" then
                Error('Collection date cannot be before order date.');

        // Scheduled date cannot be before today when scheduling
        if ("Scheduled Date" <> 0D) and (Status = Status::Scheduled) then
            if "Scheduled Date" < Today() then
                Error('Scheduled date cannot be in the past.');

        // Volume validation
        if "Actual Volume Collected" > "Volume Required" then
            Error('Actual volume collected cannot exceed required volume.');

        // Dispatch validation
        if "Results Dispatched" and not "Ready for Dispatch" then
            Error('Cannot mark as dispatched if not ready for dispatch.');

        // Tube count validation
        if "Collected Tubes Count" > "Number of Tubes" then
            Error('Collected tubes cannot exceed required number of tubes.');

        if "Remaining Tubes Count" < 0 then
            Error('Remaining tubes count cannot be negative.');
    end;

    procedure UpdatePatientDetails(PatientNo: Code[20])
    var
        Patient: Record Patient;
    begin
        if Patient.Get(PatientNo) then begin
            "Patient Name" := Patient.Name;

            // Set Gender from Patient record
            case Patient.Gender of
                Patient.Gender::Male:
                    Gender := Gender::Male;
                Patient.Gender::Female:
                    Gender := Gender::Female;
            end;
            // Calculate age
            if "Date of Birth" <> 0D then
                Age := (Today() - "Date of Birth") div 365;
        end;
    end;

    procedure MarkAsReadyForDispatch()
    begin
        TestField(Status, Status::Collected);
        TestField("Sample Quality", "Sample Quality"::Good);
        "Ready for Dispatch" := true;
        "Collection Status" := "Collection Status"::"Fully Collected";
        Modify();
    end;

    procedure MarkAsDispatched()
    begin
        TestField("Ready for Dispatch", true);
        "Results Dispatched" := true;
        "Dispatched Date" := Today();
        "Dispatched Time" := Time();
        "Dispatched By" := UserId();
        "Collection Status" := "Collection Status"::Dispatched;
        Modify();
    end;

    procedure RecordPartialCollection(CollectedVolume: Decimal; TubeTypes: Text[100]; CollectedBy: Code[50])
    var
        RemainingVol: Decimal;
    begin
        "Collected Volume" := Format(CollectedVolume);
        "Tube Types Collected" := TubeTypes;
        "Collected By" := CollectedBy;
        "Partial Collection Date" := Today();
        "Partial Collection Time" := Time();
        "Collection Status" := "Collection Status"::Partial;

        // Calculate remaining volume
        if Evaluate(RemainingVol, "Remaining Volume") then
            "Remaining Volume" := Format(RemainingVol - CollectedVolume);

        Modify();
    end;

    procedure CalculateTubeCounts()
    begin
        // Calculate remaining tubes count
        "Remaining Tubes Count" := "Number of Tubes" - "Collected Tubes Count";

        if "Remaining Tubes Count" < 0 then
            "Remaining Tubes Count" := 0;

        Modify();
    end;

    procedure SetStatus(newStatus: Option)
    begin
        Status := newStatus;
        case newStatus of
            Status::Scheduled:
                begin
                    if "Scheduled Date" = 0D then
                        "Scheduled Date" := Today();
                end;
            Status::"In Progress":
                begin
                    "Collection Start Time" := Time();
                end;
            Status::Collected:
                begin
                    "Collection Date" := Today();
                    "Collection Time" := Time();
                    "Collection End Time" := Time();
                    "Collected By" := "Assigned Phlebotomist";
                end;
            Status::Failed:
                begin
                    "Attempts Count" := "Attempts Count" + 1;
                end;
        end;
        Modify();
    end;
}