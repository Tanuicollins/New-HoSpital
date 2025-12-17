page 50256 "Lab Test Request Card"
{
    PageType = Card;
    ApplicationArea = All;
    UsageCategory = Documents;
    SourceTable = "Lab Test Request";
    Caption = 'Lab Test Request';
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
                    ToolTip = 'Specifies the unique identifier for the lab test request.';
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
                    Editable = false;
                }
                field("Visit No."; Rec."Visit No.")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the visit number associated with this request.';
                }
                group(PatientDetails)
                {
                    Caption = 'Patient Details';
                    field("Patient Age"; Rec."Patient Age")
                    {
                        ApplicationArea = All;
                        ToolTip = 'Specifies the age of the patient.';
                        Editable = false;
                    }
                    field("Patient Gender"; Rec."Patient Gender")
                    {
                        ApplicationArea = All;
                        ToolTip = 'Specifies the gender of the patient.';
                        Editable = false;
                    }
                    field("Patient Type"; Rec."Patient Type")
                    {
                        ApplicationArea = All;
                        ToolTip = 'Specifies the type of patient.';
                        Editable = false;
                    }

                }
            }

            group(TestInformation)
            {
                Caption = 'Test Information';

                field("Test Code"; Rec."Test Code")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the code for the laboratory test.';
                    ShowMandatory = true;


                }
                field("Test Description"; Rec."Test Description")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the description of the laboratory test.';
                    Editable = false;
                }
                field("Test Category"; Rec."Test Category")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the category of the test.';
                }
                field("Collection Status"; Rec."Collection Status")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies if sample is ready to be dispatched to lab.';
                }
                // field(Priority; Rec.Priority)
                // {
                //     ApplicationArea = All;
                //     ToolTip = 'Specifies the priority of the test request.';
                // }
                field("Clinical Information"; Rec."Clinical Information")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies relevant clinical information for the test.';
                    MultiLine = true;
                }
            }

            group(CollectionDetails)
            {
                Caption = 'Collection Details';

                field("Collection Date"; Rec."Collection Date")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the date when the specimen was collected.';
                }
                field("Collection Time"; Rec."Collection Time")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the time when the specimen was collected.';
                }

                field("Specimen Type"; Rec."Specimen Type")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the type of specimen.';
                }
                field("Container Type"; Rec."Container Type")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the type of container used.';
                }
                field("Collection Location"; Rec."Collection Location")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies where the specimen was collected.';
                }
                field("Collected By"; Rec."Collected By")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies who collected the specimen.';
                }
            }

            group(LabProcessing)
            {
                Caption = 'Laboratory Processing';
                // Visible = Rec.Status > Rec.Status::Requested;

                field("Received Date"; Rec."Received Date")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the date when the specimen was received in the lab.';
                    Editable = false;
                }
                field("Received Time"; Rec."Received Time")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the time when the specimen was received in the lab.';
                    Editable = false;
                }
                field("Received By"; Rec."Received By")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies who received the specimen in the lab.';
                    Editable = false;
                }
                field("Started Date"; Rec."Started Date")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the date when the test was started.';
                    Editable = false;
                }
                field("Started Time"; Rec."Started Time")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the time when the test was started.';
                    Editable = false;
                }
                field("Started By"; Rec."Started By")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies who started the test.';
                    Editable = false;
                }
            }

            group(Completion)
            {
                Caption = 'Completion';
                // Visible = Rec.Status >= Rec.Status::"Results Entered";

                field("Completed Date"; Rec."Completed Date")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the date when the test was completed.';
                    Editable = false;
                }
                field("Completed Time"; Rec."Completed Time")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the time when the test was completed.';
                    Editable = false;
                }
                field("Completed By"; Rec."Completed By")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies who completed the test.';
                    Editable = false;
                }
                field("Verified By"; Rec."Verified By")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies who verified the test results.';
                }
                field("Verification Date"; Rec."Verification Date")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the date when results were verified.';
                }
            }

            group(Financial)
            {
                Caption = 'Financial Information';

                field("Standard Cost"; Rec."Standard Cost")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the standard cost of the test.';
                    Editable = false;
                }
                field("Insurance Covered"; Rec."Insurance Covered")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies if the test is covered by insurance.';
                }
                field("Authorization No."; Rec."Authorization No.")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the insurance authorization number.';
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
            action("Mark Full Sample Collected")
            {
                ApplicationArea = All;
                Caption = 'Mark Full Sample Collected';
                Image = Complete;
                Promoted = true;
                PromotedCategory = Process;
                PromotedIsBig = true;
                ToolTip = 'Mark that full sample has been collected.';
                

                trigger OnAction()
                begin
                    if Confirm('Mark request %1 as full sample collected?', true, Rec."Request No.") then begin
                        Rec."Collection Status" := Rec."Collection Status"::"Sample Collected";
                        Rec."Collection Date" := Today();
                        Rec."Collection Time" := Time();
                        Rec.Modify(true);
                        Message('Request %1 marked as full sample collected.', Rec."Request No.");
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

                trigger OnAction()
                begin
                    if Confirm('Mark sample for request %1 as ready for dispatch?', true, Rec."Request No.") then begin
                        // Rec."Ready for Dispatch" := true;
                        Rec."Collection Status" := Rec."Collection Status"::Dispatched;
                        Rec."Collection Date" := Today();
                        Rec."Collection Time" := Time();
                        Rec."Dispatched By" := UserId;
                        Rec.Modify(true);
                        Message('Sample for request %1 marked as ready for dispatch.', Rec."Request No.");
                    end;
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
                    LabTestRequest: Record "Lab Test Request";
                    DispatchMgmt: Codeunit "Lab Results Dispatch Mgmt";
                    isDispatched: Boolean;
                begin
                    // Use the current record instead of creating a new one
                    if Rec."Collection Status" <> Rec."Collection Status"::Dispatched then
                        Error('Results for request %1 are not completed. Cannot dispatch.', Rec."Request No.");

                    // Dispatch to doctor dashboard
                    if DispatchMgmt.DispatchToDoctorDashboard(Rec."Request No.") then begin
                        Message('Results for request %1 have been successfully dispatched to the doctor dashboard.', Rec."Request No.");
                        isDispatched := DispatchMgmt.DispatchToDoctorDashboard(Rec."Request No.");
                        if isDispatched then begin
                            Rec.Modify(true);

                        end;
                        // Update dispatch status - use the current record
                        Rec."Dispatched Date" := Today;
                        Rec."Dispatched Time" := Time;
                        // Use true to run the OnModify trigger
                    end else begin
                        Error('Failed to dispatch results to doctor dashboard.');
                    end;
                end;
            }
            action("Receive Specimen")
            {
                ApplicationArea = All;
                Caption = 'Receive Specimen';
                Image = Receive;
                Promoted = true;
                PromotedCategory = Process;
                ToolTip = 'Mark the specimen as received in the laboratory.';

            }

            action("Start Test")
            {
                ApplicationArea = All;
                Caption = 'Start Test';
                Image = Start;
                Promoted = true;
                PromotedCategory = Process;
                ToolTip = 'Mark the test as in progress.';

            }

            action("Enter Results")
            {
                ApplicationArea = All;
                Caption = 'Enter Results';
                Image = Check;
                Promoted = true;
                PromotedCategory = Process;
                ToolTip = 'Enter test results for the laboratory test.';

            }

            action("Complete Test")
            {
                ApplicationArea = All;
                Caption = 'Complete Test';
                Image = Complete;
                Promoted = true;
                PromotedCategory = Process;
                ToolTip = 'Mark the test as completed.';

            }

            action("Print Requisition")
            {
                ApplicationArea = All;
                Caption = 'Print Requisition';
                Image = Print;
                Promoted = true;
                PromotedCategory = Report;
                ToolTip = 'Print the laboratory test requisition form.';


            }

            action("View Results")
            {
                ApplicationArea = All;
                Caption = 'View Results';
                Image = View;
                Promoted = true;
                PromotedCategory = Process;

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
                PromotedCategory = Process;
                ToolTip = 'Open the patient medical record.';

                // trigger OnAction()
                // var
                //     Patient: Record Patient;
                // begin
                //     if Patient.Get(Rec."Patient No.") then
                //         Page.Run(Page::"Patient Card", Patient)
                //     else
                //         Error('Patient record not found.');
                // end;
            }

            action("Test Catalog")
            {
                ApplicationArea = All;
                Caption = 'Test Catalog';
                Image = Item;
                Promoted = true;
                PromotedCategory = Process;
                ToolTip = 'View laboratory test catalog.';
                // RunObject = page "Lab Test Catalog";
            }
        }
    }

    trigger OnAfterGetRecord()
    begin
        UpdatePatientDetails();
    end;

    trigger OnAfterGetCurrRecord()
    begin
        UpdatePatientDetails();
    end;

    trigger OnNewRecord(BelowxRec: Boolean)
    begin
        Rec."Request Date" := Today();
        Rec."Request Time" := Time();
        Rec."Requested By" := UserId;
        // Rec.Status := Rec.Status::Requested;
    end;

    local procedure UpdatePatientDetails()
    var
        Patient: Record Patient;
    begin

    end;

    local procedure CalculateAge(BirthDate: Date): Integer
    begin
        if BirthDate = 0D then
            exit(0);

        exit((Today() - BirthDate) div 365);
    end;
}