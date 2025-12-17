page 50257 "Lab Test Results Entry"
{
    PageType = Card;
    ApplicationArea = All;
    UsageCategory = Documents;
    SourceTable = "Lab Test Request";
    Caption = 'Lab Test Results Entry';
    InsertAllowed = false;
    DeleteAllowed = false;

    layout
    {
        area(Content)
        {
            group(Header)
            {
                Caption = 'Test Information';

                field("Request No."; Rec."Request No.")
                {
                    ApplicationArea = All;
                    Editable = false;
                }
                field("Patient No."; Rec."Patient No.")
                {
                    ApplicationArea = All;
                    Editable = false;
                }
                field("Patient Name"; Rec."Patient Name")
                {
                    ApplicationArea = All;
                    Editable = false;
                }
                field("Test Code"; Rec."Test Code")
                {
                    ApplicationArea = All;
                    Editable = false;
                }
                field("Test Description"; Rec."Test Description")
                {
                    ApplicationArea = All;
                    Editable = false;
                }
            }

            group(Results)
            {
                Caption = 'Test Results';

                repeater(ResultLines)
                {
                    field("Parameter Code"; Rec."Parameter Code")
                    {
                        ApplicationArea = All;
                        Caption = 'Parameter';
                        ToolTip = 'Specifies the test parameter.';
                    }
                    field("Parameter Description"; Rec."Parameter Description")
                    {
                        ApplicationArea = All;
                        Caption = 'Description';
                        ToolTip = 'Specifies the parameter description.';
                        Editable = false;
                    }
                    field("Result Value"; Rec."Result Value")
                    {
                        ApplicationArea = All;
                        Caption = 'Result';
                        ToolTip = 'Specifies the test result value.';
                    }
                    field("Unit of Measure"; Rec."Unit of Measure")
                    {
                        ApplicationArea = All;
                        Caption = 'Unit';
                        ToolTip = 'Specifies the unit of measurement.';
                        Editable = false;
                    }
                    field("Normal Range"; Rec."Normal Range")
                    {
                        ApplicationArea = All;
                        Caption = 'Normal Range';
                        ToolTip = 'Specifies the normal reference range.';
                        Editable = false;
                    }

                    field("Abnormal Note"; Rec."Abnormal Note")
                    {
                        ApplicationArea = All;
                        Caption = 'Abnormal Note';
                        ToolTip = 'Specifies notes for abnormal results.';
                    }
                }
            }

            group(Interpretatio)
            {
                Caption = 'Interpretation & Comments';

                field(Interpretation; Rec.Interpretation)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the interpretation of the test results.';
                    MultiLine = true;
                }
                field("Technician Comments"; Rec."Technician Comments")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies comments from the lab technician.';
                    MultiLine = true;
                }
                field("Pathologist Comments"; Rec."Pathologist Comments")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies comments from the pathologist.';
                    MultiLine = true;
                }
                field("Critical Value"; Rec."Critical Value")
                {
                    ApplicationArea = All;
                    ToolTip = 'Indicates if critical values were found.';
                }
                field("Critical Value Notified"; Rec."Critical Value Notified")
                {
                    ApplicationArea = All;
                    ToolTip = 'Indicates if critical values were notified.';
                }
            }

            group(Technical)
            {
                Caption = 'Technical Details';

                field("Method Used"; Rec."Method Used")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the testing method used.';
                }
                field("Instrument Used"; Rec."Instrument Used")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the instrument used for testing.';
                }
                field("Reagent Lot No."; Rec."Reagent Lot No.")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the reagent lot number.';
                }

            }
        }
    }

    actions
    {
        area(Processing)
        {
            action("Calculate Flags")
            {
                ApplicationArea = All;
                Caption = 'Calculate Flags';
                Image = Calculate;
                Promoted = true;
                PromotedCategory = Process;
                ToolTip = 'Calculate abnormal flags based on results and normal ranges.';

                trigger OnAction()
                begin
                    // CalculateAbnormalFlags();
                end;
            }

            action("Validate Results")
            {
                ApplicationArea = All;
                Caption = 'Validate Results';
                Image = Check;
                Promoted = true;
                PromotedCategory = Process;
                ToolTip = 'Validate all results before saving.';

                trigger OnAction()
                begin
                    if ValidateResults() then
                        Message('All results are valid.');
                end;
            }

            action("Save Results")
            {
                ApplicationArea = All;
                Caption = 'Save Results';
                Image = Save;
                Promoted = true;
                PromotedCategory = Process;
                PromotedIsBig = true;
                ToolTip = 'Save the test results and update request status.';

                trigger OnAction()
                begin
                    if Confirm('Save results for request %1?', true, Rec."Request No.") then begin
                        SaveResults();
                        CurrPage.Close();
                    end;
                end;
            }

            action("Print Results")
            {
                ApplicationArea = All;
                Caption = 'Print Results';
                Image = Print;
                Promoted = true;
                PromotedCategory = Report;
                ToolTip = 'Print the test results report.';


            }

            action("Cancel")
            {
                ApplicationArea = All;
                Caption = 'Cancel';
                Image = Cancel;
                Promoted = true;
                PromotedCategory = Process;
                ToolTip = 'Cancel without saving changes.';

                trigger OnAction()
                begin
                    CurrPage.Close();
                end;
            }
        }
    }

    var
        // ResultLine: Record "Lab Test Result Line";
        FlagStyle: Text;

    local procedure ValidateResults(): Boolean
    var

    begin

    end;

    local procedure SaveResults()
    begin

        Rec."Results Entered Date" := Today();
        Rec."Results Entered Time" := Time();
        Rec."Results Entered By" := UserId;
        Rec.Modify(true);

        Message('Results saved successfully for request %1.', Rec."Request No.");
    end;



    procedure SetRequestNo(RequestNo: Code[20])
    begin
        Rec.Get(RequestNo);
        CurrPage.Update(false);
    end;
}