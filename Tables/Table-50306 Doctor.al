table 50306 "Doctor"
{
    DataClassification = ToBeClassified;
    Caption = 'Doctor';

    fields
    {
        field(1; "Doctor ID"; Code[20])
        {
            Caption = 'Doctor ID';
        }
        field(2; Name; Text[100])
        {
            Caption = 'Name';
        }
        field(3; "Specialization Code"; Code[20])
        {
            Caption = 'Specialization Code';
            TableRelation = "Doctor Specialization".Code;
        }
        field(4; "Specialization Name"; Text[100])
        {
            Caption = 'Specialization Name';
            FieldClass = FlowField;
            CalcFormula = lookup("Doctor Specialization".Description where(Code = field("Specialization Code")));
            Editable = false;
        }
        field(5; Qualifications; Text[250])
        {
            Caption = 'Qualifications';
        }
        field(6; "License No."; Text[20])
        {
            Caption = 'License Number';
        }
        field(7; "License Expiry Date"; Date)
        {
            Caption = 'License Expiry Date';
        }
        field(8; "Contact No."; Text[20])
        {
            Caption = 'Contact Number';
        }
        field(9; Email; Text[80])
        {
            Caption = 'Email';
        }
        field(10; "Department Code"; Code[20])
        {
            Caption = 'Department Code';
            // TableRelation = Department.Code;
        }
        // field(11; "Department Name"; Text[100])
        // {
        //     Caption = 'Department Name';
        //     FieldClass = FlowField;
        //     // CalcFormula = lookup(Department.Name where(Code = field("Department Code")));
        //     Editable = false;
        // }
        field(12; "Ward Code"; Code[20])
        {
            Caption = 'Ward Code';
            // TableRelation = Ward.Code;
        }
        field(13; Status; Option)
        {
            Caption = 'Status';
            OptionMembers = Active,Inactive,OnLeave,Suspended;
            OptionCaption = 'Active,Inactive,On Leave,Suspended';
        }
        field(14; "User ID"; Code[50])
        {
            Caption = 'User ID';
            // TableRelation = "User Setup"."User Name";
        }
        field(15; "Consultation Fee"; Decimal)
        {
            Caption = 'Consultation Fee';
            DecimalPlaces = 2 : 2;
        }
        field(16; "Visit Fee"; Decimal)
        {
            Caption = 'Visit Fee';
            DecimalPlaces = 2 : 2;
        }
        field(17; "Emergency Fee"; Decimal)
        {
            Caption = 'Emergency Fee';
            DecimalPlaces = 2 : 2;
        }
        field(18; "Available for Appointments"; Boolean)
        {
            Caption = 'Available for Appointments';
        }
        field(19; "Max Patients Per Day"; Integer)
        {
            Caption = 'Max Patients Per Day';
            MinValue = 0;
        }
        // field(20; "Current Patient Load"; Integer)
        // {
        //     Caption = 'Current Patient Load';
        //     FieldClass = FlowField;
        //     // CalcFormula = count("Patient Visit" where("Attending Doctor" = field("Doctor ID"), "Visit Date" = const(Today)));
        //     Editable = false;
        // }
        field(21; "Signature Image"; Blob)
        {
            Caption = 'Signature Image';
            SubType = Bitmap;
        }
        field(22; "Created Date"; Date)
        {
            Caption = 'Created Date';
            Editable = false;
        }
        field(23; "Created By"; Code[50])
        {
            Caption = 'Created By';
            Editable = false;
        }
        field(24; "Modified Date"; Date)
        {
            Caption = 'Modified Date';
            Editable = false;
        }
        field(25; "Modified By"; Code[50])
        {
            Caption = 'Modified By';
            Editable = false;
        }
        field(50300; "Is Surgeon"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Is Surgeon';
        }

        field(50301; "Is Anesthesiologist"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Is Anesthesiologist';
        }

        field(50302; "Surgical Specialty"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Surgical Specialty';
            // TableRelation = "Medical Specialty".Code;
        }
    }

    keys
    {
        key(PK; "Doctor ID")
        {
            Clustered = true;
        }
        key(Specialization; "Specialization Code") { }
        key(Department; "Department Code") { }
        key(Status; Status) { }
        key(Name; Name) { }
    }

    trigger OnInsert()
    var
        Noseries: Codeunit "No. Series";
        Human: Record "Human Resources Setup";
    begin
        if "Doctor ID" = '' then
            Human.Get();
        // Get Patient No. from No. Series
        // if "No." = '' then begin
        //     PatientSetup.Get();
        // human.TestField("Appointment No.");
        //     PatientSetup.TestField("Patient Nos.");
        "Doctor ID" := Noseries.GetNextNo(Human."Appointment No.", 0D, true);
        //     NoSeriesMgt.InitSeries(PatientSetup."Patient Nos.", xRec."No. Series", 0D, "No.", "No. Series");
    end;

    trigger OnModify()
    begin
        "Modified Date" := Today;
        "Modified By" := UserId;
    end;
}