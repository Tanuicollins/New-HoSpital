page 50336 "Lab Dispatched Sample List"
{
    PageType = List;
    ApplicationArea = All;
    UsageCategory = Lists;
    SourceTable = "Lab Test Request";
    Caption = 'Dispatched Samples';
    CardPageId = "Lab Test Request Card";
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
                    ToolTip = 'Specifies the unique identifier for the lab test request.';
                }
                field("Patient No."; Rec."Patient No.")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the patient number.';
                }
                field("Patient Name"; Rec."Patient Name")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the name of the patient.';
                }
                field("Test Code"; Rec."Test Code")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the code for the laboratory test.';
                }
                field("Test Description"; Rec."Test Description")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the description of the laboratory test.';
                }
                field("Dispatched Date"; Rec."Dispatched Date")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the date when sample was dispatched.';
                }
                field("Dispatched Time"; Rec."Dispatched Time")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the time when sample was dispatched.';
                }
                field("Dispatched By"; Rec."Dispatched By")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies who dispatched the sample.';
                }
                field("Expected Delivery Time"; Rec."Expected Delivery Time")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the expected delivery time to lab.';
                }
                field("Courier/Tracking No."; Rec."Courier/Tracking No.")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the courier or tracking number.';
                }
                field("Received Status"; Rec."Received Status")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies if sample has been received in lab.';
                    StyleExpr = ReceivedStatusStyle;
                }
                field("Received Date"; Rec."Received Date")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies when sample was received in lab.';
                }
                // field("Collection Status"; Rec."Collectiion Status")
                // {
                //     ApplicationArea = All;
                //     ToolTip = 'Specifies if sample is ready to be dispatched to lab.';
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

                trigger OnAction()
                begin
                    if Confirm('Mark sample for request %1 as received in lab?', true, Rec."Request No.") then begin
                        Rec."Received Status" := Rec."Received Status"::Received;
                        Rec."Received Date" := Today();
                        Rec."Received Time" := Time();
                        Rec."Received By" := UserId;
                        Rec.Modify(true);
                        Message('Sample for request %1 marked as received in lab.', Rec."Request No.");
                    end;
                end;
            }

            action("Update Tracking Info")
            {
                ApplicationArea = All;
                Caption = 'Update Tracking Info';
                Image = Track;
                Promoted = true;
                PromotedCategory = Process;
                ToolTip = 'Update courier and tracking information.';

                trigger OnAction()
                var
                    TrackingNo: Text;
                begin
                    TrackingNo := Rec."Courier/Tracking No.";
                    // if InputBox('Enter courier/tracking number:', 'Tracking Info', TrackingNo) then begin
                    //     Rec."Courier/Tracking No." := TrackingNo;
                    Rec.Modify(true);
                    Message('Tracking information updated for request %1.', Rec."Request No.");
                end;

            }
            action("Dispatch Results to Doctor")
            {
                ApplicationArea = All;
                Caption = 'Dispatch Results to Doctor';
                Image = SendTo;
                Promoted = true;
                PromotedCategory = Process;
                PromotedIsBig = true;
                ToolTip = 'Dispatch the completed test results to the doctor dashboard.';
                // Enabled = Rec."Collection Status" = Rec."Collection Status::

                trigger OnAction()
                var
                    LabResult: Record "Lab Result";
                    DispatchMgmt: Codeunit "Lab Results Dispatch Mgmt";
                begin
                    // Check if results exist and are completed
                    if not LabResult.Get(Rec."Request No.") then begin
                        Error('No lab results found for request %1.', Rec."Request No.");
                    end;

                    if LabResult."Result Status" <> LabResult."Result Status"::Completed then begin
                        Error('Results for request %1 are not completed. Cannot dispatch.', Rec."Request No.");
                    end;

                    // Dispatch to doctor dashboard
                    if DispatchMgmt.DispatchToDoctorDashboard(Rec."Request No.") then begin
                        Message('Results for request %1 have been successfully dispatched to the doctor dashboard.', Rec."Request No.");

                        // Update dispatch status
                        // Rec."Results Dispatched" := true;
                        Rec."Dispatched Date" := Today;
                        Rec."Dispatched Time" := Time;
                        Rec.Modify();
                    end else begin
                        Error('Failed to dispatch results to doctor dashboard.');
                    end;
                end;
            }


            action("Batch Receive")
            {
                ApplicationArea = All;
                Caption = 'Batch Receive';
                Image = Batch;
                Promoted = true;
                PromotedCategory = Process;
                ToolTip = 'Mark multiple samples as received at once.';

                trigger OnAction()
                var
                    LabTestRequest: Record "Lab Test Request";
                    Count: Integer;
                begin
                    CurrPage.SetSelectionFilter(LabTestRequest);
                    Count := LabTestRequest.Count;

                    if Count = 0 then
                        Error('Please select samples to mark as received.');

                    if Confirm('Mark %1 selected samples as received in lab?', true, Count) then begin
                        LabTestRequest.ModifyAll("Received Status", LabTestRequest."Received Status"::Received);
                        LabTestRequest.ModifyAll("Received Date", Today());
                        LabTestRequest.ModifyAll("Received Time", Time());
                        LabTestRequest.ModifyAll("Received By", UserId);
                        Message('%1 samples marked as received in lab.', Count);
                    end;
                end;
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
                ToolTip = 'Open the detailed lab test request card.';
                RunObject = Page "Lab Test Request Card";
                RunPageLink = "Request No." = field("Request No.");
            }

            action(ShowPendingReceipt)
            {
                ApplicationArea = All;
                Caption = 'Pending Receipt';
                Image = Filter;
                Promoted = true;
                PromotedCategory = Process;
                ToolTip = 'Show dispatched samples pending receipt in lab.';

                trigger OnAction()
                begin
                    Rec.SetRange("Received Status", Rec."Received Status"::" ");
                    CurrPage.Update(false);
                end;
            }
        }
    }

    trigger OnOpenPage()
    begin
        Rec.SetRange("Collection Status", Rec."Collection Status"::Dispatched);
        Rec.SetCurrentKey("Dispatched Date", "Dispatched Time");
        Rec.Ascending(false);
    end;

    trigger OnAfterGetRecord()
    begin
        SetStyleExpressions();
    end;

    local procedure SetStyleExpressions()
    begin
        case Rec."Received Status" of
            Rec."Received Status"::Received:
                ReceivedStatusStyle := 'Favorable';
            else
                ReceivedStatusStyle := 'Standard';
        end;
    end;

    var
        ReceivedStatusStyle: Text;
}