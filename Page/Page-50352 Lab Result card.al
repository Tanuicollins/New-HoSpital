page 50352 "Lab Result Card"
{
    PageType = Card;
    ApplicationArea = All;
    UsageCategory = Administration;
    SourceTable = "Lab Result";
    Caption = 'Lab Result Details';
    DelayedInsert = true;

    layout
    {
        area(Content)
        {
            group(PatientInfo)
            {
                Caption = 'Patient Information';
                field("Test No."; Rec."Test No.")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the unique identifier for the lab test.';
                    ShowMandatory = true;

                }
                field("Patient No."; Rec."Patient No.")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the patient number.';
                    ShowMandatory = true;

                    trigger OnValidate()
                    var
                        Patient: Record Patient;
                    begin
                        // if Patient.Get("Patient No.") then
                        //     "Patient Name" := Patient.Name;
                    end;
                }
                field("Patient Name"; Rec."Patient Name")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the name of the patient.';
                    Editable = false;
                }
                field("Visit Date"; Rec."Visit Date")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the date when the patient visited.';
                }
            }

            group(TestTimeline)
            {
                Caption = 'Test Timeline';
                field("Collection Date"; Rec."Collection Date")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies when the sample was collected.';
                }
                field("Received Date"; Rec."Received Date")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies when the sample was received in the lab.';
                }
                field("Test Date"; Rec."Test Date")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies when the test was performed.';
                    ShowMandatory = true;
                }
            }

            group(TestDetails)
            {
                Caption = 'Test Details';
                field("Test Code"; Rec."Test Code")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the code for the laboratory test.';
                    ShowMandatory = true;

                    trigger OnValidate()
                    var
                        InvestProcedure: Record "Investigation Procedure Item";
                    begin
                        // if InvestProcedure.Get("Test Code") then
                        //     "Test Description" := InvestProcedure.Description;
                    end;
                }
                field("Test Description"; Rec."Test Description")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the description of the laboratory test.';
                }
                field("Result Status"; Rec."Result Status")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the current status of the test result.';
                    Importance = Promoted;
                }
            }

            group(Results)
            {
                Caption = 'Test Results';
                field("Result Value"; Rec."Result Value")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the numerical result value from the test.';
                    DecimalPlaces = 2 : 4;
                }
                field("Units"; Rec."Units")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the measurement units for the result.';
                }
                field("Normal Range"; Rec."Normal Range")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the normal reference range for this test.';
                }
                field("Abnormal Flag"; Rec."Abnormal Flag")
                {
                    ApplicationArea = All;
                    ToolTip = 'Indicates whether the result is within normal range.';
                    Style = Attention;
                    // StyleExpr = AbnormalFlag <> AbnormalFlag::Normal;
                }
                field("Result Text"; Rec."Result Text")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies any textual description or notes about the result.';
                    MultiLine = true;
                }
            }

            group(Approval)
            {
                Caption = 'Approval & Comments';
                field("Approved By"; Rec."Approved By")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the user who approved this test result.';
                }
                field("Approved Date"; Rec."Approved Date")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies when the test result was approved.';
                    Editable = false;
                }
                field("Comments"; Rec."Comments")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies any additional comments or notes.';
                    MultiLine = true;
                }
            }
        }
    }

    actions
    {
        area(Processing)
        {
            group(Status)
            {
                Caption = 'Status';
                action(MarkAsPending)
                {
                    ApplicationArea = All;
                    Caption = 'Mark as Pending';
                    Image = StatusPending;
                    Promoted = true;
                    PromotedCategory = Process;
                    ToolTip = 'Mark the test result as pending.';

                    trigger OnAction()
                    begin
                        // "Result Status" := "Result Status"::Pending;
                        // Modify();
                        // Message('Test result marked as pending.');
                    end;
                }
                action(MarkAsCompleted)
                {
                    ApplicationArea = All;
                    Caption = 'Mark as Completed';
                    Image = Completed;
                    Promoted = true;
                    PromotedCategory = Process;
                    ToolTip = 'Mark the test result as completed.';

                    // trigger OnAction()
                    // begin
                    //     "Result Status" := "Result Status"::Completed;
                    //     "Approved Date" := CurrentDateTime;
                    //     "Approved By" := UserId;
                    //     Modify();
                    //     Message('Test result marked as completed.');
                    // end;
                }
                action(MarkAsAbnormal)
                {
                    ApplicationArea = All;
                    Caption = 'Mark as Abnormal';
                    Image = Warning;
                    Promoted = true;
                    PromotedCategory = Process;
                    ToolTip = 'Mark the test result as abnormal.';

                    trigger OnAction()
                    begin

                    end;
                }
            }

            action(SaveAndNew)
            {
                ApplicationArea = All;
                Caption = 'Save and &New';
                Image = NewDocument;
                Promoted = true;
                PromotedCategory = Process;
                PromotedIsBig = true;
                ToolTip = 'Save the current lab result and create a new one.';

                trigger OnAction()
                begin

                    Rec.Reset();
                    Rec.Init();
                    CurrPage.Editable(true);
                    CurrPage.Update(true);

                end;
            }


        }

        area(Navigation)
        {
            action(ShowList)
            {
                ApplicationArea = All;
                Caption = 'Show &List';
                Image = List;
                Promoted = true;
                PromotedCategory = Process;
                ToolTip = 'Show the list of all lab results.';
                RunObject = Page "Lab Results Dashboard";
            }

            action(OpenPatientCard)
            {
                ApplicationArea = All;
                Caption = 'Open Patient Card';
                Image = ContactPerson;
                Promoted = true;
                PromotedCategory = Process;
                ToolTip = 'Open the patient card for this lab result.';

                trigger OnAction()
                var
                    Patient: Record Patient;
                begin
                    // if Patient.Get("Patient No.") then
                    //     Page.Run(Page::"Patient Card", Patient)
                    // else
                    //     Message('Patient not found.');
                end;
            }
        }

        area(Reporting)
        {
            action(PrintResult)
            {
                ApplicationArea = All;
                Caption = 'Print Result';
                Image = Print;
                Promoted = true;
                PromotedCategory = Report;
                ToolTip = 'Print this lab test result.';

                trigger OnAction()
                begin
                    // Report.Run(Report::"Lab Test Result", true, false, Rec);
                    Message('Lab result would be printed here.');
                end;
            }
        }
    }



    trigger OnAfterGetCurrRecord()
    begin
        // Enable/disable fields based on current status
        // SetFieldEditableStatus();
    end;

    trigger OnAfterGetRecord()
    begin
        // Update style expressions
        // CurrPage.Update();
    end;

    // local procedure CalculateAbnormalFlag()
    // begin
    //     // Simple logic to calculate abnormal flag based on result value and normal range
    //     // This is a basic implementation - you might need more complex logic
    //     if ("Result Value" > 0) and ("Normal Range" <> '') then begin
    //         if "Result Value" > GetMaxNormalRange() then
    //             "Abnormal Flag" := "Abnormal Flag"::Abnormal
    //         else if "Result Value" < GetMinNormalRange() then
    //             "Abnormal Flag" := "Abnormal Flag"::Abnormal
    //         else
    //             "Abnormal Flag" := "Abnormal Flag"::Normal;

    //         Modify();
    //     end;
    // end;

    // local procedure GetMinNormalRange(): Decimal
    // var
    //     RangeArray: List of [Text];
    // begin
    //     // Basic parsing of normal range - assuming format like "10-20" or "5.0-15.0"
    //     if "Normal Range".Contains('-') then begin
    //         RangeArray := "Normal Range".Split('-');
    //         if RangeArray.Count >= 2 then
    //             exit(Evaluate(RangeArray.Get(1)));
    //     end;
    //     exit(0);
    // end;

    // local procedure GetMaxNormalRange(): Decimal
    // var
    //     RangeArray: List of [Text];
    // begin
    //     if "Normal Range".Contains('-') then begin
    //         RangeArray := "Normal Range".Split('-');
    //         if RangeArray.Count >= 2 then
    //             exit(Evaluate(RangeArray.Get(2)));
    //     end;
    //     exit(0);
    // end;

    local procedure SetFieldEditableStatus()
    begin
        // Make certain fields editable only in specific statuses
        // IsEditable := "Result Status" = "Result Status"::Pending;
    end;

    var

        IsEditable: Boolean;
}