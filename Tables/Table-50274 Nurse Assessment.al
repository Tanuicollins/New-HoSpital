table 50274 "Nursing Assessment"
{
    DataClassification = CustomerContent;
    Caption = 'Nursing Assessment';

    fields
    {
        field(1; "Assessment No."; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Assessment No.';
        }
        field(2; "Patient No."; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Patient No.';
            TableRelation = Patient."No.";
        }
        field(3; "Assessment Date"; Date)
        {
            DataClassification = CustomerContent;
            Caption = 'Assessment Date';
        }
        field(4; "Assessment Time"; Time)
        {
            DataClassification = CustomerContent;
            Caption = 'Assessment Time';
        }
        field(5; "Mode of Arrival"; Enum "Mode of Arrival")
        {
            DataClassification = CustomerContent;
            Caption = 'Mode of Arrival';
        }
        field(6; Referral; Text[100])
        {
            DataClassification = CustomerContent;
            Caption = 'Referral';
        }
        field(7; "Admitting Doctor"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Admitting Doctor';
            TableRelation = Doctor;
        }
        field(8; "Time Notified"; Time)
        {
            DataClassification = CustomerContent;
            Caption = 'Time Notified';
        }
        field(9; "Provisional Diagnosis"; Text[50])
        {
            DataClassification = CustomerContent;
            Caption = 'Provisional Diagnosis';
        }
        field(10; "Admitting Nurse"; Text[100])
        {
            DataClassification = CustomerContent;
            Caption = 'Admitting Nurse';
        }
        field(11; "Patient Type"; Enum "Patient Type")
        {
            DataClassification = CustomerContent;
            Caption = 'Patient Type';
        }
        field(12; "Source Information"; Text[100])
        {
            DataClassification = CustomerContent;
            Caption = 'Source Information';
        }
        field(13; "Patient Complaint"; Text[100])
        {
            DataClassification = CustomerContent;
            Caption = 'Patient Complaint';
        }
        field(14; Investigation; Text[1000])
        {
            DataClassification = CustomerContent;
            Caption = 'Investigation';
        }
        field(15; "Vital Signs"; Text[100])
        {
            DataClassification = CustomerContent;
            Caption = 'Vital Signs';
        }
        field(16; Allergies; Text[250])
        {
            DataClassification = CustomerContent;
            Caption = 'Allergies';
        }
        field(17; Hypertension; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Hypertension';
        }
        field(18; Diabetes; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Diabetes';
        }
        field(19; "Liver Disease"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Liver Disease';
        }
        field(20; Cancer; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Cancer';
        }
        field(21; "Heart Disease"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Heart Disease';
        }
        field(22; "Kidney Disease"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Kidney Disease';
        }
        field(23; "Respiratory Disease"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Respiratory Disease';
        }
        field(24; Others; Text[500])
        {
            DataClassification = CustomerContent;
            Caption = 'Other Medical Conditions';
        }
        field(25; "Current Treatment"; Text[500])
        {
            DataClassification = CustomerContent;
            Caption = 'Current Treatment';
        }
        field(26; "Family History"; Text[500])
        {
            DataClassification = CustomerContent;
            Caption = 'Family History';
        }
        field(27; "Blood Transfusion Required"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Blood Transfusion Required';
        }
        field(28; "Blood Group"; Enum "Blood Group")
        {
            DataClassification = CustomerContent;
            Caption = 'Blood Group';
        }
        field(29; "Cross Match Done"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Cross Match Done';
        }
        field(30; "Transfusion History"; Text[500])
        {
            DataClassification = CustomerContent;
            Caption = 'Transfusion History';
        }
        field(31; "Transfusion Reaction"; Text[500])
        {
            DataClassification = CustomerContent;
            Caption = 'Transfusion Reaction';
        }
        field(32; "Nurse Diagnosis"; Text[500])
        {
            DataClassification = CustomerContent;
            Caption = 'Nurse Diagnosis';
        }
        field(33; "Nursing Problems"; Text[500])
        {
            DataClassification = CustomerContent;
            Caption = 'Nursing Problems';
        }
        field(34; "Nursing Interventions"; Text[500])
        {
            DataClassification = CustomerContent;
            Caption = 'Nursing Interventions';
        }
        field(35; "Care Plan"; Text[1000])
        {
            DataClassification = CustomerContent;
            Caption = 'Care Plan';
        }
        field(36; "Assessment Notes"; Text[1000])
        {
            DataClassification = CustomerContent;
            Caption = 'Assessment Notes';
        }
        field(37; "Entered By"; Code[50])
        {
            DataClassification = CustomerContent;
            Caption = 'Entered By';
        }
        field(38; "Patient Name"; Text[100])
        {
            DataClassification = CustomerContent;
            Caption = 'Patient Name';
            Editable = false;
        }

    }

    keys
    {
        key(PK; "Assessment No.")
        {
            Clustered = true;
        }
        key(Patient; "Patient No.", "Assessment Date") { }
        key(Date; "Assessment Date") { }
    }
}

