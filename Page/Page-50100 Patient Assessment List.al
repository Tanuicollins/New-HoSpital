page 50100 "Patient Assessment List"
{
    PageType = List;
    ApplicationArea = All;
    UsageCategory = Lists;
    SourceTable = "Patient Assessment";
    CardPageId = "Patient Assessment Card";
    Caption = 'Patient Assessments';

    layout
    {
        area(Content)
        {
            repeater(Group)
            {
                field("Assessment No."; Rec."Assessment No.")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the assessment number.';
                }
                field("Patient No."; Rec."Patient No.")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the patient number.';
                }
                field("Assessment Date"; Rec."Assessment Date")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the assessment date.';
                }
                field(Status; Rec.Status)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the assessment status.';
                }
            }
        }
    }

    actions
    {
        area(Processing)
        {
            action("Create Assessment")
            {
                ApplicationArea = All;
                Image = NewDocument;
                Promoted = true;
                PromotedCategory = Process;
                ToolTip = 'Create a new patient assessment.';

                trigger OnAction()
                begin
                    // Code to create new assessment
                end;
            }
        }
    }
}