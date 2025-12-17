table 50308 "Appointment Header"
{
    DataClassification = ToBeClassified;
    Caption = 'Appointment Header';

    fields
    {
        field(1; "Appointment No."; Code[20])
        {
            Caption = 'Appointment No.';
        }
        field(2; "Patient No."; Code[20])
        {
            Caption = 'Patient No.';
            TableRelation = Customer."No.";
        }
        field(3; "Patient Name"; Text[100])
        {
            Caption = 'Patient Name';
            FieldClass = FlowField;
            CalcFormula = lookup(Customer.Name where("No." = field("Patient No.")));
            Editable = false;
        }
        field(4; "Doctor ID"; Code[20])
        {
            Caption = 'Doctor ID';
            TableRelation = Doctor."Doctor ID";
        }
        field(5; "Doctor Name"; Text[100])
        {
            Caption = 'Doctor Name';
            FieldClass = FlowField;
            CalcFormula = lookup(Doctor.Name where("Doctor ID" = field("Doctor ID")));
            Editable = false;
        }
        field(6; "Appointment Date"; Date)
        {
            Caption = 'Appointment Date';
        }
        field(7; "Appointment Time"; Time)
        {
            Caption = 'Appointment Time';
        }
        field(8; "Appointment Type"; Option)
        {
            Caption = 'Appointment Type';
            OptionMembers = Consultation,Followup,Procedure,"Post-Op",Emergency,Review;
            OptionCaption = 'Consultation,Follow-up,Procedure,Post-Op,Emergency,Review';
        }
        field(9; Status; Option)
        {
            Caption = 'Status';
            OptionMembers = Scheduled,Confirmed,"Checked-In","In Progress",Completed,Cancelled,"No Show";
            OptionCaption = 'Scheduled,Confirmed,Checked-In,In Progress,Completed,Cancelled,No Show';
        }
        field(10; "Appointment Duration"; Integer)
        {
            Caption = 'Appointment Duration (min)';
            MinValue = 5;
            MaxValue = 480;
        }
        field(11; "Reason for Visit"; Text[250])
        {
            Caption = 'Reason for Visit';
        }
        field(12; "Department Code"; Code[20])
        {
            Caption = 'Department Code';
            // TableRelation = Department.Code;
        }
        field(13; "Room No."; Code[20])
        {
            Caption = 'Room No.';
            // TableRelation = "Consultation Room"."Room No.";
        }
        field(14; "Created Date"; Date)
        {
            Caption = 'Created Date';
            Editable = false;
        }
        field(15; "Created By"; Code[50])
        {
            Caption = 'Created By';
            Editable = false;
        }
        field(16; "Confirmed Date"; Date)
        {
            Caption = 'Confirmed Date';
            Editable = false;
        }
        field(17; "Confirmed By"; Code[50])
        {
            Caption = 'Confirmed By';
            Editable = false;
        }
        field(18; "Checked-In Time"; DateTime)
        {
            Caption = 'Checked-In Time';
            Editable = false;
        }
        field(19; "Start Time"; DateTime)
        {
            Caption = 'Start Time';
            Editable = false;
        }
        field(20; "End Time"; DateTime)
        {
            Caption = 'End Time';
            Editable = false;
        }
        field(21; "Actual Duration"; Integer)
        {
            Caption = 'Actual Duration (min)';
            Editable = false;
        }
        field(22; "Insurance Covered"; Boolean)
        {
            Caption = 'Insurance Covered';
        }
        field(23; "Co-Pay Amount"; Decimal)
        {
            Caption = 'Co-Pay Amount';
            DecimalPlaces = 2 : 2;
        }
        field(24; "Reminder Sent"; Boolean)
        {
            Caption = 'Reminder Sent';
            Editable = false;
        }
        field(25; "Notes"; Text[500])
        {
            Caption = 'Notes';
            // MultiLine = true;
        }
    }

    keys
    {
        key(PK; "Appointment No.")
        {
            Clustered = true;
        }
        key(DoctorDate; "Doctor ID", "Appointment Date", "Appointment Time") { }
        key(PatientDate; "Patient No.", "Appointment Date") { }
        key(StatusDate; Status, "Appointment Date") { }
        key(Date; "Appointment Date", "Appointment Time") { }
    }

    trigger OnInsert()
    var
        Noseries: Codeunit "No. Series";
        Human: Record "Human Resources Setup";
    begin
        // "Created Date" := Today;
        // "Created By" := UserId;
        // Status := Status::Scheduled;
        if "Appointment No." = '' then begin
            Human.Get();
            Human.TestField("Appointment No.");
            "Appointment No." := Noseries.GetNextNo(Human."Appointment No.", 0D, true);


        end;

    end;

    trigger OnModify()
    begin
        if (xRec.Status <> Rec.Status) and (Rec.Status = Rec.Status::Confirmed) then begin
            "Confirmed Date" := Today;
            "Confirmed By" := UserId;
        end;
    end;
}
