table 50318 Visit
{
    DataClassification = CustomerContent;
    Caption = 'Visit';
    DrillDownPageId = "Patient Visit History";
    LookupPageId = "Patient Visit History";

    fields
    {
        field(1; "Visit No."; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Visit No.';
            Description = 'Primary Key';

            trigger OnValidate()
            begin
                if "Visit No." <> xRec."Visit No." then begin
                    NoSeriesMgt.TestManual(GetNoSeriesCode());
                    "No. Series" := '';
                end;
            end;
        }

        field(2; "Patient No."; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Patient No.';
            TableRelation = Patient."No.";
            Description = 'Foreign Key → Patient Header';

            trigger OnValidate()
            var
                Patient: Record Patient;
            begin
                if "Patient No." <> xRec."Patient No." then begin
                    if Patient.Get("Patient No.") then
                        "Patient Name" := Patient.Name
                    else
                        "Patient Name" := '';
                end;
            end;
        }

        field(3; "Patient Name"; Text[100])
        {
            DataClassification = CustomerContent;
            Caption = 'Patient Name';
            Editable = false;
        }

        field(4; "Visit Type"; Option)
        {
            DataClassification = CustomerContent;
            Caption = 'Visit Type';
            OptionMembers = Outpatient,Inpatient,Emergency;
            OptionCaption = 'Outpatient,Inpatient,Emergency';
        }

        field(5; "Department"; Code[30])
        {
            DataClassification = CustomerContent;
            Caption = 'Department';
            // TableRelation = Department.Code;
            Description = 'Linked to Department Setup';
        }

        field(6; "Doctor ID"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Doctor ID';
            TableRelation = Doctor."Doctor ID";
            Description = 'Linked to Doctor Table';

            trigger OnValidate()
            var
                Doctor: Record Doctor;
            begin
                if "Doctor ID" <> xRec."Doctor ID" then begin
                    if Doctor.Get("Doctor ID") then
                        "Doctor Name" := Doctor.Name
                    else
                        "Doctor Name" := '';
                end;
            end;
        }

        field(7; "Doctor Name"; Text[100])
        {
            DataClassification = CustomerContent;
            Caption = 'Doctor Name';
            Editable = false;
        }

        field(8; "Visit Date/Time"; DateTime)
        {
            DataClassification = CustomerContent;
            Caption = 'Visit Date/Time';
        }

        field(9; "Chief Complaint"; Text[250])
        {
            DataClassification = CustomerContent;
            Caption = 'Chief Complaint';
            Description = 'Presenting problem';
        }

        field(10; "Diagnosis"; Text[250])
        {
            DataClassification = CustomerContent;
            Caption = 'Diagnosis';
            Description = 'Preliminary or confirmed';
        }

        field(11; "Treatment Summary"; Text[250])
        {
            DataClassification = CustomerContent;
            Caption = 'Treatment Summary';
            Description = 'Medications or procedures';
        }

        field(12; "Status"; Option)
        {
            DataClassification = CustomerContent;
            Caption = 'Status';
            OptionMembers = Open,"In Progress",Completed,Cancelled;
            OptionCaption = 'Open,In Progress,Completed,Cancelled';
        }

        field(13; "Referred From"; Code[30])
        {
            DataClassification = CustomerContent;
            Caption = 'Referred From';
            // Description = 'Optional: Source facility or department';
            // TableRelation = "Source Facility".Code;
        }

        field(14; "Next Appointment Date"; Date)
        {
            DataClassification = CustomerContent;
            Caption = 'Next Appointment Date';
            Description = 'Optional: Follow-up scheduling';
        }

        field(15; "No. Series"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'No. Series';
            Editable = false;
            TableRelation = "No. Series";
        }

        field(16; "Created By"; Code[50])
        {
            DataClassification = EndUserIdentifiableInformation;
            Caption = 'Created By';
            Editable = false;
        }

        field(17; "Creation DateTime"; DateTime)
        {
            DataClassification = EndUserIdentifiableInformation;
            Caption = 'Creation DateTime';
            Editable = false;
        }

        field(18; "Last Modified By"; Code[50])
        {
            DataClassification = EndUserIdentifiableInformation;
            Caption = 'Last Modified By';
            Editable = false;
        }

        field(19; "Last Modified DateTime"; DateTime)
        {
            DataClassification = EndUserIdentifiableInformation;
            Caption = 'Last Modified DateTime';
            Editable = false;
        }
        // Add these fields to your Visit table
        field(50213; "Patient Age"; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'Patient Age';
            Editable = false;
        }

        field(50214; "Assigned User"; Code[50])
        {
            DataClassification = EndUserIdentifiableInformation;
            Caption = 'Assigned User';
            TableRelation = "User Setup"."User ID";
        }

        field(50215; "Billing Status"; Option)
        {
            DataClassification = CustomerContent;
            Caption = 'Billing Status';
            OptionMembers = "Not Started","Pending","Partially Paid",Paid,Cancelled;
            OptionCaption = 'Not Started,Pending,Partially Paid,Paid,Cancelled';
        }

        field(50216; "Visit Complete DateTime"; DateTime)
        {
            DataClassification = CustomerContent;
            Caption = 'Visit Complete DateTime';
        }

        field(50217; "Doctor Acknowledgement DateTime"; DateTime)
        {
            DataClassification = CustomerContent;
            Caption = 'Doctor Acknowledgement DateTime';
            Description = 'When doctor acknowledged receiving the patient';
        }
        // Add these fields to your Visit table for clinical assessment
        field(50218; Weight; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Weight (kg)';
            DecimalPlaces = 1;
            MinValue = 0;
        }

        field(50219; Height; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Height (cm)';
            DecimalPlaces = 1;
            MinValue = 0;
        }

        field(50220; BMI; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'BMI';
            DecimalPlaces = 1;
            Editable = false;
        }

        field(50221; Temperature; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Temperature (°C)';
            DecimalPlaces = 1;
        }

        field(50222; "Heart Rate"; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'Heart Rate';
            MinValue = 0;
        }

        field(50223; "Respiratory Rate"; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'Respiratory Rate';
            MinValue = 0;
        }

        field(50224; "Blood Sugar"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Blood Sugar';
            DecimalPlaces = 1;
        }

        field(50225; "Blood Sugar Type"; Option)
        {
            DataClassification = CustomerContent;
            Caption = 'Blood Sugar Type';
            OptionMembers = " ","Fasting","Random","Postprandial";
            OptionCaption = ' ,Fasting,Random,Postprandial';
        }

        field(50226; "Blood Pressure Systolic"; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'BP Systolic';
            MinValue = 0;
        }

        field(50227; "Blood Pressure Diastolic"; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'BP Diastolic';
            MinValue = 0;
        }

        field(50228; Trauma; Text[250])
        {
            DataClassification = CustomerContent;
            Caption = 'Trauma Assessment';
        }

        field(50229; Mobility; Option)
        {
            DataClassification = CustomerContent;
            Caption = 'Mobility';
            OptionMembers = " ","Independent","With Assistance","Wheelchair","Bedridden";
            OptionCaption = ' ,Independent,With Assistance,Wheelchair,Bedridden';
        }

        field(50230; Urine; Text[250])
        {
            DataClassification = CustomerContent;
            Caption = 'Urine Analysis';
        }

        field(50231; "Oxygen Saturation"; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'Oxygen Saturation';
            MinValue = 0;
            MaxValue = 100;
        }

        field(50232; "Clinical Notes"; Text[500])
        {
            DataClassification = CustomerContent;
            Caption = 'Clinical Notes';
        }

        field(50233; "Clinical Assessment Complete"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Clinical Assessment Complete';
        }
        // Add these fields to your Visit table
        field(50234; "Is Follow-up"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Is Follow-up';
        }

        field(50235; "Original Visit No."; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Original Visit No.';
            TableRelation = Visit."Visit No.";
        }

        field(50236; "Original Visit Date"; Date)
        {
            DataClassification = CustomerContent;
            Caption = 'Original Visit Date';
        }

        field(50237; "Original Diagnosis"; Text[250])
        {
            DataClassification = CustomerContent;
            Caption = 'Original Diagnosis';
        }

        field(50238; "Follow-up Reason"; Text[100])
        {
            DataClassification = CustomerContent;
            Caption = 'Follow-up Reason';
        }

        field(50239; "Follow-up Date"; Date)
        {
            DataClassification = CustomerContent;
            Caption = 'Follow-up Date';
        }

        field(50240; "Follow-up Status"; Option)
        {
            DataClassification = CustomerContent;
            Caption = 'Follow-up Status';
            OptionMembers = " ","Pending","Completed","Cancelled","No Show";
            OptionCaption = ' ,Pending,Completed,Cancelled,No Show';
        }

        field(50241; "Follow-up Start DateTime"; DateTime)
        {
            DataClassification = CustomerContent;
            Caption = 'Follow-up Start DateTime';
        }

        field(50242; "Follow-up Complete DateTime"; DateTime)
        {
            DataClassification = CustomerContent;
            Caption = 'Follow-up Complete DateTime';
        }

        field(50243; "Waiting Time"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Waiting Time (minutes)';
            DecimalPlaces = 1;
            Editable = false;
        }

        field(50244; Urgency; Option)
        {
            DataClassification = CustomerContent;
            Caption = 'Urgency';
            OptionMembers = " ","Low","Medium","High","Critical";
            OptionCaption = ' ,Low,Medium,High,Critical';
        }

        field(50245; "Triage Notes"; Text[250])
        {
            DataClassification = CustomerContent;
            Caption = 'Triage Notes';
        }

        field(50246; "Consultation Start DateTime"; DateTime)
        {
            DataClassification = CustomerContent;
            Caption = 'Consultation Start DateTime';
        }

        field(50247; "Days Since Original"; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'Days Since Original Visit';
            Editable = false;
        }

        field(50248; "Cancellation Reason"; Text[100])
        {
            DataClassification = CustomerContent;
            Caption = 'Cancellation Reason';
        }
        // Add these missing fields to your Visit table
        field(50249; "Vital Signs"; Text[500])
        {
            DataClassification = CustomerContent;
            Caption = 'Vital Signs';
            Description = 'Recorded vital signs measurements';
        }

        field(50250; "Allergies"; Text[250])
        {
            DataClassification = CustomerContent;
            Caption = 'Allergies';
            Description = 'Patient allergies and reactions';
        }

        field(50251; "Medical History"; Text[500])
        {
            DataClassification = CustomerContent;
            Caption = 'Medical History';
            Description = 'Relevant medical history';
        }

        field(50252; "Consultation End DateTime"; DateTime)
        {
            DataClassification = CustomerContent;
            Caption = 'Consultation End DateTime';
            Description = 'When consultation was completed';
        }

        field(50253; "Primary Diagnosis"; Text[250])
        {
            DataClassification = CustomerContent;
            Caption = 'Primary Diagnosis';
            Description = 'Main diagnosis for this visit';
        }

        field(50254; "Treatment Plan"; Text[500])
        {
            DataClassification = CustomerContent;
            Caption = 'Treatment Plan';
            Description = 'Treatment plan and recommendations';
        }

        field(50255; "Follow-up Instructions"; Text[500])
        {
            DataClassification = CustomerContent;
            Caption = 'Follow-up Instructions';
            Description = 'Instructions for follow-up care';
        }

        field(50256; "Next Visit Date"; Date)
        {
            DataClassification = CustomerContent;
            Caption = 'Next Visit Date';
            Description = 'Scheduled next visit date';
        }

        field(50257; "Results Viewed"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Results Viewed';
            Description = 'Indicates if lab results have been viewed';
        }

        field(50258; "Is Critical"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Is Critical';
            Description = 'Indicates critical test results';
        }

        field(50259; "Critical Value"; Text[100])
        {
            DataClassification = CustomerContent;
            Caption = 'Critical Value';
            Description = 'Critical value that triggered alert';
        }

        field(50260; "Turnaround Time"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Turnaround Time (Hours)';
            Description = 'Time from request to completion';
            DecimalPlaces = 1;
        }



        // Add these fields for the dashboard functionality
        field(50262; "Total Amount"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Total Amount';
            Description = 'Total visit charges';
        }

        field(50263; "Insurance Amount"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Insurance Amount';
            Description = 'Amount covered by insurance';
        }

        field(50264; "Patient Amount"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Patient Amount';
            Description = 'Amount payable by patient';
        }

        field(50265; "Payment Status"; Option)
        {
            DataClassification = CustomerContent;
            Caption = 'Payment Status';
            OptionMembers = "Not Billed","Billed","Partially Paid","Fully Paid","Written Off";
            OptionCaption = 'Not Billed,Billed,Partially Paid,Fully Paid,Written Off';
        }

        // Add these fields for clinical workflow
        field(50266; "Assessment Complete"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Assessment Complete';
            Description = 'Initial assessment completed';
        }

        field(50267; "Examination Complete"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Examination Complete';
            Description = 'Physical examination completed';
        }

        field(50268; "Diagnosis Complete"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Diagnosis Complete';
            Description = 'Diagnosis documentation completed';
        }

        field(50269; "Prescription Complete"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Prescription Complete';
            Description = 'Medication prescription completed';
        }

        field(50270; "Discharge Complete"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Discharge Complete';
            Description = 'Discharge process completed';
        }

        // Add these fields for workflow tracking


        field(50272; "Assessment DateTime"; DateTime)
        {
            DataClassification = CustomerContent;
            Caption = 'Assessment DateTime';
            Description = 'When assessment was performed';
        }

        field(50273; "Examination DateTime"; DateTime)
        {
            DataClassification = CustomerContent;
            Caption = 'Examination DateTime';
            Description = 'When examination was performed';
        }

        field(50274; "Diagnosis DateTime"; DateTime)
        {
            DataClassification = CustomerContent;
            Caption = 'Diagnosis DateTime';
            Description = 'When diagnosis was recorded';
        }

        field(50275; "Prescription DateTime"; DateTime)
        {
            DataClassification = CustomerContent;
            Caption = 'Prescription DateTime';
            Description = 'When prescription was written';
        }

        field(50276; "Discharge DateTime"; DateTime)
        {
            DataClassification = CustomerContent;
            Caption = 'Discharge DateTime';
            Description = 'When patient was discharged';
        }

        // Add these fields for visit statistics
        field(50277; "Visit Duration"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Visit Duration (Minutes)';
            Description = 'Total visit duration in minutes';
            DecimalPlaces = 1;
            Editable = false;
        }

        field(50278; "Waiting Duration"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Waiting Duration (Minutes)';
            Description = 'Time spent waiting for consultation';
            DecimalPlaces = 1;
            Editable = false;
        }

        field(50279; "Consultation Duration"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Consultation Duration (Minutes)';
            Description = 'Time spent in consultation';
            DecimalPlaces = 1;
            Editable = false;
        }
        field(50280; "ED Arrival Time"; DateTime)
        {
            DataClassification = CustomerContent;
            Caption = 'ED Arrival Time';
            Description = 'When patient arrived in ED';
        }

        field(50281; "ED Location"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'ED Location';
            Description = 'Current location in ED';
        }

        field(50282; "ED Bed"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'ED Bed';
            Description = 'Assigned ED bed';
        }

        field(50283; "ED Physician"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'ED Physician';
            Description = 'Assigned ED physician';
        }

        field(50284; "ED Nurse"; Code[50])
        {
            DataClassification = CustomerContent;
            Caption = 'ED Nurse';
            Description = 'Primary ED nurse';
        }

        field(50285; "ED Status"; Option)
        {
            DataClassification = CustomerContent;
            Caption = 'ED Status';
            OptionMembers = " ","In ED","Discharged","Admitted","Transferred";
            OptionCaption = ' ,In ED,Discharged,Admitted,Transferred';
        }

        field(50286; "ED LOS"; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'ED Length of Stay (min)';
            Description = 'Time spent in ED in minutes';
            Editable = false;
        }

        field(50287; "ED Discharge Time"; DateTime)
        {
            DataClassification = CustomerContent;
            Caption = 'ED Discharge Time';
            Description = 'When patient was discharged from ED';
        }

        field(50288; "Triage Category"; Option)
        {
            DataClassification = CustomerContent;
            Caption = 'Triage Category';
            OptionMembers = " ","Resuscitation","Emergency","Urgent","Semi-Urgent","Non-Urgent";
            OptionCaption = ' ,Resuscitation (Level 1),Emergency (Level 2),Urgent (Level 3),Semi-Urgent (Level 4),Non-Urgent (Level 5)';
        }

        field(50289; "Disposition"; Option)
        {
            DataClassification = CustomerContent;
            Caption = 'Disposition';
            OptionMembers = " ","Admit","Discharge","Transfer","Observation","OR","Cath Lab";
            OptionCaption = ' ,Admit,Discharge,Transfer,Observation,OR,Cath Lab';
        }

        field(50290; "Disposition Time"; DateTime)
        {
            DataClassification = CustomerContent;
            Caption = 'Disposition Time';
            Description = 'When disposition was decided';
        }
        field(50291; "Triage DateTime"; DateTime)
        {
            DataClassification = CustomerContent;
            Caption = 'Triage DateTime';
            Description = 'When triage was performed';
        }

        field(50292; "Triage Nurse"; Code[50])
        {
            DataClassification = CustomerContent;
            Caption = 'Triage Nurse';
            Description = 'Nurse who performed triage';
        }

        // field(50293; "Triage Notes"; Text[500])
        // {
        //     DataClassification = CustomerContent;
        //     Caption = 'Triage Notes';
        //     Description = 'Triage assessment notes';
        // }

        field(50294; "Mode of Arrival"; Option)
        {
            DataClassification = CustomerContent;
            Caption = 'Mode of Arrival';
            OptionMembers = " ","Walk-in","Ambulance","Police","Air Ambulance","Transfer";
            OptionCaption = ' ,Walk-in,Ambulance,Police,Air Ambulance,Transfer';
        }

        field(50295; "Admission Referral No."; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Admission Referral No.';
            Description = 'Linked admission referral';
        }

        field(50296; "Transfer Facility"; Text[100])
        {
            DataClassification = CustomerContent;
            Caption = 'Transfer Facility';
            Description = 'Facility for transfer';
        }

        field(50297; "Discharge Condition"; Option)
        {
            DataClassification = CustomerContent;
            Caption = 'Discharge Condition';
            OptionMembers = " ","Improved","Stable","Unchanged","Worsened","Expired";
            OptionCaption = ' ,Improved,Stable,Unchanged,Worsened,Expired';
        }

        field(50298; "Discharge Diagnosis"; Text[250])
        {
            DataClassification = CustomerContent;
            Caption = 'Discharge Diagnosis';
            Description = 'Final diagnosis at discharge';
        }

        field(50299; "Discharge Medications"; Text[500])
        {
            DataClassification = CustomerContent;
            Caption = 'Discharge Medications';
            Description = 'Medications prescribed at discharge';
        }

        field(50300; "Lab Orders"; Text[500])
        {
            DataClassification = CustomerContent;
            Caption = 'Lab Orders';
            Description = 'Laboratory tests ordered';
        }

        field(50301; "Imaging Orders"; Text[500])
        {
            DataClassification = CustomerContent;
            Caption = 'Imaging Orders';
            Description = 'Imaging studies ordered';
        }

        field(50302; "Consultation Orders"; Text[500])
        {
            DataClassification = CustomerContent;
            Caption = 'Consultation Orders';
            Description = 'Specialty consultations requested';
        }

        field(50303; "Procedure Orders"; Text[500])
        {
            DataClassification = CustomerContent;
            Caption = 'Procedure Orders';
            Description = 'Procedures ordered';
        }

        field(50304; "Disposition Notes"; Text[500])
        {
            DataClassification = CustomerContent;
            Caption = 'Disposition Notes';
            Description = 'Disposition details and instructions';
        }
    }

    keys
    {
        key(PK; "Visit No.")
        {
            Clustered = true;
        }
        key(PatientDate; "Patient No.", "Visit Date/Time")
        {
        }
        key(DoctorDate; "Doctor ID", "Visit Date/Time")
        {
        }
        key(Status; Status)
        {
        }
        key(Department; Department, "Visit Date/Time")
        {
        }
    }

    fieldgroups
    {
        fieldgroup(DropDown; "Visit No.", "Patient No.", "Patient Name", "Visit Date/Time", Status)
        {
        }
        fieldgroup(Brick; "Visit No.", "Patient Name", "Visit Date/Time", "Doctor Name", Status)
        {
        }
    }

    trigger OnInsert()
    var
        Noseries: Codeunit "No. Series";
        Human: Record "Human Resources Setup";
    begin
        if "Visit No." = '' then
            Human.Get();
        // Get Patient No. from No. Series
        // if "No." = '' then begin
        //     PatientSetup.Get();
        human.TestField("Visit No.");
        //     PatientSetup.TestField("Patient Nos.");
        "Visit No." := Noseries.GetNextNo(Human."Visit No.", 0D, true);
        //     NoSeriesMgt.InitSeries(PatientSetup."Patient Nos.", xRec."No. Series", 0D, "No.", "No. Series");
    end;


    trigger OnModify()
    begin
        // Update audit fields
        "Last Modified By" := UserId;
        "Last Modified DateTime" := CurrentDateTime;
    end;

    trigger OnDelete()
    var
    // VisitLine: Record "Visit Line";
    begin
        // Check if visit can be deleted
        // if Status = Status::Completed then
        //     Error('Cannot delete a completed visit.');

        // // Delete related visit lines if any
        // VisitLine.SetRange("Visit No.", "Visit No.");
        // if not VisitLine.IsEmpty then
        //     VisitLine.DeleteAll();
    end;

    trigger OnRename()
    begin
        // Update audit fields
        "Last Modified By" := UserId;
        "Last Modified DateTime" := CurrentDateTime;
    end;

    var
        NoSeriesMgt: Codeunit NoSeriesManagement;

    procedure GetNoSeriesCode(): Code[20]
    var
    // NoSeriesSetup: Record "No. Series Setup";
    begin
        // Get the No. Series code from setup
        // if NoSeriesSetup.Get() then
        //     exit(NoSeriesSetup."Visit Nos.");

        // exit('');
    end;

    procedure AssistEdit(OldVisit: Record Visit): Boolean
    var
        Visit: Record Visit;
    begin
        Visit := Rec;
        if NoSeriesMgt.SelectSeries(GetNoSeriesCode(), OldVisit."No. Series", Visit."No. Series") then begin
            NoSeriesMgt.SetSeries(Visit."Visit No.");
            Rec := Visit;
            exit(true);
        end;
    end;
}