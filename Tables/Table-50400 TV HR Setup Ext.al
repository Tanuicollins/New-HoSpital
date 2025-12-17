tableextension 50400 "TV HR Setup Ext" extends "Human Resources Setup"
{
    fields
    {
        field(18; "Appointment No."; Code[20])
        {
            Caption = 'Appointment No.';
            DataClassification = CustomerContent;
            TableRelation = "No. Series";
            Editable = false;
        }

        field(61; "Patient No."; Code[20])
        {
            Caption = 'Patient No.';
            DataClassification = ToBeClassified;
            TableRelation = "No. Series";
        }
        field(62; "Patient Name"; Code[20])
        {
            Caption = 'PatientName';
            DataClassification = ToBeClassified;
            TableRelation = "No. Series";
        }
        field(63; "Doctor Name"; Code[20])
        {
            Caption = 'Doctor Name';
            DataClassification = ToBeClassified;
            TableRelation = "No. Series";
        }
        field(71; "Department Code"; Code[20])
        {
            Caption = 'Department Code';
            DataClassification = ToBeClassified;
            TableRelation = "No. Series";
        }
        field(72; "Triage No."; Code[20])
        {
            Caption = 'Triage No';
            DataClassification = ToBeClassified;
            TableRelation = "No. Series";
        }
        field(73; "Visit No."; Code[20])
        {
            Caption = 'Visit NO.';
            DataClassification = ToBeClassified;
            TableRelation = "No. Series";
        }
        field(74; "Code"; Code[20])
        {
            Caption = 'Code NO.';
            DataClassification = ToBeClassified;
            TableRelation = "No. Series";
        }

        field(75; "Request No."; Code[20])
        {
            Caption = 'Request NO.';
            DataClassification = ToBeClassified;
            TableRelation = "No. Series";
        }
        field(76; "No."; Code[20])
        {
            Caption = 'NO.';
            DataClassification = ToBeClassified;
            TableRelation = "No. Series";
        }
        field(77; "Prescription No."; Code[20])
        {
            Caption = 'Precription NO.';
            DataClassification = ToBeClassified;
            TableRelation = "No. Series";
        }



    }
}