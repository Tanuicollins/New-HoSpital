table 50250 "Investigation Procedure Line"
{
    DataClassification = CustomerContent;
    Caption = 'Investigation Procedure Line';
    DrillDownPageId = "Investigation Procedure List";
    LookupPageId = "Investigation Procedure List";

    fields
    {
        field(1; "Line No."; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'Line No.';
            AutoIncrement = true;
        }
        field(2; "Visit No."; Code[20])  // Keep only this one
        {
            DataClassification = CustomerContent;
            Caption = 'Visit No.';
            TableRelation = Visit."Visit No.";
        }
        // field(3; "Patient No."; Code[20])
        // {
        //     DataClassification = CustomerContent;
        //     Caption = 'Patient No.';
        //     // TableRelation = Patient."No.";
        // }
        field(4; "Patient Name"; Text[100])
        {
            DataClassification = CustomerContent;
            Caption = 'Patient Name';
            Editable = false;
        }
        field(5; "Item Type"; Option)
        {
            DataClassification = CustomerContent;
            Caption = 'Item Type';
            OptionMembers = Investigation,Procedure,"Radiology","Laboratory","Pathology","Other";
            OptionCaption = 'Investigation,Procedure,Radiology,Laboratory,Pathology,Other';
        }
        field(6; "Item Code"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Item Code';
            TableRelation = "Investigation Procedure Item".Code where("Item Type" = field("Item Type"));
        }
        field(7; "Item Description"; Text[100])
        {
            DataClassification = CustomerContent;
            Caption = 'Item Description';
            TableRelation = "Investigation Procedure Item".Description;
            ValidateTableRelation = false;

            trigger OnValidate()
            var
                InvProcItem: Record "Investigation Procedure Item";
            begin
                if "Item Description" <> '' then begin
                    InvProcItem.SetRange(Description, "Item Description");
                    if InvProcItem.FindFirst() then begin
                        "Item Code" := InvProcItem.Code;
                        "Item Type" := InvProcItem."Item Type";
                        "Default Department" := InvProcItem."Default Department";
                        "Estimated Duration" := InvProcItem."Estimated Duration";
                        "Standard Cost" := InvProcItem."Standard Cost";
                    end;
                end;
            end;
        }
        field(8; "Default Department"; Code[30])
        {
            DataClassification = CustomerContent;
            Caption = 'Default Department';
            // TableRelation = Department.Code;
            Editable = false;
        }
        field(9; "Order Date"; Date)
        {
            DataClassification = CustomerContent;
            Caption = 'Order Date';
            Editable = false;
        }
        field(10; "Order Time"; Time)
        {
            DataClassification = CustomerContent;
            Caption = 'Order Time';
            Editable = false;
        }
        field(11; "Ordered By"; Code[50])
        {
            DataClassification = EndUserIdentifiableInformation;
            Caption = 'Ordered By';
            TableRelation = "User Setup"."User ID";
            Editable = false;
        }
        field(12; "Priority"; Option)
        {
            DataClassification = CustomerContent;
            Caption = 'Priority';
            OptionMembers = "Routine","Urgent","Stat";
            OptionCaption = 'Routine,Urgent,Stat';
        }
        field(13; "Status"; Option)
        {
            DataClassification = CustomerContent;
            Caption = 'Status';
            OptionMembers = Ordered,"In Progress",Completed,Cancelled,"Results Available";
            OptionCaption = 'Ordered,In Progress,Completed,Cancelled,Results Available';
        }
        field(14; "Instructions"; Text[250])
        {
            DataClassification = CustomerContent;
            Caption = 'Special Instructions';
        }
        field(15; "Estimated Duration"; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'Estimated Duration (min)';
            MinValue = 0;
        }
        field(16; "Scheduled Date"; Date)
        {
            DataClassification = CustomerContent;
            Caption = 'Scheduled Date';
        }
        field(17; "Scheduled Time"; Time)
        {
            DataClassification = CustomerContent;
            Caption = 'Scheduled Time';
        }
        field(18; "Start Date"; Date)
        {
            DataClassification = CustomerContent;
            Caption = 'Start Date';
            Editable = false;
        }
        field(19; "Start Time"; Time)
        {
            DataClassification = CustomerContent;
            Caption = 'Start Time';
            Editable = false;
        }
        field(20; "Completed Date"; Date)
        {
            DataClassification = CustomerContent;
            Caption = 'Completed Date';
            Editable = false;
        }
        field(21; "Completed Time"; Time)
        {
            DataClassification = CustomerContent;
            Caption = 'Completed Time';
            Editable = false;
        }
        field(22; "Results"; Text[500])
        {
            DataClassification = CustomerContent;
            Caption = 'Results/Finding';
        }
        field(23; "Interpretation"; Text[250])
        {
            DataClassification = CustomerContent;
            Caption = 'Interpretation';
        }
        field(24; "Standard Cost"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Standard Cost';
            DecimalPlaces = 2;
            Editable = false;
        }
        field(25; "Actual Cost"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Actual Cost';
            DecimalPlaces = 2;
            Editable = false;
        }
        field(26; "Billing Status"; Option)
        {
            DataClassification = CustomerContent;
            Caption = 'Billing Status';
            OptionMembers = "Not Billed","Billed","Partially Paid",Paid;
            OptionCaption = 'Not Billed,Billed,Partially Paid,Paid';
        }
        field(50260; "Sent to Lab"; Boolean)
        {
            Caption = 'Sent to Lab';
            Description = 'Indicates if this order has been sent to the laboratory';

        }

        field(50261; "Sent to Lab Date"; DateTime)
        {
            Caption = 'Sent to Lab Date';
            Description = 'Date and time when this order was sent to laboratory';

        }

    }

    keys
    {
        key(PK; "Visit No.", "Line No.")
        {
            Clustered = true;
        }
        key(Patient; "Order Date")
        {
        }
        key(Status; Status, "Item Type")
        {
        }
        key(Department; "Default Department", Status)
        {
        }
        key(Scheduled; "Scheduled Date", "Scheduled Time")
        {
        }
    }

    fieldgroups
    {
        fieldgroup(DropDown; "Item Description", Status, "Order Date")
        {
        }
    }

    // trigger OnInsert()
    // begin
    //     "Order Date" := Today();
    //     "Order Time" := Time();
    //     "Ordered By" := UserId;

    //     if Status = Status::Ordered then;
    // end;

    trigger OnModify()
    begin
        // Update actual cost when completed
        if (xRec.Status <> Status) and (Status = Status::Completed) then begin
            "Completed Date" := Today();
            "Completed Time" := Time();
            "Actual Cost" := "Standard Cost"; // In real scenario, this might come from billing system
        end;
    end;
}