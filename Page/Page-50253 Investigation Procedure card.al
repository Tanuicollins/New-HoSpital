page 50253 "Investigation Procedure Card"
{
    PageType = Card;
    ApplicationArea = All;
    UsageCategory = Documents;
    SourceTable = "Investigation Procedure Line";
    Caption = 'Investigation/Procedure Order';

    layout
    {
        area(Content)
        {
            group(General)
            {
                Caption = 'General Information';
                field("Visit No."; Rec."Visit No.")
                {
                    ApplicationArea = All;
                    Importance = Promoted;
                    trigger OnValidate()
                    begin
                        UpdatePatientInfo();
                    end;

                }
                // field("Patient No."; Rec."Patient No.")
                // {
                //     ApplicationArea = All;
                //     Importance = Promoted;
                // }
                field("Patient Name"; Rec."Patient Name")
                {
                    ApplicationArea = All;
                    Importance = Promoted;
                    Editable = false;
                }
            }

            group(OrderDetails)
            {
                Caption = 'Order Details';
                field("Item Type"; Rec."Item Type")
                {
                    ApplicationArea = All;
                    Importance = Promoted;
                    ShowMandatory = true;

                    trigger OnValidate()
                    begin
                        CurrPage.Update(true);
                    end;
                }
                field("Item Code"; Rec."Item Code")
                {
                    ApplicationArea = All;
                    // ShowMandatory = true;

                    trigger OnValidate()
                    var
                        InvProcItem: Record "Investigation Procedure Item";
                    begin
                        if InvProcItem.Get(Rec."Item Code") then begin
                            Rec."Item Description" := InvProcItem.Description;
                            Rec."Default Department" := InvProcItem."Default Department";
                            Rec."Estimated Duration" := InvProcItem."Estimated Duration";
                            Rec."Standard Cost" := InvProcItem."Standard Cost";
                        end;
                    end;
                }
                field("Item Description"; Rec."Item Description")
                {
                    ApplicationArea = All;
                    Importance = Promoted;
                    // ShowMandatory = true;
                }
                field("Default Department"; Rec."Default Department")
                {
                    ApplicationArea = All;
                    Editable = false;
                }
                field(Priority; Rec.Priority)
                {
                    ApplicationArea = All;
                    Importance = Promoted;
                }
                field("Instructions"; Rec."Instructions")
                {
                    ApplicationArea = All;
                    MultiLine = true;
                }
            }

            group(Scheduling)
            {
                Caption = 'Scheduling';
                field("Scheduled Date"; Rec."Scheduled Date")
                {
                    ApplicationArea = All;
                }
                field("Scheduled Time"; Rec."Scheduled Time")
                {
                    ApplicationArea = All;
                }
                field("Estimated Duration"; Rec."Estimated Duration")
                {
                    ApplicationArea = All;
                    Caption = 'Estimated Duration (min)';
                }
            }

            group(Result)
            {
                Caption = 'Results & Interpretation';
                field(Status; Rec.Status)
                {
                    ApplicationArea = All;
                    Importance = Promoted;
                }
                field(Results; Rec.Results)
                {
                    ApplicationArea = All;
                    MultiLine = true;
                }
                field(Interpretation; Rec.Interpretation)
                {
                    ApplicationArea = All;
                    MultiLine = true;
                }
                field("Standard Cost"; Rec."Standard Cost")
                {
                    ApplicationArea = All;
                    Editable = false;
                }
            }
        }
    }

    actions
    {
        area(Processing)
        {
            action("Save Order")
            {
                ApplicationArea = All;
                Caption = 'Save Order';
                Image = Save;
                Promoted = true;
                PromotedCategory = Process;
                PromotedIsBig = true;
                ShortCutKey = 'Ctrl+S';
                ToolTip = 'Save this investigation/procedure order';

                trigger OnAction()
                begin
                    if Rec."Item Description" = '' then
                        Error('Please enter Item Description.');

                    Rec.Status := Rec.Status::Ordered;
                    if Rec.Insert(true) then
                        Message('Order saved successfully for %1.', Rec."Item Description")
                    else
                        Message('Order updated successfully.');
                end;
            }

            action("Send to Lab")
            {
                ApplicationArea = All;
                Caption = 'Send to Lab';
                Image = SendTo;
                Promoted = true;
                PromotedCategory = Process;
                PromotedIsBig = true;
                ToolTip = 'Send this investigation order to the laboratory for processing';

                trigger OnAction()
                begin
                    SendToLab();
                end;


            }
            action("Send to Phlebotomy")
            {
                ApplicationArea = All;
                Caption = 'Send to Phlebotomy';
                Image = SendTo;
                Promoted = true;
                PromotedCategory = Process;
                PromotedIsBig = true;
                ToolTip = 'Send this investigation order to the laboratory for processing';

                trigger OnAction()
                begin
                    SendToPhlebotomy();
                end;



            }
            action("Send to Radiology")
            {
                ApplicationArea = All;
                Caption = 'Send to Radiology';
                Image = SendTo;
                Promoted = true;
                PromotedCategory = Process;
                PromotedIsBig = true;
                ToolTip = 'Send this investigation order to the laboratory for processing';

                trigger OnAction()
                begin
                    SendRadiology();
                end;


            }

            action("Order Another")
            {
                ApplicationArea = All;
                Caption = 'Order Another';
                Image = New;
                Promoted = true;
                PromotedCategory = Process;
                ToolTip = 'Save this order and create another one';

                trigger OnAction()
                var
                    NewLine: Record "Investigation Procedure Line";
                    NewCard: Page "Investigation Procedure Card";
                begin
                    CurrPage.SaveRecord();

                    NewLine.Init();
                    NewLine."Visit No." := Rec."Visit No.";
                    // NewLine."Patient No." := Rec."Patient No.";
                    NewLine."Patient Name" := Rec."Patient Name";
                    NewCard.SetRecord(NewLine);
                    NewCard.Run();
                end;
            }

            action("View Lab Requests")
            {
                ApplicationArea = All;
                Caption = 'View Lab Requests';
                Image = ListPage;
                Promoted = true;
                PromotedCategory = Process;
                ToolTip = 'View all lab test requests for this patient';

                trigger OnAction()
                var
                    LabTestRequest: Record "Lab Test Request";
                begin
                    // LabTestRequest.SetRange("Patient No.", Rec."Patient No.");
                    LabTestRequest.SetRange("Visit No.", Rec."Visit No.");
                    Page.Run(Page::"Lab Test Request List", LabTestRequest);
                end;
            }
        }
    }

    local procedure ConvertPriorityToLab(InvestigationPriority: Enum "Lab Test Priority"): Enum "Lab Test Priority"
    var
        LabPriority: Enum "Lab Test Priority";
    begin
        case InvestigationPriority of
            InvestigationPriority::Stat:
                exit(LabPriority::Stat);
            InvestigationPriority::Urgent:
                exit(LabPriority::Urgent);
            InvestigationPriority::Routine:
                exit(LabPriority::Routine);
            else
                exit(LabPriority::Routine);
        end;
    end;

    local procedure UpdatePatientInfo()
    var
        Patient: Record Visit;
    begin
        if Patient.Get(Rec."Visit No.") then begin

            Rec."Patient Name" := Patient."Patient Name";

            // Optionally load other patient details
        end else begin
            Rec."Patient Name" := '';
        end;
    end;

    local procedure SendToLab()
    var
        LabTestRequest: Record "Lab Test Request";
        LabSetup: Record "Laboratory Setup";
        NoSeriesMgt: Codeunit NoSeriesManagement;
    begin
        // Validate that required fields are filled
        if Rec."Item Description" = '' then
            Error('Please enter Item Description before sending to lab.');

        if Rec."Item Code" = '' then
            Error('Please select an Item Code before sending to lab.');

        if Rec.Status <> Rec.Status::Ordered then
            Error('Only orders with status "Ordered" can be sent to lab.');

        // Check if already sent to lab
        if Rec."Sent to Lab" then
            if not Confirm('This order has already been sent to lab. Send again?', false) then
                exit;

        // Initialize lab setup
        if not LabSetup.Get() then begin
            LabSetup.Init();
            LabSetup.Insert();
        end;

        // Create lab test request
        LabTestRequest.Init();

        // LabTestRequest."Patient No." := Rec."Patient No.";
        LabTestRequest."Patient Name" := Rec."Patient Name";
        LabTestRequest."Visit No." := Rec."Visit No.";
        LabTestRequest."Test Code" := Rec."Item Code";
        LabTestRequest."Test Description" := Rec."Item Description";
        LabTestRequest."Request Date" := Today();
        LabTestRequest."Request Time" := Time();
        LabTestRequest."Requested By" := UserId;

        if LabTestRequest.Insert(true) then begin
            // Mark as sent to lab
            Rec."Sent to Lab" := true;
            Rec."Sent to Lab Date" := CurrentDateTime;
            Rec.Modify(true);

            Message('Order successfully sent to laboratory. Lab Request No: %1', LabTestRequest."Request No.");

            // Optionally open the lab test request
            Page.Run(Page::"Lab Test Request Card", LabTestRequest);
        end else begin
            Error('Failed to create lab test request. Please try again.');
        end;
    end;

    local procedure SendToPhlebotomy()
    var
        LabTestRequest: Record "Phlebotomy Request";
        LabSetup: Record "Laboratory Setup";
        NoSeriesMgt: Codeunit NoSeriesManagement;
    begin
        // Validate that required fields are filled
        if Rec."Item Description" = '' then
            Error('Please enter Item Description before sending to lab.');

        if Rec."Item Code" = '' then
            Error('Please select an Item Code before sending to lab.');

        if Rec.Status <> Rec.Status::Ordered then
            Error('Only orders with status "Ordered" can be sent to lab.');

        // Check if already sent to lab
        if Rec."Sent to Lab" then
            if not Confirm('This order has already been sent to lab. Send again?', false) then
                exit;

        // Initialize lab setup
        if not LabSetup.Get() then begin
            LabSetup.Init();
            LabSetup.Insert();
        end;

        // Create lab test request
        LabTestRequest.Init();
        //LabTestRequest."Request No." := NoSeriesMgt.GetNextNo(LabSetup."Lab Test Request Nos.", Today(), true);
        // LabTestRequest."Patient No." := Rec."Patient No.";
        LabTestRequest."Patient Name" := Rec."Patient Name";
        LabTestRequest."Visit No." := Rec."Visit No.";
        LabTestRequest."Test Code" := Rec."Item Code";
        LabTestRequest."Test Description" := Rec."Item Description";
        LabTestRequest."Request Date" := Today();
        LabTestRequest."Request Time" := Time();
        LabTestRequest."Requested By" := UserId;
        if LabTestRequest.Insert(true) then begin
            Rec."Sent to Lab Date" := CurrentDateTime;
            Rec.Modify(true);

            Message('Order successfully sent to Phlebotomy. Phlebotomy Request No: %1', LabTestRequest."Request No.");

        end else begin
            Error('Failed to create Phlebotomy test request. Please try again.');
        end;
    end;


    local procedure SendRadiology()
    var
        LabTestRequest: Record "Radiology Request";
        LabSetup: Record "Laboratory Setup";
        NoSeriesMgt: Codeunit NoSeriesManagement;
    begin
        // Validate that required fields are filled
        if Rec."Item Description" = '' then
            Error('Please enter Item Description before sending to lab.');

        if Rec."Item Code" = '' then
            Error('Please select an Item Code before sending to lab.');

        if Rec.Status <> Rec.Status::Ordered then
            Error('Only orders with status "Ordered" can be sent to Radiology.');

        // Check if already sent to lab
        if Rec."Sent to Lab" then
            if not Confirm('This order has already been sent to Radiology Send again?', false) then
                exit;

        // Initialize lab setup
        if not LabSetup.Get() then begin
            LabSetup.Init();
            LabSetup.Insert();
        end;

        // Create lab test request
        LabTestRequest.Init();

        // LabTestRequest."Patient No." := Rec."Patient No.";
        LabTestRequest."Patient Name" := Rec."Patient Name";
        LabTestRequest."Visit No." := Rec."Visit No.";
        LabTestRequest."Procedure Code" := Rec."Item Code";
        LabTestRequest."Procedure Description" := Rec."Item Description";
        LabTestRequest."Request Date" := Today();
        LabTestRequest."Scheduled Time" := Time();
        LabTestRequest."Requested By" := UserId;

        if LabTestRequest.Insert(true) then begin
            // Mark as sent to lab
            Rec."Sent to Lab" := true;
            Rec."Sent to Lab Date" := CurrentDateTime;
            Rec.Modify(true);

            Message('Order successfully sent to Radiology. Lab Request No: %1', LabTestRequest."Request No.");

            // Optionally open the lab test request

        end else begin
            Error('Failed to create Radiology test request. Please try again.');
        end;
    end;
}