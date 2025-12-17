table 50253 "Lab Test Request"
{
    DataClassification = CustomerContent;
    Caption = 'Lab Test Request';

    fields
    {
        field(1; "Request No."; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Request No.';
            TableRelation = "Lab Test Request";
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
        field(4; "Visit No."; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Visit No.';
        }
        field(5; "Test Code"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Test Code';
            // TableRelation = "Lab Test"."Test Code";
        }
        field(6; "Test Description"; Text[100])
        {
            DataClassification = CustomerContent;
            Caption = 'Test Description';
        }
        field(7; "Request Date"; Date)
        {
            DataClassification = CustomerContent;
            Caption = 'Request Date';
        }
        field(8; "Request Time"; Time)
        {
            DataClassification = CustomerContent;
            Caption = 'Request Time';
        }
        field(9; "Requested By"; Code[50])
        {
            DataClassification = CustomerContent;
            Caption = 'Requested By';
        }
        // // Priority and Status fields (uncommented and enhanced)
        // field(10; Priority; Enum "Lab Test Priority")
        // {
        //     DataClassification = CustomerContent;
        //     Caption = 'Priority';
        // }
        // field(11; Status; Enum "Lab Test Status")
        // {
        //     DataClassification = CustomerContent;
        //     Caption = 'Status';
        // }
        field(12; "Collection Date"; Date)
        {
            DataClassification = CustomerContent;
            Caption = 'Collection Date';
        }
        field(13; "Collection Time"; Time)
        {
            DataClassification = CustomerContent;
            Caption = 'Collection Time';
        }
        field(14; "Received Date"; Date)
        {
            DataClassification = CustomerContent;
            Caption = 'Received Date';
        }
        field(15; "Received Time"; Time)
        {
            DataClassification = CustomerContent;
            Caption = 'Received Time';
        }
        field(16; "Received By"; Code[50])
        {
            DataClassification = CustomerContent;
            Caption = 'Received By';
        }
        field(17; "Started Date"; Date)
        {
            DataClassification = CustomerContent;
            Caption = 'Started Date';
        }
        field(18; "Started Time"; Time)
        {
            DataClassification = CustomerContent;
            Caption = 'Started Time';
        }
        field(19; "Started By"; Code[50])
        {
            DataClassification = CustomerContent;
            Caption = 'Started By';
        }
        field(20; "Completed Date"; Date)
        {
            DataClassification = CustomerContent;
            Caption = 'Completed Date';
        }
        field(21; "Completed Time"; Time)
        {
            DataClassification = CustomerContent;
            Caption = 'Completed Time';
        }
        field(22; "Completed By"; Code[50])
        {
            DataClassification = CustomerContent;
            Caption = 'Completed By';
        }

        // Additional fields for patient details
        field(23; "Patient Age"; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'Patient Age';
        }
        field(24; "Patient Gender"; Option)
        {
            DataClassification = CustomerContent;
            Caption = 'Patient Gender';
            OptionMembers = Male,Female;
        }
        field(25; "Patient Type"; Enum "Patient Type")
        {
            DataClassification = CustomerContent;
            Caption = 'Patient Type';
        }

        // Additional fields for test information
        field(26; "Test Category"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Test Category';
        }
        field(27; "Clinical Information"; Text[500])
        {
            DataClassification = CustomerContent;
            Caption = 'Clinical Information';
        }
        field(28; "Standard Cost"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Standard Cost';
            DecimalPlaces = 2 : 2;
        }
        field(29; "Turnaround Time"; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'Turnaround Time (Hours)';
        }

        // Additional fields for collection details
        // field(30; "Collection Type"; Enum "Collection Type")
        // {
        //     DataClassification = CustomerContent;
        //     Caption = 'Collection Type';
        // }
        field(31; "Specimen Type"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Specimen Type';
        }
        field(32; "Container Type"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Container Type';
        }
        field(33; "Collection Location"; Text[100])
        {
            DataClassification = CustomerContent;
            Caption = 'Collection Location';
        }
        field(34; "Collected By"; Code[50])
        {
            DataClassification = CustomerContent;
            Caption = 'Collected By';
        }

        // Additional fields for results and interpretation
        field(35; Interpretation; Text[1000])
        {
            DataClassification = CustomerContent;
            Caption = 'Interpretation';
        }
        field(36; "Technician Comments"; Text[500])
        {
            DataClassification = CustomerContent;
            Caption = 'Technician Comments';
        }
        field(37; "Pathologist Comments"; Text[500])
        {
            DataClassification = CustomerContent;
            Caption = 'Pathologist Comments';
        }
        field(38; "Critical Value"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Critical Value';
        }
        field(39; "Critical Value Notified"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Critical Value Notified';
        }
        field(40; "Results Entered Date"; Date)
        {
            DataClassification = CustomerContent;
            Caption = 'Results Entered Date';
        }
        field(41; "Results Entered Time"; Time)
        {
            DataClassification = CustomerContent;
            Caption = 'Results Entered Time';
        }
        field(42; "Results Entered By"; Code[50])
        {
            DataClassification = CustomerContent;
            Caption = 'Results Entered By';
        }

        // Additional fields for technical details
        field(43; "Method Used"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Method Used';
        }
        field(44; "Instrument Used"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Instrument Used';
        }
        field(45; "Reagent Lot No."; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Reagent Lot No.';
        }
        // field(46; "QC Status"; Enum "QC Status")
        // {
        //     DataClassification = CustomerContent;
        //     Caption = 'QC Status';
        // }

        // Additional fields for verification
        field(47; "Verified By"; Code[50])
        {
            DataClassification = CustomerContent;
            Caption = 'Verified By';
        }
        field(48; "Verification Date"; Date)
        {
            DataClassification = CustomerContent;
            Caption = 'Verification Date';
        }
        field(49; "Verification Time"; Time)
        {
            DataClassification = CustomerContent;
            Caption = 'Verification Time';
        }

        // Additional fields for financial information
        field(50; "Insurance Covered"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Insurance Covered';
        }
        field(51; "Authorization No."; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Authorization No.';
        }

        // Additional fields for tracking and workflow
        field(52; "Collection Start Time"; Time)
        {
            DataClassification = CustomerContent;
            Caption = 'Collection Start Time';
        }
        field(53; "Expected Completion Date"; Date)
        {
            DataClassification = CustomerContent;
            Caption = 'Expected Completion Date';
        }
        field(54; "Expected Completion Time"; Time)
        {
            DataClassification = CustomerContent;
            Caption = 'Expected Completion Time';
        }
        field(55; "Urgency Level"; Option)
        {
            DataClassification = CustomerContent;
            Caption = 'Urgency Level';
            OptionMembers = Urgent,Standard;
        }
        // field(1; "Request No."; Code[20])
        // {
        //     DataClassification = CustomerContent;
        //     Caption = 'Request No.';
        //     TableRelation = "Lab Test Request"."Request No.";
        // }
        field(56; "Line No."; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'Line No.';
        }
        field(57; "Parameter Code"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Parameter Code';
        }
        field(58; "Parameter Description"; Text[100])
        {
            DataClassification = CustomerContent;
            Caption = 'Parameter Description';
        }
        field(59; "Result Value"; Text[50])
        {
            DataClassification = CustomerContent;
            Caption = 'Result Value';
        }
        field(60; "Unit of Measure"; Text[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Unit of Measure';
        }
        field(61; "Normal Range"; Text[50])
        {
            DataClassification = CustomerContent;
            Caption = 'Normal Range';
        }
        // field(8; "Flag"; Enum "Result Flag")
        // {
        //     DataClassification = CustomerContent;
        //     Caption = 'Flag';
        // }
        field(62; "Abnormal Note"; Text[250])
        {
            DataClassification = CustomerContent;
            Caption = 'Abnormal Note';
        }

        field(63; Description; Text[100])
        {
            DataClassification = CustomerContent;
            Caption = 'Description';
        }
        field(64; Status; Option)
        {
            DataClassification = CustomerContent;
            Caption = 'Status';
            OptionMembers = "Requested","Specimen Received","In Progress","Results Entered",Completed,Cancelled;
            OptionCaption = 'Requested,Specimen Received,In Progress,Results Entered,Completed,Cancelled';
        }
        field(65; "Remaining Sample Needed"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Remaining Sample Needed';
        }

        field(66; "Ready for Dispatch"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Ready for Dispatch';
        }

        field(67; "Expected Delivery Time"; Time)
        {
            DataClassification = CustomerContent;
            Caption = 'Expected Delivery Time';
        }

        field(68; "Courier/Tracking No."; Text[50])
        {
            DataClassification = CustomerContent;
            Caption = 'Courier/Tracking No.';
        }

        field(69; "Sample Type"; Text[30])
        {
            DataClassification = CustomerContent;
            Caption = 'Sample Type';
        }

        field(70; "Sample Quantity"; Text[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Sample Quantity';
        }
        field(30; "Collection Status"; Option)
        {
            DataClassification = CustomerContent;
            OptionMembers = "Partial","Sample Collected","Fully Collected","Dispatched";
            OptionCaption = 'Partial,Sample Collected,Fully Collected,Dispatched';
            Caption = 'Collection Status';
            Editable = false;
        }
        field(72; "Sample Condition"; Text[50])
        {
            DataClassification = CustomerContent;
            Caption = 'Sample Condition';
        }

        // ... existing fields ...

        // Sample Collection Fields


        // Sample Dispatch Fields
        field(73; "Dispatch Status"; Option)
        {
            DataClassification = CustomerContent;
            Caption = 'Dispatch Status';
            OptionMembers = " ",Dispatched;
            OptionCaption = ' ,Dispatched';
        }
        field(74; "Dispatched Date"; Date)
        {
            DataClassification = CustomerContent;
            Caption = 'Dispatched Date';
        }
        field(75; "Dispatched Time"; Time)
        {
            DataClassification = CustomerContent;
            Caption = 'Dispatched Time';
        }
        field(76; "Dispatched By"; Code[50])
        {
            DataClassification = CustomerContent;
            Caption = 'Dispatched By';
            TableRelation = "User Setup";
        }

        // Lab Receiving Fields
        field(77; "Received Status"; Option)
        {
            DataClassification = CustomerContent;
            Caption = 'Received Status';
            OptionMembers = " ",Received;
            OptionCaption = ' ,Received';
        }
        field(78; "Result Statut"; Option)
        {
            DataClassification = CustomerContent;
            OptionMembers = "partial","Sample Collected","Fully Completed";
            Caption = 'Dispatched Time';
        }
        field(79; "Result Text"; Text[250])
        {
            DataClassification = CustomerContent;
            Caption = 'Result Text';
        }
        field(80; "Abnormal Flag"; Option)
        {
            DataClassification = CustomerContent;
            Caption = 'Abnormal Flag';
            OptionMembers = "Normal","Abnormal","Critical";
            OptionCaption = 'Normal,Abnormal,Critical';
        }

        field(81; "Units"; Text[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Units';
        }
        field(82; "Approved By"; Code[50])
        {
            DataClassification = CustomerContent;
            Caption = 'Approved By';
            TableRelation = "User Setup";
        }
        field(83; "Dispatched To Dashboard"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Approved By';
        }








    }

    keys
    {
        key(PK; "Request No.")
        {
            Clustered = true;
        }
        key(Patient; "Patient No.", "Request Date") { }
        key(Visit; "Visit No.", "Request Date") { }

        key(TestCode; "Test Code", "Request Date") { }

    }

    fieldgroups
    {
        fieldgroup(DropDown; "Request No.", "Patient Name", "Test Description", "Request Date")
        {
        }
        fieldgroup(Brick; "Request No.", "Patient Name", "Test Description")
        {
        }
    }

    trigger OnInsert()
    var
        Noseries: Codeunit "No. Series";
        Human: Record "Human Resources Setup";
    begin
        if "Request No." = '' then
            Human.Get();
        // Get Patient No. from No. Series
        // if "No." = '' then begin
        //     PatientSetup.Get();
        human.TestField("Request No.");
        //     PatientSetup.TestField("Patient Nos.");
        "Request No." := Noseries.GetNextNo(Human."Request No.", 0D, true);
        //     NoSeriesMgt.InitSeries(PatientSetup."Patient Nos.", xRec."No. Series", 0D, "No.", "No. Series");
    end;

    // local procedure GenerateRequestNo(): Code[20]
    // var
    //     NoSeriesManagement: Codeunit NoSeriesManagement;
    //     LabSetup: Record "Laboratory Setup";
    // begin
    //     // This would typically use a number series
    //     // For now, generating a simple sequential number
    //     exit('LAB' + Format(CurrentDateTime, 0, '<Year4><Month,2><Day,2><Hours24,2><Minutes,2><Seconds,2>'));
    // end;
}