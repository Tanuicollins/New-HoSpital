page 50399 "Phlebotomy Request Card"
{
    PageType = Card;
    ApplicationArea = All;
    UsageCategory = Documents;
    SourceTable = "Phlebotomy Request";
    Caption = 'Phlebotomy Request';
    DelayedInsert = true;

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
                    ToolTip = 'Specifies the unique identifier for this phlebotomy request.';
                    ShowMandatory = true;
                }
                field("Lab No."; Rec."Lab No.")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the laboratory number for tracking.';
                }
                field(Status; Rec."Collection Status")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the current status of the phlebotomy request.';
                    StyleExpr = StatusStyle;
                    Editable = false;
                }
            }

            group(PatientInformation)
            {
                Caption = 'Patient Information';
                field("Patient No."; Rec."Patient No.")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the patient identifier.';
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
                field("Patient Type"; Rec."Patient Type")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the type of patient (Inpatient/Outpatient/Emergency).';
                }
                field(Age; Rec.Age)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the age of the patient.';
                }
                field(Gender; Rec.Gender)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the gender of the patient.';
                }
                field("Date of Birth"; Rec."Date of Birth")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the patient''s date of birth.';
                }
                field("Patient Location"; Rec."Patient Location")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the current location of the patient (Ward/Room/Bed).';
                }
            }

            group(OrderInformation)
            {
                Caption = 'Order Information';
                field("Order Date"; Rec."Order Date")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the date when the phlebotomy was ordered.';
                }
                field("Order Time"; Rec."Order Time")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the time when the phlebotomy was ordered.';
                }
                field("Order From"; Rec."Order From")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the department or ward where the order originated.';
                }
                field("Requested By"; Rec."Requested By")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the healthcare professional who requested the phlebotomy.';
                }
                field("Priority"; Rec."Priority")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the priority level of this request (Routine/STAT/Urgent).';
                }
            }

            group(CollectionDetails)
            {
                Caption = 'Collection Details';
                field("Collection Location"; Rec."Collection Location")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies where the blood collection should take place.';
                }
                field("Scheduled Date"; Rec."Scheduled Date")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the scheduled date for blood collection.';
                }
                field("Scheduled Time"; Rec."Scheduled Time")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the scheduled time for blood collection.';
                }
                field("Assigned Phlebotomist"; Rec."Assigned Phlebotomist")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the phlebotomist assigned to this request.';
                }
                field("Fasting Required"; Rec."Fasting Required")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies if the patient needs to be fasting for this collection.';
                }
                field("Special Instructions"; Rec."Special Instructions")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies any special instructions for this collection.';
                    MultiLine = true;
                }
            }

            group(TestInformation)
            {
                Caption = 'Test Information';
                field("Tests Requested"; Rec."Tests Requested")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the list of tests requiring blood collection.';
                    MultiLine = true;
                }
                field("Tube Types"; Rec."Tube Types")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the types of blood collection tubes required.';
                }
                field("Volume Required"; Rec."Volume Required")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the total blood volume required for all tests.';
                }
                field("Number of Tubes"; Rec."Number of Tubes")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the total number of tubes required.';
                }
            }

            group(SampleStatus)
            {
                Caption = 'Sample Status';
                field("Ready for Dispatch"; Rec."Ready for Dispatch")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies if the sample is ready for dispatch to laboratory.';
                    Editable = false;
                }
                field("Results Dispatched"; Rec."Results Dispatched")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies if results have been dispatched to doctor dashboard.';
                    Editable = false;
                }
                field("Sample Quality"; Rec."Sample Quality")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the quality assessment of the collected sample.';
                }
                field("Sample Condition"; Rec."Sample Condition")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies additional notes about sample condition.';
                }
            }

            group(CollectionResults)
            {
                Caption = 'Collection Results';
                Visible = Rec.Status = Rec.Status::Collected;
                field("Collection Date"; Rec."Collection Date")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the actual date when blood was collected.';
                }
                field("Collection Time"; Rec."Collection Time")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the actual time when blood was collected.';
                }
                field("Collected By"; Rec."Collected By")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies who collected the blood specimen.';
                }
                field("Collection Start Time"; Rec."Collection Start Time")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies when the collection procedure was started.';
                }
                field("Collection End Time"; Rec."Collection End Time")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies when the collection procedure was completed.';
                }
            }

            group(DispatchInformation)
            {
                Caption = 'Dispatch Information';
                Visible = Rec."Results Dispatched";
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

            group(FailureInformation)
            {
                Caption = 'Failure Information';
                Visible = Rec.Status = Rec.Status::Failed;
                field("Failure Reason"; Rec."Failure Reason")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the reason why the collection failed.';
                    MultiLine = true;
                }
                field("Attempts Count"; Rec."Attempts Count")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the number of collection attempts made.';
                }
                field("Next Attempt Date"; Rec."Next Attempt Date")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies when to attempt collection again.';
                }
            }
        }

        area(FactBoxes)
        {
        }
    }

    actions
    {
        area(Processing)
        {
            group(Request)
            {
                Caption = 'Request';
                action("Assign Phlebotomist")
                {
                    ApplicationArea = All;
                    Caption = 'Assign Phlebotomist';
                    Image = User;
                    Promoted = true;
                    PromotedCategory = Process;
                    PromotedIsBig = true;
                    ToolTip = 'Assign a phlebotomist to this collection request.';
                    // Enabled = Rec.Status = Rec.Status::"Pending";

                    trigger OnAction()
                    var
                        Phlebotomist: Code[50];
                    begin
                        // if InputDialog('Assign Phlebotomist', 'Enter Phlebotomist ID:', Phlebotomist) then begin
                        //     Rec.Validate("Assigned Phlebotomist", CopyStr(Phlebotomist, 1, 50));
                        //     Rec.Validate(Status, Rec.Status::Scheduled);
                        //     CurrPage.Update(true);
                        //     Message('Phlebotomist %1 assigned to request %2.', Phlebotomist, Rec."Request No.");
                        // end;
                    end;
                }

                action("Start Collection")
                {
                    ApplicationArea = All;
                    Caption = 'Start Collection';
                    Image = Start;
                    Promoted = true;
                    PromotedCategory = Process;
                    PromotedIsBig = true;
                    ToolTip = 'Mark the phlebotomy request as in progress.';
                    // Enabled = Rec.Status = Rec.Status::Scheduled;

                    trigger OnAction()
                    begin
                        if Confirm('Start collection for request %1?', true, Rec."Request No.") then begin
                            Rec."Collection Status" := Rec."Collection Status"::Partial;
                            Rec.Validate("Collection Start Time", Time());
                            CurrPage.Update(true);
                            Message('Collection started for request %1.', Rec."Request No.");
                        end;
                    end;
                }

                action("Mark Full Sample Collected")
                {
                    ApplicationArea = All;
                    Caption = 'Mark Full Sample Collected';
                    Image = Complete;
                    Promoted = true;
                    PromotedCategory = Process;
                    PromotedIsBig = true;
                    ToolTip = 'Mark that full sample has been collected successfully.';
                    // Enabled = Rec.Status = Rec.Status::"In Progress";

                    trigger OnAction()
                    begin
                        if Confirm('Mark request %1 as full sample collected?', true, Rec."Request No.") then begin
                            Rec."Collection Status" := Rec."Collection Status"::"Fully Collected";
                            Rec.Validate("Collection Date", Today());
                            Rec.Validate("Collection Time", Time());
                            Rec.Validate("Collection End Time", Time());
                            Rec.Validate("Collected By", Rec."Assigned Phlebotomist");
                            Rec.Validate("Sample Quality", Rec."Sample Quality"::Good);
                            CurrPage.Update(true);
                            Message('Full sample collected for request %1.', Rec."Request No.");
                        end;
                    end;
                }

                action("Mark Ready for Dispatch")
                {
                    ApplicationArea = All;
                    Caption = 'Mark Ready for Dispatch';
                    Image = Ship;
                    Promoted = true;
                    PromotedCategory = Process;
                    PromotedIsBig = true;
                    ToolTip = 'Mark sample as ready for dispatch to laboratory.';
                    // Enabled = Rec.Status = Rec.Status::Collected;

                    trigger OnAction()
                    begin
                        if Confirm('Mark sample for request %1 as ready for dispatch?', true, Rec."Request No.") then begin
                            Rec.Validate("Ready for Dispatch", true);
                            Rec."Collection Status" := Rec."Collection Status"::Dispatched;
                            Rec.Validate("Sample Condition", 'Sample properly collected and labeled');
                            CurrPage.Update(true);
                            Message('Sample for request %1 marked as ready for dispatch.', Rec."Request No.");
                        end;
                    end;
                }

                action("Dispatch to Laboratory")
                {
                    ApplicationArea = All;
                    Caption = 'Dispatch to Laboratory';
                    Image = SendTo;
                    Promoted = true;
                    PromotedCategory = Process;
                    PromotedIsBig = true;
                    ToolTip = 'Dispatch the collected sample to the laboratory for testing.';
                    // Enabled = Rec."Ready for Dispatch" and not Rec."Results Dispatched";

                    trigger OnAction()
                    var
                        DispatchMgmt: Codeunit "Phlebotomy Dispatch Mgmt";
                    begin
                        if Confirm('Dispatch sample for request %1 to laboratory?', true, Rec."Request No.") then begin
                            if DispatchMgmt.DispatchToLaboratory(Rec."Request No.") then begin
                                Message('Sample for request %1 dispatched to laboratory.', Rec."Request No.");
                                CurrPage.Update(true);
                            end else begin
                                Error('Failed to dispatch sample to laboratory.');
                            end;
                        end;
                    end;
                }

                action("Mark Failed")
                {
                    ApplicationArea = All;
                    Caption = 'Mark as Failed';
                    Image = Cancel;
                    Promoted = true;
                    PromotedCategory = Process;
                    ToolTip = 'Mark the phlebotomy attempt as failed.';
                    // Enabled = Rec.Status in [Rec.Status::"In Progress", Rec.Status::Scheduled];

                    trigger OnAction()
                    begin
                        if Confirm('Mark phlebotomy request %1 as failed?', true, Rec."Request No.") then begin
                            Rec.Validate(Status, Rec.Status::Failed);
                            if Rec."Failure Reason" = '' then
                                Rec.Validate("Failure Reason", 'Unable to collect specimen');
                            Rec.Validate("Attempts Count", Rec."Attempts Count" + 1);
                            CurrPage.Update(true);
                            Message('Request %1 marked as failed.', Rec."Request No.");
                        end;
                    end;
                }
            }

            group(DoctorDispatch)
            {
                Caption = 'Doctor Dispatch';
                action("Dispatch Results to Doctor")
                {
                    ApplicationArea = All;
                    Caption = 'Dispatch Results to Doctor';
                    Image = SendTo;
                    Promoted = true;
                    PromotedCategory = Process;
                    PromotedIsBig = true;
                    ToolTip = 'Dispatch the test results to the doctor dashboard.';
                    // Enabled = Rec."Ready for Dispatch" and not Rec."Results Dispatched";

                    trigger OnAction()
                    var
                        DispatchMgmt: Codeunit "Phlebotomy Dispatch Mgmt";
                    begin
                        // Check if sample is ready for dispatch
                        if not Rec."Ready for Dispatch" then begin
                            Error('Sample for request %1 is not ready for dispatch. Please mark it as ready first.', Rec."Request No.");
                        end;

                        // Dispatch to doctor dashboard
                        if DispatchMgmt.DispatchToDoctorDashboard(Rec."Request No.") then begin
                            Message('Results for request %1 have been successfully dispatched to the doctor dashboard.', Rec."Request No.");

                            // Update dispatch status
                            Rec.Validate("Results Dispatched", true);
                            Rec.Validate("Dispatched Date", Today);
                            Rec.Validate("Dispatched Time", Time);
                            Rec.Validate("Dispatched By", UserId);
                            CurrPage.Update(true);
                        end else begin
                            Error('Failed to dispatch results to doctor dashboard.');
                        end;
                    end;
                }

                action("Bulk Dispatch to Doctors")
                {
                    ApplicationArea = All;
                    Caption = 'Bulk Dispatch to Doctors';
                    Image = SendToMultiple;
                    Promoted = true;
                    PromotedCategory = Process;
                    ToolTip = 'Dispatch multiple completed results to doctor dashboard.';

                    trigger OnAction()
                    var
                        PhlebotomyRequest: Record "Phlebotomy Request";
                        DispatchMgmt: Codeunit "Phlebotomy Dispatch Mgmt";
                    begin
                        PhlebotomyRequest.SetRange("Ready for Dispatch", true);
                        PhlebotomyRequest.SetRange("Results Dispatched", false);
                        PhlebotomyRequest.SetRange(Status, PhlebotomyRequest.Status::Collected);

                        if PhlebotomyRequest.FindSet() then begin
                            if Confirm('Dispatch %1 completed samples to doctor dashboard?', true, PhlebotomyRequest.Count) then begin
                                if DispatchMgmt.BulkDispatchToDoctors(PhlebotomyRequest) then begin
                                    Message('%1 samples dispatched to doctor dashboard.', PhlebotomyRequest.Count);
                                    CurrPage.Update(true);
                                end;
                            end;
                        end else begin
                            Message('No samples ready for dispatch.');
                        end;
                    end;
                }
            }

            group(SampleQuality)
            {
                Caption = 'Sample Quality';
                // action("Assess Sample Quality")
                // {
                //     ApplicationArea = All;
                //     Caption = 'Assess Sample Quality';
                //     Image = Check;
                //     Promoted = true;
                //     PromotedCategory = Process;
                //     ToolTip = 'Assess the quality of the collected sample.';
                //     Enabled = Rec.Status = Rec.Status::Collected;

                //     trigger OnAction()
                //     var
                //         QualityOption: Option " ",Good,Fair,Poor,Rejected;
                //         ConditionText: Text[100];
                //     begin
                //         QualityOption := Rec."Sample Quality";
                //         ConditionText := Rec."Sample Condition";

                //         if InputDialog('Sample Quality Assessment',
                //              'Select sample quality:', Format(QualityOption)) then begin
                //             if InputDialog('Sample Condition',
                //                  'Enter sample condition notes:', ConditionText) then begin
                //                 Rec.Validate("Sample Quality", QualityOption);
                //                 Rec.Validate("Sample Condition", CopyStr(ConditionText, 1, 100));

                //                 if QualityOption = QualityOption::Rejected then begin
                //                     Rec.Validate(Status, Rec.Status::Failed);
                //                     Rec.Validate("Failure Reason", 'Sample quality rejected: ' + ConditionText);
                //                 end;

                //                 CurrPage.Update(true);
                //                 Message('Sample quality assessed for request %1.', Rec."Request No.");
                //             end;
                //         end;
                //     end;
                // }

                action("Mark Sample as Hemolyzed")
                {
                    ApplicationArea = All;
                    Caption = 'Mark Sample as Hemolyzed';
                    Image = Warning;
                    Promoted = true;
                    PromotedCategory = Process;
                    ToolTip = 'Mark the sample as hemolyzed (unsuitable for testing).';
                    // Enabled = Rec.Status = Rec.Status::Collected;

                    trigger OnAction()
                    begin
                        if Confirm('Mark sample for request %1 as hemolyzed?', true, Rec."Request No.") then begin
                            Rec.Validate("Sample Quality", Rec."Sample Quality"::Rejected);
                            Rec.Validate("Sample Condition", 'Sample hemolyzed - unsuitable for testing');
                            Rec.Validate(Status, Rec.Status::Failed);
                            Rec.Validate("Failure Reason", 'Sample hemolyzed during collection');
                            CurrPage.Update(true);
                            Message('Sample marked as hemolyzed for request %1.', Rec."Request No.");
                        end;
                    end;
                }

                action("Mark Sample as Clotted")
                {
                    ApplicationArea = All;
                    Caption = 'Mark Sample as Clotted';
                    Image = Warning;
                    Promoted = true;
                    PromotedCategory = Process;
                    ToolTip = 'Mark the sample as clotted (unsuitable for testing).';
                    // Enabled = Rec.Status = Rec.Status::Collected;

                    trigger OnAction()
                    begin
                        if Confirm('Mark sample for request %1 as clotted?', true, Rec."Request No.") then begin
                            Rec.Validate("Sample Quality", Rec."Sample Quality"::Rejected);
                            Rec.Validate("Sample Condition", 'Sample clotted - unsuitable for testing');
                            Rec.Validate(Status, Rec.Status::Failed);
                            Rec.Validate("Failure Reason", 'Sample clotted before processing');
                            CurrPage.Update(true);
                            Message('Sample marked as clotted for request %1.', Rec."Request No.");
                        end;
                    end;
                }
            }

            group(Printing)
            {
                Caption = 'Printing';
                action("Print Collection Label")
                {
                    ApplicationArea = All;
                    Caption = 'Print Collection Label';
                    Image = Print;
                    Promoted = true;
                    PromotedCategory = Report;
                    ToolTip = 'Print specimen collection labels.';

                    trigger OnAction()
                    var
                        PhlebotomyRequest: Record "Phlebotomy Request";
                    begin
                        PhlebotomyRequest := Rec;
                        // Report.Run(Report::"Phlebotomy Collection Label", true, false, PhlebotomyRequest);
                    end;
                }

                action("Print Requisition")
                {
                    ApplicationArea = All;
                    Caption = 'Print Requisition';
                    Image = Print;
                    Promoted = true;
                    PromotedCategory = Report;
                    ToolTip = 'Print phlebotomy requisition form.';

                    trigger OnAction()
                    var
                        PhlebotomyRequest: Record "Phlebotomy Request";
                    begin
                        PhlebotomyRequest := Rec;
                        // Report.Run(Report::"Phlebotomy Requisition", true, false, PhlebotomyRequest);
                    end;
                }

                action("Print Patient Instructions")
                {
                    ApplicationArea = All;
                    Caption = 'Print Patient Instructions';
                    Image = Print;
                    Promoted = true;
                    PromotedCategory = Report;
                    ToolTip = 'Print patient preparation instructions.';

                    trigger OnAction()
                    var
                        PhlebotomyRequest: Record "Phlebotomy Request";
                    begin
                        PhlebotomyRequest := Rec;
                        // Report.Run(Report::"Phlebotomy Patient Instructions", true, false, PhlebotomyRequest);
                    end;
                }
            }

            group(Reschedule)
            {
                Caption = 'Reschedule';
                // action("Reschedule Collection")
                // {
                //     ApplicationArea = All;
                //     Caption = 'Reschedule Collection';
                //     Image = Calendar;
                //     Promoted = true;
                //     PromotedCategory = Process;
                //     ToolTip = 'Reschedule this phlebotomy request.';
                //     Enabled = Rec.Status in [Rec.Status::Failed, Rec.Status::Scheduled];

                //     trigger OnAction()
                //     var
                //         NewDate: Date;
                //         NewTime: Time;
                //     begin
                //         NewDate := Rec."Scheduled Date";
                //         NewTime := Rec."Scheduled Time";

                //         if Confirm('Reschedule collection for request %1?', true, Rec."Request No.") then begin
                //             if InputDialog('Reschedule Collection', 'Enter new collection date:', Format(NewDate)) then begin
                //                 if InputDialog('Reschedule Collection', 'Enter new collection time:', Format(NewTime)) then begin
                //                     Rec.Validate("Scheduled Date", NewDate);
                //                     Rec.Validate("Scheduled Time", NewTime);
                //                     Rec.Validate(Status, Rec.Status::Scheduled);
                //                     CurrPage.Update(true);
                //                     Message('Request %1 rescheduled to %2 %3.', Rec."Request No.", Format(NewDate), Format(NewTime));
                //                 end;
                //             end;
                //         end;
                //     end;
                // }
            }
        }

        area(Navigation)
        {
            action("Patient Chart")
            {
                ApplicationArea = All;
                Caption = 'Patient Chart';
                Image = Customer;
                Promoted = true;
                PromotedCategory = Category4;
                ToolTip = 'Open patient medical record.';

                trigger OnAction()
                var
                    Patient: Record Patient;
                begin
                    if Patient.Get(Rec."Patient No.") then
                        Page.Run(Page::"Patient Card", Patient)
                    else
                        Error('Patient record not found.');
                end;
            }

            action("Test Catalog")
            {
                ApplicationArea = All;
                Caption = 'Test Catalog';
                Image = Test;
                Promoted = true;
                PromotedCategory = Category4;
                ToolTip = 'View laboratory test catalog.';

                // trigger OnAction()
                // var
                //     LabTestCatalog: Page "Lab Test Catalog";
                // begin
                //     LabTestCatalog.Run();
                // end;
            }

            action("Collection History")
            {
                ApplicationArea = All;
                Caption = 'Collection History';
                Image = History;
                Promoted = true;
                PromotedCategory = Category4;
                ToolTip = 'View patient''s previous phlebotomy collections.';

                trigger OnAction()
                var
                    PhlebotomyRequest: Record "Phlebotomy Request";
                begin
                    PhlebotomyRequest.SetRange("Patient No.", Rec."Patient No.");
                    PhlebotomyRequest.SetFilter("Request No.", '<>%1', Rec."Request No.");
                    Page.Run(Page::"Phlebotomy Request List", PhlebotomyRequest);
                end;
            }

            action("View Dispatch Log")
            {
                ApplicationArea = All;
                Caption = 'View Dispatch Log';
                Image = Log;
                Promoted = true;
                PromotedCategory = Category4;
                ToolTip = 'View dispatch history for this request.';

                // trigger OnAction()
                // var
                //     DispatchLog: Record "Phlebotomy Dispatch Log";
                // begin
                //     DispatchLog.SetRange("Request No.", Rec."Request No.");
                //     Page.Run(Page::"Phlebotomy Dispatch Log", DispatchLog);
                // end;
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

    // trigger OnNewRecord(BelowxRec: Boolean)
    // begin
    //     Rec.Init();
    //     Rec."Order Date" := Today();
    //     Rec."Order Time" := Time();
    //     Rec.Status := Rec.Status::"Pending";
    // end;

    // trigger OnInsertRecord(BelowxRec: Boolean): Boolean
    // begin
    //     if Rec."Request No." = '' then
    //         Rec."Request No." := GetNextRequestNo();
    // end;

    // trigger OnQueryClosePage(CloseAction: Action): Boolean
    // begin
    //     if Rec.Status = Rec.Status::"Pending" then
    //         if not Confirm('Request %1 is still pending. Are you sure you want to close?', false, Rec."Request No.") then
    //             exit(false);
    // end;

    local procedure SetStyleExpressions()
    begin
        case Rec.Status of
            Rec.Status::Collected:
                StatusStyle := 'Favorable';
            Rec.Status::Failed:
                StatusStyle := 'Unfavorable';
            Rec.Status::"In Progress":
                StatusStyle := 'AttentionAccent';
            Rec.Status::Scheduled:
                StatusStyle := 'Standard';
            Rec.Status::"Pending":
                if Rec."Order Date" < Today() then
                    StatusStyle := 'Attention'
                else
                    StatusStyle := 'Standard';
            else
                StatusStyle := 'Standard';
        end;
    end;

    // local procedure GetNextRequestNo(): Code[20]
    // var
    //     NoSeriesManagement: Codeunit NoSeriesManagement;
    //     PhlebotomySetup: Record "Phlebotomy Setup";
    // begin
    //     if PhlebotomySetup.Get() then
    //         exit(NoSeriesManagement.GetNextNo(PhlebotomySetup."Request Nos.", Today(), true));

    //     exit('REQ' + Format(Today(), 0, '<Year4><Month,2><Day,2>') + '-001');
    // end;

    var
        StatusStyle: Text;
}