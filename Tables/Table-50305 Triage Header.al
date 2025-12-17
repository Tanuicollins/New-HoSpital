table 50305 "Triage Header"
{
    DataClassification = ToBeClassified;
    Caption = 'Triage Header';

    fields
    {
        field(1; "Triage No."; Code[20])
        {
            Caption = 'Triage No.';
        }
        field(2; "Patient No."; Code[20])
        {
            Caption = 'Patient No.';
            TableRelation = Patient;
        }
        field(3; "Patient Name"; Text[100])
        {
            Caption = 'Patient Name';
        }
        field(4; "Triage Priority"; Option)
        {
            Caption = 'Triage Priority';
            OptionMembers = Red,Yellow,Green;
            OptionCaption = 'Red (Critical),Yellow (Urgent),Green (Non-Urgent)';
        }
        field(5; "Triage Status"; Option)
        {
            Caption = 'Triage Status';
            OptionMembers = "Waiting Triage","In Progress",Completed,Cancelled;
            OptionCaption = 'Waiting Triage,In Progress,Completed,Cancelled';
        }
        field(6; "Arrival Time"; DateTime)
        {
            Caption = 'Arrival Time';
        }
        field(7; "Waiting Time"; Decimal)
        {
            Caption = 'Waiting Time (minutes)';
            DecimalPlaces = 0;
        }
        field(8; "Chief Complaint"; Text[250])
        {
            Caption = 'Chief Complaint';
        }
        field(9; "Triage Nurse"; Code[50])
        {
            Caption = 'Triage Nurse';
        }
        field(10; "Vital Signs Taken"; Boolean)
        {
            Caption = 'Vital Signs Taken';
        }
        field(11; "Disposition"; Option)
        {
            Caption = 'Disposition';
            OptionMembers = "Emergency Department","OPD Clinic","Direct Admission","Discharge Home",Observation;
            OptionCaption = 'Emergency Department,OPD Clinic,Direct Admission,Discharge Home,Observation';
        }
        field(12; "Airway"; Option)
        {
            Caption = 'Airway';
            OptionMembers = Patent,Compromised;
            OptionCaption = 'Patent,Compromised';
        }
        field(13; "Breathing"; Option)
        {
            Caption = 'Breathing';
            OptionMembers = Normal,Distressed,Apneic;
            OptionCaption = 'Normal,Distressed,Apneic';
        }
        field(14; "Circulation"; Option)
        {
            Caption = 'Circulation';
            OptionMembers = Normal,"Pale/Cold","No Pulse";
            OptionCaption = 'Normal,Pale/Cold,No Pulse';
        }
        field(15; "GCS Score"; Integer)
        {
            Caption = 'GCS Score';
            MinValue = 3;
            MaxValue = 15;
        }
        field(16; "Pain Scale"; Integer)
        {
            Caption = 'Pain Scale (0-10)';
            MinValue = 0;
            MaxValue = 10;
        }


        field(19; "Medical History"; Text[500])
        {
            Caption = 'Medical History';
        }
        field(20; "Mechanism of Injury"; Text[250])
        {
            Caption = 'Mechanism of Injury';
        }
        field(21; "Disposition Notes"; Text[500])
        {
            Caption = 'Disposition Notes';
        }
        field(22; "Reassessment Time"; DateTime)
        {
            Caption = 'Reassessment Time';
        }
        field(23; "Allergies"; Text[500])
        {
            Caption = 'Allergies';
        }
        field(24; "Current Medications"; Text[500])
        {
            Caption = 'Current Medications';
        }
    }

    keys
    {
        key(PK; "Triage No.")
        {
            Clustered = true;
        }
        key(ArrivalTime; "Arrival Time") { }
        key(Priority; "Triage Priority") { }
        key(Status; "Triage Status") { }
    }
    trigger OnInsert()
    var
        Noseries: Codeunit "No. Series";
        Human: Record "Human Resources Setup";
    begin
        if "Triage No." = '' then
            Human.Get();
        // Get Patient No. from No. Series
        // if "No." = '' then begin
        //     PatientSetup.Get();
        human.TestField("Triage No.");
        //     PatientSetup.TestField("Patient Nos.");
        "Triage No." := Noseries.GetNextNo(Human."Triage No.", 0D, true);
        //     NoSeriesMgt.InitSeries(PatientSetup."Patient Nos.", xRec."No. Series", 0D, "No.", "No. Series");
    end;
}