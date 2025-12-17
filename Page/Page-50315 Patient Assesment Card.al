page 50315 "Patient Assessment Card"
{
    PageType = Card;
    ApplicationArea = All;
    UsageCategory = Documents;
    SourceTable = "Patient Assessment";

    layout
    {
        area(Content)
        {
            group(General)
            {
                Caption = 'General';

                field("Assessment No."; Rec."Assessment No.")
                {
                    ApplicationArea = All;
                }
                field("Patient No."; Rec."Patient No.")
                {
                    ApplicationArea = All;
                }
                field("Assessment Date"; Rec."Assessment Date")
                {
                    ApplicationArea = All;
                }
                field(Status; Rec.Status)
                {
                    ApplicationArea = All;
                }
            }

            group(Assessment)
            {
                Caption = 'Assessment Details';

                field("Blood Pressure"; Rec."Blood Pressure")
                {
                    ApplicationArea = All;
                }
                field("Heart Rate"; Rec."Heart Rate")
                {
                    ApplicationArea = All;
                }
                field(Temperature; Rec.Temperature)
                {
                    ApplicationArea = All;
                }
                field(Notes; Rec.Notes)
                {
                    ApplicationArea = All;
                    MultiLine = true;
                }
            }
        }
    }

    actions
    {
        area(Processing)
        {
            action(Submit)
            {
                ApplicationArea = All;
                Image = Approve;
                Promoted = true;
                PromotedCategory = Process;
                ToolTip = 'Submit the assessment for review.';

                trigger OnAction()
                begin
                    // Submit logic
                end;
            }
        }
    }
}