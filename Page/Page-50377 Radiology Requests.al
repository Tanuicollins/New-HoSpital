page 50377 "Radiology Requests"
{
    ApplicationArea = All;
    Caption = 'Radiology Requests';
    PageType = List;
    SourceTable = "Radiology Request";
    CardPageId = "Radiology Request Card";
    // Editable = false;
    // InsertAllowed = false;
    // ModifyAllowed = false;
    PromotedActionCategories = 'New,Process,Report,Request,Radiology';

    layout
    {
        area(content)
        {
            repeater(General)
            {
                field("Request No."; Rec."Request No.")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the number of the radiology request.';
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
                field("Procedure Code"; Rec."Procedure Code")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the radiology procedure code.';
                }
                field("Procedure Description"; Rec."Procedure Description")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the description of the radiology procedure.';
                }
                field("Procedure Type"; Rec."Procedure Type")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the type of radiology procedure.';
                }
                field("Request Date"; Rec."Request Date")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the date when the request was created.';
                }
                field("Requested By"; Rec."Requested By")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the physician who requested the procedure.';
                }
                field(Status; Rec.Status)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the status of the radiology request.';
                    Style = Strong;
                    StyleExpr = StatusStyleExpr;
                }
                field(Priority; Rec.Priority)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the priority of the radiology request.';
                }
                field("Scheduled Date"; Rec."Scheduled Date")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the scheduled date for the procedure.';
                }
                field("Scheduled Time"; Rec."Scheduled Time")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the scheduled time for the procedure.';
                }
                field("Radiologist"; Rec."Radiologist")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the radiologist assigned to the procedure.';
                }
                field("Completed Date"; Rec."Completed Date")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the date when the procedure was completed.';
                }
                field("Ready for Dispatch"; Rec."Ready for Dispatch")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies if results are ready for dispatch.';
                }
                field("Results Dispatched"; Rec."Results Dispatched")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies if results have been dispatched.';
                }
            }
        }
    }

    actions
    {
        area(Processing)
        {
            action(NewRequest)
            {
                ApplicationArea = All;
                Caption = 'New Request';
                Image = NewDocument;
                Promoted = true;
                PromotedCategory = Category4;
                PromotedIsBig = true;
                ToolTip = 'Create a new radiology request.';

                trigger OnAction()
                var
                    RadiologyRequest: Record "Radiology Request";
                begin
                    RadiologyRequest.Init();
                    RadiologyRequest.Insert(true);
                    Page.Run(Page::"Radiology Request Card", RadiologyRequest);
                end;
            }

            action(ProcessRequest)
            {
                ApplicationArea = All;
                Caption = 'Process Request';
                Image = Process;
                Promoted = true;
                PromotedCategory = Category4;
                PromotedIsBig = true;
                ToolTip = 'Process the selected radiology request.';
                Enabled = Rec.Status = Rec.Status::Pending;

                trigger OnAction()
                begin
                    Rec.ProcessRequest();
                    CurrPage.Update();
                end;
            }

            action(StartProcedure)
            {
                ApplicationArea = All;
                Caption = 'Start Procedure';
                Image = Start;
                Promoted = true;
                PromotedCategory = Category4;
                ToolTip = 'Mark the radiology procedure as in progress.';
                Enabled = Rec.Status = Rec.Status::Scheduled;

                trigger OnAction()
                begin
                    if Confirm('Start procedure for request %1?', true, Rec."Request No.") then begin
                        Rec.Status := Rec.Status::"In Progress";
                        Rec.Modify();
                        CurrPage.Update();
                        Message('Procedure started for request %1.', Rec."Request No.");
                    end;
                end;
            }

            action(CompleteRequest)
            {
                ApplicationArea = All;
                Caption = 'Complete Procedure';
                Image = Completed;
                Promoted = true;
                PromotedCategory = Category4;
                ToolTip = 'Mark the radiology procedure as completed.';
                Enabled = Rec.Status = Rec.Status::"In Progress";

                trigger OnAction()
                begin
                    Rec.CompleteRequest();
                    CurrPage.Update();
                end;
            }

            action(MarkReportReady)
            {
                ApplicationArea = All;
                Caption = 'Mark Report Ready';
                Image = Approved;
                Promoted = true;
                PromotedCategory = Category4;
                ToolTip = 'Mark the radiology report as ready for dispatch.';
                Enabled = Rec.Status = Rec.Status::Completed;

                trigger OnAction()
                begin
                    Rec.MarkAsReportReady();
                    CurrPage.Update();
                end;
            }

            action(DispatchResults)
            {
                ApplicationArea = All;
                Caption = 'Dispatch Results';
                Image = SendTo;
                Promoted = true;
                PromotedCategory = Category4;
                ToolTip = 'Dispatch results to the doctor dashboard.';
                Enabled = Rec."Ready for Dispatch" and not Rec."Results Dispatched";

                trigger OnAction()
                begin
                    Rec.DispatchResults();
                    CurrPage.Update();
                    Message('Results dispatched for request %1.', Rec."Request No.");
                end;
            }

            action(ViewResults)
            {
                ApplicationArea = All;
                Caption = 'View Results';
                Image = ViewDetails;
                Promoted = true;
                PromotedCategory = Category4;
                ToolTip = 'View the results of the completed radiology request.';
                Enabled = Rec.Status = Rec.Status::"Report Ready";

                trigger OnAction()
                begin
                    // Rec.ViewResults();
                end;
            }
        }

        area(Reporting)
        {
            action(RadiologyRequestsReport)
            {
                ApplicationArea = All;
                Caption = 'Radiology Requests Report';
                Image = Report;
                Promoted = true;
                PromotedCategory = Report;
                ToolTip = 'View radiology requests report.';

                trigger OnAction()
                var
                    RadiologyRequest: Record "Radiology Request";
                begin
                    RadiologyRequest.Reset();
                    RadiologyRequest.SetRange("Request Date", Today);
                    // Report.Run(Report::"Radiology Requests Report", true, false, RadiologyRequest);
                end;
            }
        }

        area(Navigation)
        {
            action(PatientCard)
            {
                ApplicationArea = All;
                Caption = 'Patient Card';
                Image = Customer;
                Promoted = true;
                PromotedCategory = Category4;
                ToolTip = 'View the patient card for the selected request.';

                trigger OnAction()
                var
                    Patient: Record Patient;
                begin
                    if Patient.Get(Rec."Patient No.") then
                        Page.Run(Page::"Patient Card", Patient);
                end;
            }

            action(RadiologyPartial)
            {
                ApplicationArea = All;
                Caption = 'Radiology Partial Results';
                Image = Calendar;
                Promoted = true;
                PromotedCategory = Category5;
                // RunObject = page "Radiology Partial Results";
                ToolTip = 'View partial radiology results.';
            }
            action(RadiologyCollected)
            {
                ApplicationArea = All;
                Caption = 'Completed Procedures';
                Image = Worksheet;
                Promoted = true;
                PromotedCategory = Category5;
                // RunObject = page "Radiology Completed Procedures";
                ToolTip = 'View completed radiology procedures.';
            }
            action(RadiologyDispatched)
            {
                ApplicationArea = All;
                Caption = 'Dispatched Results';
                Image = Worksheet;
                Promoted = true;
                PromotedCategory = Category5;
                // RunObject = page "Radiology Dispatched Results";
                ToolTip = 'View dispatched radiology results.';
            }
        }
    }

    trigger OnAfterGetRecord()
    begin
        // SetStyleExpressions();
    end;

    trigger OnAfterGetCurrRecord()
    begin
        // SetStyleExpressions();
    end;

    local procedure SetStyleExpressions()
    begin
        case Rec.Status of
            Rec.Status::Pending:
                StatusStyleExpr := 'Standard';
            Rec.Status::Scheduled:
                StatusStyleExpr := 'Standard';
            Rec.Status::"In Progress":
                StatusStyleExpr := 'AttentionAccent';
            Rec.Status::Completed:
                StatusStyleExpr := 'Favorable';
            Rec.Status::"Report Ready":
                StatusStyleExpr := 'Strong';
            Rec.Status::Cancelled:
                StatusStyleExpr := 'Unfavorable';
        end;
    end;

    var
        StatusStyleExpr: Text;
}