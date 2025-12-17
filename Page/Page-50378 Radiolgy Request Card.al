page 50378 "Radiology Request Card"
{
    PageType = Card;
    ApplicationArea = All;
    UsageCategory = Documents;
    SourceTable = "Radiology Request";
    Caption = 'Radiology Request';
    DelayedInsert = true;
    PromotedActionCategories = 'New,Process,Report,Request,Radiology';

    layout
    {
        area(Content)
        {
            group(General)
            {
                Caption = 'General Information';
                field("Request No."; Rec."Request No.")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the unique identifier for this radiology request.';
                    ShowMandatory = true;
                }
                field("Visit No."; Rec."Visit No.")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the unique identifier for this radiology request.';
                    ShowMandatory = true;
                }
                field("Patient No."; Rec."Patient No.")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the patient number.';
                    ShowMandatory = true;

                    trigger OnValidate()
                    begin
                        CurrPage.Update(true);
                    end;
                }
                field("Patient Name"; Rec."Patient Name")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the name of the patient.';
                }
                field(Status; Rec.Status)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the current status of the radiology request.';
                    StyleExpr = StatusStyleExpr;
                    Editable = false;
                }
                field(Priority; Rec.Priority)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the priority level of this request.';
                }
            }

            group(PatientInformation)
            {
                Caption = 'Patient Information';
                field("Patient Location"; Rec."Patient Location")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the current location of the patient.';
                }
                field("Clinical Information"; Rec."Clinical Information")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies relevant clinical information for the procedure.';
                    MultiLine = true;
                }
            }

            group(ProcedureDetails)
            {
                Caption = 'Procedure Details';
                field("Procedure Code"; Rec."Procedure Code")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the radiology procedure code.';
                    ShowMandatory = true;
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
                field("Body Part"; Rec."Body Part")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the body part to be examined.';
                }
                field("Special Instructions"; Rec."Special Instructions")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies any special instructions for this procedure.';
                    MultiLine = true;
                }
            }

            group(Scheduling)
            {
                Caption = 'Scheduling';
                field("Request Date"; Rec."Request Date")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the date when the request was created.';
                }
                field("Requested By"; Rec."Requested By")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies who requested the procedure.';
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
                    ToolTip = 'Specifies the radiologist assigned to this procedure.';
                }
                field("Technician"; Rec."Technician")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the technician assigned to this procedure.';
                }
            }

            group(ProcedureExecution)
            {
                Caption = 'Procedure Execution';
                Visible = Rec.Status = Rec.Status::"In Progress";
                field("Contrast Used"; Rec."Contrast Used")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies if contrast was used in the procedure.';
                }
                field("Contrast Type"; Rec."Contrast Type")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the type of contrast used.';
                }
                field("Radiation Dose"; Rec."Radiation Dose")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the radiation dose used.';
                }
                field("Duration"; Rec."Duration")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the duration of the procedure.';
                }
            }

            group(Results)
            {
                Caption = 'Results';
                Visible = Rec.Status = Rec.Status::Completed;
                field("Completed Date"; Rec."Completed Date")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the date when the procedure was completed.';
                }
                field("Completed Time"; Rec."Completed Time")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the time when the procedure was completed.';
                }
                field("Findings"; Rec."Findings")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the findings from the procedure.';
                    MultiLine = true;
                }
                field("Impression"; Rec."Impression")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the impression from the procedure.';
                    MultiLine = true;
                }
                field("Results Description"; Rec."Results Description")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the results description.';
                    MultiLine = true;
                }
            }

            group(ReportVerification)
            {
                Caption = 'Report Verification';
                Visible = Rec.Status = Rec.Status::"Report Ready";
                field("Report Verified By"; Rec."Report Verified By")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies who verified the report.';
                }
                field("Report Verification Date"; Rec."Report Verification Date")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies when the report was verified.';
                }
                field("Ready for Dispatch"; Rec."Ready for Dispatch")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies if results are ready for dispatch.';
                    Editable = false;
                }
            }

            group(DispatchInformation)
            {
                Caption = 'Dispatch Information';
                Visible = Rec."Results Dispatched";
                field("Results Dispatched"; Rec."Results Dispatched")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies if results have been dispatched.';
                    Editable = false;
                }
                field("Dispatched Date"; Rec."Dispatched Date")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the date when results were dispatched.';
                    Editable = false;
                }
                field("Dispatched Time"; Rec."Dispatched Time")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the time when results were dispatched.';
                    Editable = false;
                }
                field("Dispatched By"; Rec."Dispatched By")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies who dispatched the results.';
                    Editable = false;
                }
            }
        }
    }

    actions
    {
        area(Processing)
        {
            group(Request)
            {
                Caption = 'Request';
                action(ProcessRequest)
                {
                    ApplicationArea = All;
                    Caption = 'Process Request';
                    Image = Process;
                    Promoted = true;
                    PromotedCategory = Process;
                    PromotedIsBig = true;
                    ToolTip = 'Process the radiology request.';
                    // Enabled = Rec.Status = Rec.Status::Pending;

                    trigger OnAction()
                    begin
                        Rec.ProcessRequest();
                        CurrPage.Update();
                        Message('Request %1 has been processed and scheduled.', Rec."Request No.");
                    end;
                }

                action(StartProcedure)
                {
                    ApplicationArea = All;
                    Caption = 'Start Procedure';
                    Image = Start;
                    Promoted = true;
                    PromotedCategory = Process;
                    PromotedIsBig = true;
                    ToolTip = 'Mark the radiology procedure as in progress.';
                    // Enabled = Rec.Status = Rec.Status::Scheduled;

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

                action(CompleteProcedure)
                {
                    ApplicationArea = All;
                    Caption = 'Complete Procedure';
                    Image = Completed;
                    Promoted = true;
                    PromotedCategory = Process;
                    PromotedIsBig = true;
                    ToolTip = 'Mark the radiology procedure as completed.';
                    // Enabled = Rec.Status = Rec.Status::"In Progress";

                    trigger OnAction()
                    begin
                        Rec.CompleteRequest();
                        CurrPage.Update();
                        Message('Procedure completed for request %1.', Rec."Request No.");
                    end;
                }

                action(MarkReportReady)
                {
                    ApplicationArea = All;
                    Caption = 'Mark Report Ready';
                    Image = Approved;
                    Promoted = true;
                    PromotedCategory = Process;
                    ToolTip = 'Mark the radiology report as ready for dispatch.';
                    // Enabled = Rec.Status = Rec.Status::Completed;

                    trigger OnAction()
                    begin
                        Rec.MarkAsReportReady();
                        CurrPage.Update();
                        Message('Report for request %1 marked as ready for dispatch.', Rec."Request No.");
                    end;
                }

                action(DispatchResults)
                {
                    ApplicationArea = All;
                    Caption = 'Dispatch Results';
                    Image = SendTo;
                    Promoted = true;
                    PromotedCategory = Process;
                    PromotedIsBig = true;
                    ToolTip = 'Dispatch results to the doctor dashboard.';
                    // Enabled = Rec."Ready for Dispatch" and not Rec."Results Dispatched";

                    trigger OnAction()
                    var
                        DispatchMgmt: Codeunit "Radiology Dispatch Mgmt";
                    begin
                        if DispatchMgmt.DispatchToDoctorDashboard(Rec."Request No.") then begin
                            CurrPage.Update();
                            Message('Results for request %1 dispatched to doctor dashboard.', Rec."Request No.");
                        end else begin
                            Error('Failed to dispatch results to doctor dashboard.');
                        end;
                    end;
                }
            }

            group(ResultsEntry)
            {
                Caption = 'Results Entry';
                action(EnterPreliminaryFindings)
                {
                    ApplicationArea = All;
                    Caption = 'Enter Preliminary Findings';
                    Image = Check;
                    Promoted = true;
                    PromotedCategory = Process;
                    ToolTip = 'Enter preliminary findings during the procedure.';
                    Enabled = Rec.Status = Rec.Status::"In Progress";

                    trigger OnAction()
                    var
                        FindingsText: Text[1000];
                    begin
                        // if InputDialog('Enter Preliminary Findings', 'Preliminary Findings:', FindingsText) then begin
                        //     Rec."Findings" := FindingsText;
                        //     Rec.Modify();
                        //     Message('Preliminary findings recorded for request %1.', Rec."Request No.");
                        // end;
                    end;
                }

                action(EnterFinalResults)
                {
                    ApplicationArea = All;
                    Caption = 'Enter Final Results';
                    Image = CheckList;
                    Promoted = true;
                    PromotedCategory = Process;
                    ToolTip = 'Enter final results and findings for the procedure.';
                    Enabled = Rec.Status = Rec.Status::Completed;

                    trigger OnAction()
                    var
                        FindingsText: Text[1000];
                        ImpressionText: Text[1000];
                        ResultsText: Text[1000];
                    begin
                        // if InputDialog('Enter Final Findings', 'Findings:', FindingsText) then begin
                        //     if InputDialog('Enter Impression', 'Impression:', ImpressionText) then begin
                        //         if InputDialog('Enter Results Description', 'Results Description:', ResultsText) then begin
                        //             Rec."Findings" := FindingsText;
                        //             Rec."Impression" := ImpressionText;
                        //             Rec."Results Description" := ResultsText;
                        //             Rec."Report Verified By" := UserId();
                        //             Rec."Report Verification Date" := Today();
                        //             Rec.Modify();
                        //             Message('Final results recorded for request %1.', Rec."Request No.");
                        //         end;
                    end;
                    //     // end;
                    // end;
                }
            }

            group(Printing)
            {
                Caption = 'Printing';
                action(PrintRequisition)
                {
                    ApplicationArea = All;
                    Caption = 'Print Requisition';
                    Image = Print;
                    Promoted = true;
                    PromotedCategory = Report;
                    ToolTip = 'Print radiology requisition form.';

                    trigger OnAction()
                    begin
                        Message('Printing requisition for request %1...', Rec."Request No.");
                        // Report.Run(Report::"Radiology Requisition", true, false, Rec);
                    end;
                }

                action(PrintReport)
                {
                    ApplicationArea = All;
                    Caption = 'Print Report';
                    Image = Print;
                    Promoted = true;
                    PromotedCategory = Report;
                    ToolTip = 'Print the radiology report.';
                    Enabled = Rec.Status = Rec.Status::"Report Ready";

                    trigger OnAction()
                    begin
                        Message('Printing radiology report for request %1...', Rec."Request No.");
                        // Report.Run(Report::"Radiology Report", true, false, Rec);
                    end;
                }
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
                ToolTip = 'View the patient card.';

                trigger OnAction()
                var
                    Patient: Record Patient;
                begin
                    if Patient.Get(Rec."Patient No.") then
                        Page.Run(Page::"Patient Card", Patient);
                end;
            }

            action(ViewAllRequests)
            {
                ApplicationArea = All;
                Caption = 'View All Requests';
                Image = List;
                Promoted = true;
                PromotedCategory = Category4;
                ToolTip = 'View all radiology requests.';
                RunObject = Page "Radiology Requests";
            }


            // RADIOLOGY ACTION AREA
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
        SetStyleExpressions();
    end;

    trigger OnAfterGetCurrRecord()
    begin
        SetStyleExpressions();
    end;

    trigger OnNewRecord(BelowxRec: Boolean)
    begin
        Rec.Init();
        Rec."Request Date" := Today();
        Rec.Status := Rec.Status::Pending;
        Rec."Requested By" := UserId();
    end;

    // trigger OnInsertRecord(BelowxRec: Boolean): Boolean
    // begin
    //     if Rec."Request No." = '' then begin
    //         // Auto-generate request number if not provided
    //         Rec."Request No." := GetNextRequestNo();
    //     end;
    // end;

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

    // local procedure GetNextRequestNo(): Code[20]
    // var
    //     Noseries: Codeunit "No. Series";
    //     RadiologySetup: Record "Radiology Setup";
    // begin
    //     if RadiologySetup.Get() then
    //         exit(Noseries.GetNextNo(RadiologySetup."Request Nos.", Today(), true));

    //     exit('RAD' + Format(Today(), 0, '<Year4><Month,2><Day,2>') + '-001');
    // end;

    var
        StatusStyleExpr: Text;
}