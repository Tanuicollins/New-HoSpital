page 50390 "Phlebotomy Dispatched List"
{
    PageType = List;
    ApplicationArea = All;
    UsageCategory = Lists;
    SourceTable = "Phlebotomy Request";
    Caption = 'Phlebotomy Dispatched Samples';
    CardPageId = "Phlebotomy Request Card";
    Editable = false;

    layout
    {
        area(Content)
        {
            repeater(General)
            {
                field("Request No."; Rec."Request No.")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the unique identifier for the phlebotomy request.';
                }
                field("Lab No."; Rec."Lab No.")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the laboratory number for tracking.';
                }
                field("Patient Name"; Rec."Patient Name")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the name of the patient.';
                }
                field("Patient Type"; Rec."Patient Type")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the type of patient.';
                }
                // field("Dispatch Status"; Rec."Dispatch Status")
                // {
                //     ApplicationArea = All;
                //     ToolTip = 'Specifies the dispatch status.';
                //     StyleExpr = DispatchStatusStyle;
                // }
                // field("Dispatched Date"; Rec."Dispatched Date")
                // {
                //     ApplicationArea = All;
                //     ToolTip = 'Specifies when sample was dispatched.';
                // }
                // field("Dispatched Time"; Rec."Dispatched Time")
                // {
                //     ApplicationArea = All;
                //     ToolTip = 'Specifies the time of dispatch.';
                // }
                // field("Dispatched By"; Rec."Dispatched By")
                // {
                //     ApplicationArea = All;
                //     ToolTip = 'Specifies who dispatched the sample.';
                // }
                // field("Courier/Tracking No."; Rec."Courier/Tracking No.")
                // {
                //     ApplicationArea = All;
                //     ToolTip = 'Specifies the courier or tracking number.';
                // }
                // field("Expected Delivery"; Rec."Expected Delivery")
                // {
                //     ApplicationArea = All;
                //     ToolTip = 'Specifies expected delivery time to lab.';
                // }
                // field("Received Status"; Rec."Received Status")
                // {
                //     ApplicationArea = All;
                //     ToolTip = 'Specifies if sample was received in lab.';
                //     StyleExpr = ReceivedStatusStyle;
                // }
                // field("Received Date"; Rec."Received Date")
                // {
                //     ApplicationArea = All;
                //     ToolTip = 'Specifies when sample was received in lab.';
                // }
                // field("Received Time"; Rec."Received Time")
                // {
                //     ApplicationArea = All;
                //     ToolTip = 'Specifies the time of receipt in lab.';
                // }
                // field("Received By"; Rec."Received By")
                // {
                //     ApplicationArea = All;
                //     ToolTip = 'Specifies who received the sample in lab.';
                // }
            }
        }
    }

    actions
    {
        area(Processing)
        {
            action("Mark as Received")
            {
                ApplicationArea = All;
                Caption = 'Mark as Received';
                Image = Receive;
                Promoted = true;
                PromotedCategory = Process;
                PromotedIsBig = true;
                ToolTip = 'Mark sample as received in laboratory.';

                // trigger OnAction()
                // begin
                //     if Confirm('Mark sample for request %1 as received in lab?', true, Rec."Lab No.") then begin
                //         Rec."Received Status" := Rec."Received Status"::Received;
                //         Rec."Received Date" := Today();
                //         Rec."Received Time" := Time();
                //         Rec."Received By" := UserId;
                //         Rec.Modify(true);
                //         Message('Sample for request %1 marked as received in lab.', Rec."Lab No.");
                //     end;
                // end;
            }

            action("Update Tracking Info")
            {
                ApplicationArea = All;
                Caption = 'Update Tracking Info';
                Image = Track;
                Promoted = true;
                PromotedCategory = Process;
                ToolTip = 'Update courier and tracking information.';

                // trigger OnAction()
                // var
                //     TrackingNo: Text;
                // begin
                //     TrackingNo := Rec."Courier/Tracking No.";
                //     if InputBox('Enter courier/tracking number:', 'Tracking Info', TrackingNo) then begin
                //         Rec."Courier/Tracking No." := TrackingNo;
                //         Rec.Modify(true);
                //         Message('Tracking information updated for request %1.', Rec."Lab No.");
                //     end;
                // end;
            }

            action("Batch Receive")
            {
                ApplicationArea = All;
                Caption = 'Batch Receive';
                Image = Batch;
                Promoted = true;
                PromotedCategory = Process;
                ToolTip = 'Mark multiple samples as received at once.';

                // trigger OnAction()
                // var
                //     PhlebotomyRequest: Record "Phlebotomy Request";
                //     Count: Integer;
                // begin
                //     CurrPage.SetSelectionFilter(PhlebotomyRequest);
                //     Count := PhlebotomyRequest.Count;

                //     if Count = 0 then
                //         Error('Please select samples to mark as received.');

                //     if Confirm('Mark %1 selected samples as received in lab?', true, Count) then begin
                //         PhlebotomyRequest.ModifyAll("Received Status", PhlebotomyRequest."Received Status"::Received);
                //         PhlebotomyRequest.ModifyAll("Received Date", Today());
                //         PhlebotomyRequest.ModifyAll("Received Time", Time());
                //         PhlebotomyRequest.ModifyAll("Received By", UserId);
                //         Message('%1 samples marked as received in lab.', Count);
                //     end;
                // end;
            }
        }

        area(Navigation)
        {
            action(OpenRequestCard)
            {
                ApplicationArea = All;
                Caption = 'Open Request Card';
                Image = Edit;
                Promoted = true;
                PromotedCategory = Process;
                ToolTip = 'Open the detailed phlebotomy request card.';
                // RunObject = Page "Phlebotomy Request Card";
                // RunPageLink = "Request No." = field("Request No.");
            }

            action(ShowPendingReceipt)
            {
                ApplicationArea = All;
                Caption = 'Pending Receipt';
                Image = Filter;
                Promoted = true;
                PromotedCategory = Process;
                ToolTip = 'Show dispatched samples pending receipt in lab.';

                // trigger OnAction()
                // begin
                //     Rec.SetRange("Received Status", Rec."Received Status"::" ");
                //     CurrPage.Update(false);
                // end;
            }
        }
    }

    trigger OnOpenPage()
    begin
        // Rec.SetRange("Dispatch Status", Rec."Dispatch Status"::Dispatched);
        // Rec.SetCurrentKey("Dispatched Date", "Dispatched Time");
        // Rec.Ascending(false);
    end;

    trigger OnAfterGetRecord()
    begin
        SetStyleExpressions();
    end;

    local procedure SetStyleExpressions()
    begin
        DispatchStatusStyle := 'Favorable';

        // case Rec."Received Status" of
        //     Rec."Received Status"::Received:
        //         ReceivedStatusStyle := 'Favorable';
        //     else
        //         ReceivedStatusStyle := 'Standard';
        // end;
    end;

    var
        DispatchStatusStyle: Text;
        ReceivedStatusStyle: Text;
}