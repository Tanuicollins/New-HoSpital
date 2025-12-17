table 50380 "ED Triage"
{
    DataClassification = CustomerContent;
    Caption = 'ED Triage';

    fields
    {
        field(1; "Triage No."; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Triage No.';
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
        field(5; "Triage Date"; Date)
        {
            DataClassification = CustomerContent;
            Caption = 'Triage Date';
        }
        field(6; "Triage Time"; Time)
        {
            DataClassification = CustomerContent;
            Caption = 'Triage Time';
        }
        field(7; "Triage Nurse ID"; Code[50])
        {
            DataClassification = EndUserIdentifiableInformation;
            Caption = 'Triage Nurse ID';
            TableRelation = "User Setup"."User ID";
        }
        field(8; "Triage Nurse Name"; Text[100])
        {
            DataClassification = CustomerContent;
            Caption = 'Triage Nurse Name';
            Editable = false;
        }
        field(9; "Chief Complaint"; Text[250])
        {
            DataClassification = CustomerContent;
            Caption = 'Chief Complaint';
        }
        field(10; "Triage Category"; Option)
        {
            DataClassification = CustomerContent;
            Caption = 'Triage Category';
            OptionMembers = "Resuscitation","Emergency","Urgent","Semi-Urgent","Non-Urgent";
            OptionCaption = 'Resuscitation (Level 1),Emergency (Level 2),Urgent (Level 3),Semi-Urgent (Level 4),Non-Urgent (Level 5)';
        }
        field(11; "Triage Score"; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'Triage Score';
            MinValue = 1;
            MaxValue = 5;
        }
        field(12; "Airway"; Option)
        {
            DataClassification = CustomerContent;
            Caption = 'Airway';
            OptionMembers = "Patent","Compromised","Obstructed";
            OptionCaption = 'Patent,Compromised,Obstructed';
        }
        field(13; "Breathing"; Option)
        {
            DataClassification = CustomerContent;
            Caption = 'Breathing';
            OptionMembers = "Normal","Labored","Distressed","Apneic";
            OptionCaption = 'Normal,Labored,Distressed,Apneic';
        }
        field(14; "Circulation"; Option)
        {
            DataClassification = CustomerContent;
            Caption = 'Circulation';
            OptionMembers = "Normal","Tachycardic","Bradycardic","Hypotensive","Shock";
            OptionCaption = 'Normal,Tachycardic,Bradycardic,Hypotensive,Shock';
        }
        field(15; "Disability"; Option)
        {
            DataClassification = CustomerContent;
            Caption = 'Disability (Neurological)';
            OptionMembers = "Alert","Verbal","Pain","Unresponsive";
            OptionCaption = 'Alert,Verbal,Pain,Unresponsive';
        }
        field(16; "GCS Score"; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'Glasgow Coma Scale';
            MinValue = 3;
            MaxValue = 15;
        }
        field(17; "Heart Rate"; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'Heart Rate (bpm)';
            MinValue = 0;
        }
        field(18; "Respiratory Rate"; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'Respiratory Rate (bpm)';
            MinValue = 0;
        }
        field(19; "Blood Pressure Systolic"; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'BP Systolic (mmHg)';
            MinValue = 0;
        }
        field(20; "Blood Pressure Diastolic"; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'BP Diastolic (mmHg)';
            MinValue = 0;
        }
        field(21; "Oxygen Saturation"; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'O2 Saturation (%)';
            MinValue = 0;
            MaxValue = 100;
        }
        field(22; "Temperature"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Temperature (°C)';
            DecimalPlaces = 1;
        }
        field(23; "Pain Score"; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'Pain Score (0-10)';
            MinValue = 0;
            MaxValue = 10;
        }
        field(24; "Allergies"; Text[250])
        {
            DataClassification = CustomerContent;
            Caption = 'Allergies';
        }
        field(25; "Current Medications"; Text[500])
        {
            DataClassification = CustomerContent;
            Caption = 'Current Medications';
        }
        field(26; "Medical History"; Text[500])
        {
            DataClassification = CustomerContent;
            Caption = 'Medical History';
        }
        field(27; "Mechanism of Injury"; Text[250])
        {
            DataClassification = CustomerContent;
            Caption = 'Mechanism of Injury';
        }
        field(28; "Trauma Alert"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Trauma Alert';
        }
        field(29; "Infectious Precautions"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Infectious Precautions';
        }
        field(30; "Isolation Required"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Isolation Required';
        }
        field(31; "Isolation Type"; Option)
        {
            DataClassification = CustomerContent;
            Caption = 'Isolation Type';
            OptionMembers = " ","Contact","Droplet","Airborne","Protective";
            OptionCaption = ' ,Contact,Droplet,Airborne,Protective';
        }
        field(32; "Triage Notes"; Text[1024])
        {
            DataClassification = CustomerContent;
            Caption = 'Triage Notes';
        }
        field(33; "Initial Assessment"; Text[1024])
        {
            DataClassification = CustomerContent;
            Caption = 'Initial Assessment';
        }
        field(34; "Disposition"; Option)
        {
            DataClassification = CustomerContent;
            Caption = 'Disposition';
            OptionMembers = " ","ED Bed","Observation","Admit","Discharge","Transfer","OR","Cath Lab","Morgue";
            OptionCaption = ' ,ED Bed,Observation,Admit,Discharge,Transfer,OR,Cath Lab,Morgue';
        }
        field(35; "Disposition Notes"; Text[500])
        {
            DataClassification = CustomerContent;
            Caption = 'Disposition Notes';
        }
        field(36; "Assigned Area"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Assigned Area';
            TableRelation = "ED Area".Code;
        }
        field(37; "Assigned Area Name"; Text[100])
        {
            DataClassification = CustomerContent;
            Caption = 'Assigned Area Name';
            Editable = false;
        }
        field(38; "Wait Time"; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'Wait Time (minutes)';
            Editable = false;
            MinValue = 0;
        }
        field(39; "Re-triage Required"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Re-triage Required';
        }
        field(40; "Re-triage Time"; DateTime)
        {
            DataClassification = CustomerContent;
            Caption = 'Re-triage Time';
        }
        field(41; "Status"; Option)
        {
            DataClassification = CustomerContent;
            Caption = 'Status';
            OptionMembers = "Active","Completed","Cancelled";
            OptionCaption = 'Active,Completed,Cancelled';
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
        key(PK; "Triage No.")
        {
            Clustered = true;
        }
        key(Patient; "Patient No.", "Triage Date")
        {
        }
        key(Category; "Triage Category", "Triage Date")
        {
        }
        key(Status; Status, "Triage Date")
        {
        }
        key(WaitTime; "Wait Time", "Triage Category")
        {
        }
    }

    trigger OnInsert()
    begin
        "Triage Date" := Today;
        "Triage Time" := Time;
        "Triage Nurse ID" := UserId;
        "Created By" := UserId;
        "Created DateTime" := CurrentDateTime;
        Status := Status::Active;

        SetTriageNurseName();
        CalculateTriageScore();
    end;

    trigger OnModify()
    begin
        CalculateTriageScore();
        CalculateWaitTime();
    end;

    local procedure SetTriageNurseName()
    var
        User: Record "User";
    begin
        // This would typically get the user's full name
        // For now, using User ID as name
        "Triage Nurse Name" := "Triage Nurse ID";
    end;

    local procedure CalculateTriageScore()
    begin
        // Simple triage score calculation based on ABCDE assessment
        "Triage Score" := 5; // Start with non-urgent

        // Resuscitation (Level 1)
        if ("Airway" = "Airway"::Obstructed) or
           ("Breathing" = "Breathing"::Apneic) or
           ("Circulation" = "Circulation"::Shock) or
           ("GCS Score" < 9) then
            "Triage Score" := 1
        // Emergency (Level 2)
        else if ("Airway" = "Airway"::Compromised) or
                ("Breathing" = "Breathing"::Distressed) or
                ("Circulation" = "Circulation"::Hypotensive) or
                ("GCS Score" < 13) then
            "Triage Score" := 2
        // Urgent (Level 3)
        else if ("Breathing" = "Breathing"::Labored) or
                ("Circulation" = "Circulation"::Tachycardic) or
                ("Pain Score" > 7) then
            "Triage Score" := 3
        // Semi-Urgent (Level 4)
        else if ("Pain Score" > 4) then
            "Triage Score" := 4;

        // Set triage category based on score
        case "Triage Score" of
            1:
                "Triage Category" := "Triage Category"::Resuscitation;
            2:
                "Triage Category" := "Triage Category"::Emergency;
            3:
                "Triage Category" := "Triage Category"::Urgent;
            4:
                "Triage Category" := "Triage Category"::"Semi-Urgent";
            5:
                "Triage Category" := "Triage Category"::"Non-Urgent";
        end;
    end;

    local procedure CalculateWaitTime()
    begin
        if ("Triage Date" <> 0D) and ("Triage Time" <> 0T) then
            "Wait Time" := Round((CurrentDateTime - CreateDateTime("Triage Date", "Triage Time")) / 60000, 1)
        else
            "Wait Time" := 0;
    end;
}