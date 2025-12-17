table 50261 "Admission Header"
{
    DataClassification = CustomerContent;
    Caption = 'Admission Header';

    fields
    {
        // Existing fields
        field(1; "Admission No."; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Admission No.';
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
        field(4; "Admission Date"; Date)
        {
            DataClassification = CustomerContent;
            Caption = 'Admission Date';
        }
        field(5; "Admission Time"; Time)
        {
            DataClassification = CustomerContent;
            Caption = 'Admission Time';
        }
        // field(6; "Admission Type"; Enum "Admission Type")
        // {
        //     DataClassification = CustomerContent;
        //     Caption = 'Admission Type';
        // }
        field(7; "Admitting Doctor"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Admitting Doctor';
            TableRelation = Doctor;
        }
        field(8; "Ward Code"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Ward Code';
            // TableRelation = ;
        }
        field(9; "Bed No."; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Bed No.';
            // TableRelation = "Bed Master"."Bed No." where("Ward Code" = field("Ward Code"));
        }
        // field(10; Status; Enum "Admission Status")
        // {
        //     DataClassification = CustomerContent;
        //     Caption = 'Status';
        // }

        // New fields as requested
        field(27; "Visit Type"; Enum "Visit Type")
        {
            DataClassification = CustomerContent;
            Caption = 'Visit Type';
        }
        field(28; "Bed Category"; Enum "Bed Category")
        {
            DataClassification = CustomerContent;
            Caption = 'Bed Category';
        }
        field(29; "Clinic or Department"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Clinic or Department';
            TableRelation = "Department Master";
        }
        field(30; Floor; Text[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Floor';
        }
        field(31; "Bill Category"; Enum "Bill Category")
        {
            DataClassification = CustomerContent;
            Caption = 'Bill Category';
        }
        field(32; "Admitting Doctor Name"; Text[100])
        {
            DataClassification = CustomerContent;
            Caption = 'Admitting Doctor Name';
            Editable = false;
        }
        field(33; "Ward Description"; Text[100])
        {
            DataClassification = CustomerContent;
            Caption = 'Ward Description';
            Editable = false;
        }

        // Next of Kin Details
        field(34; "Kin Name"; Text[100])
        {
            DataClassification = CustomerContent;
            Caption = 'Kin Name';
        }
        field(35; "Kin Relationship"; Enum "Relationship Type")
        {
            DataClassification = CustomerContent;
            Caption = 'Kin Relationship';
        }
        field(36; "Kin Address"; Text[250])
        {
            DataClassification = CustomerContent;
            Caption = 'Kin Address';
        }
        field(37; "Kin Country"; Text[50])
        {
            DataClassification = CustomerContent;
            Caption = 'Kin Country';
        }
        field(38; "Kin City"; Text[50])
        {
            DataClassification = CustomerContent;
            Caption = 'Kin City';
        }
        field(39; "Kin Mobile No."; Text[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Kin Mobile No.';
        }
        field(40; "Kin Email"; Text[80])
        {
            DataClassification = CustomerContent;
            Caption = 'Kin Email';
        }

        // Payer Information
        field(41; "Payer Type"; Enum "Payer Type")
        {
            DataClassification = CustomerContent;
            Caption = 'Payer Type';
        }
        field(42; "Payer Name"; Text[100])
        {
            DataClassification = CustomerContent;
            Caption = 'Payer Name';
        }
        field(43; "Sponsor Name"; Text[100])
        {
            DataClassification = CustomerContent;
            Caption = 'Sponsor Name';
        }

        // Additional fields
        field(44; "Room No."; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Room No.';
        }
        field(45; "Admission Diagnosis"; Text[250])
        {
            DataClassification = CustomerContent;
            Caption = 'Admission Diagnosis';
        }
        field(46; "Clinical Notes"; Text[500])
        {
            DataClassification = CustomerContent;
            Caption = 'Clinical Notes';
        }
        field(47; "Policy No."; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Policy No.';
        }
        field(48; "Insurance Valid Until"; Date)
        {
            DataClassification = CustomerContent;
            Caption = 'Insurance Valid Until';
        }
        field(49; "Actual Discharge Date"; Date)
        {
            DataClassification = CustomerContent;
            Caption = 'Actual Discharge Date';
        }
        field(50; "Discharge Time"; Time)
        {
            DataClassification = CustomerContent;
            Caption = 'Discharge Time';
        }
        field(51; "Discharged By"; Code[50])
        {
            DataClassification = CustomerContent;
            Caption = 'Discharged By';
        }
        field(52; "Length of Stay"; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'Length of Stay (Days)';
            Editable = false;
        }
        field(53; "Admitted By"; Code[50])
        {
            DataClassification = CustomerContent;
            Caption = 'Admitted By';
        }
        field(54; "Emergency Contact"; Text[100])
        {
            DataClassification = CustomerContent;
            Caption = 'Emergency Contact';
        }
        field(55; "Emergency Phone"; Text[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Emergency Phone';
        }
        field(56; "Admission Reason"; Text[250])
        {
            DataClassification = CustomerContent;
            Caption = 'Admission Reason';
        }
        // Add to existing Admission Header table
        field(57; "Previous Ward"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Previous Ward';
        }
        field(58; "Previous Bed"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Previous Bed';
        }
        field(59; "Transfer Date"; Date)
        {
            DataClassification = CustomerContent;
            Caption = 'Transfer Date';
        }
        field(60; "Transfer Time"; Time)
        {
            DataClassification = CustomerContent;
            Caption = 'Transfer Time';
        }
        // Add to existing Admission Header table
        field(61; "Discharge Type"; Enum "Discharge Type")
        {
            DataClassification = CustomerContent;
            Caption = 'Discharge Type';
        }
        field(62; "Discharge Condition"; Enum "Discharge Condition")
        {
            DataClassification = CustomerContent;
            Caption = 'Discharge Condition';
        }
        field(63; "Discharge Status"; Enum "Discharge Status")
        {
            DataClassification = CustomerContent;
            Caption = 'Discharge Status';
        }
        field(64; "Discharging Physician"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Discharging Physician';
            TableRelation = Doctor;
        }
        field(65; "Discharge Reason"; Text[250])
        {
            DataClassification = CustomerContent;
            Caption = 'Discharge Reason';
        }
        field(66; "Final Diagnosis"; Text[250])
        {
            DataClassification = CustomerContent;
            Caption = 'Final Diagnosis';
        }
        field(67; "Procedures Performed"; Text[500])
        {
            DataClassification = CustomerContent;
            Caption = 'Procedures Performed';
        }
        field(68; "Treatment Summary"; Text[1000])
        {
            DataClassification = CustomerContent;
            Caption = 'Treatment Summary';
        }
        field(69; "Medications on Discharge"; Text[500])
        {
            DataClassification = CustomerContent;
            Caption = 'Medications on Discharge';
        }
        field(70; "Follow-up Instructions"; Text[500])
        {
            DataClassification = CustomerContent;
            Caption = 'Follow-up Instructions';
        }
        field(71; "Pharmacy Clearance"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Pharmacy Clearance';
        }
        field(72; "Lab Clearance"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Lab Clearance';
        }
        field(73; "Radiology Clearance"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Radiology Clearance';
        }
        field(74; "Billing Clearance"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Billing Clearance';
        }
        field(75; "All Clearances Obtained"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'All Clearances Obtained';
            Editable = false;
        }
        field(76; "Bill Prepared"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Bill Prepared';
        }
        field(77; "Bill Amount"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Bill Amount';
            DecimalPlaces = 2 : 2;
        }
        field(78; "Amount Paid"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Amount Paid';
            DecimalPlaces = 2 : 2;
        }
        field(79; "Balance Due"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Balance Due';
            DecimalPlaces = 2 : 2;
            Editable = false;
        }
        field(80; "Estimated Bill Amount"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Estimated Bill Amount';
            DecimalPlaces = 2 : 2;
        }
    }

    keys
    {
        key(PK; "Admission No.")
        {
            Clustered = true;
        }
        key(Patient; "Patient No.", "Admission Date") { }
        // key(Ward; "Ward Code", "Bed No.", Status) { }
        // key(Status; Status, "Admission Date") { }
        key(Doctor; "Admitting Doctor", "Admission Date") { }
    }

    procedure ValidateAdmission()
    begin
        // Validate required fields before admission
        if "Patient No." = '' then
            Error('Patient No. must be specified.');

        if "Ward Code" = '' then
            Error('Ward Code must be specified.');

        if "Bed No." = '' then
            Error('Bed No. must be specified.');

        if "Admitting Doctor" = '' then
            Error('Admitting Doctor must be specified.');

        // Check if bed is available
        // if not IsBedAvailable() then
        //     Error('Selected bed is not available for admission.');
    end;

    // local procedure IsBedAvailable(): Boolean
    // var
    //     BedMaster: Record "Bed Master";
    // begin
    //     if BedMaster.Get("Ward Code", "Bed No.") then
    //         exit(BedMaster.Status = BedMaster.Status::Available);

    //     exit(false);
    // end;
}