page 50262 "Critical Lab Results List"
{
    PageType = List;
    ApplicationArea = All;
    UsageCategory = Lists;
    SourceTable = "Lab Test Request";
    Caption = 'Critical Lab Results';
    Editable = false;

    layout
    {
        area(Content)
        {
            repeater(CriticalResults)
            {
                field("Request No."; Rec."Request No.")
                {
                    ApplicationArea = All;
                    ToolTip = 'Request number';
                    Style = Strong;
                }
                field("Patient No."; Rec."Patient No.")
                {
                    ApplicationArea = All;
                    ToolTip = 'Patient number';
                    Style = Strong;
                }
                field("Patient Name"; Rec."Patient Name")
                {
                    ApplicationArea = All;
                    ToolTip = 'Patient name';
                    Style = Strong;
                }
                field("Test Description"; Rec."Test Description")
                {
                    ApplicationArea = All;
                    ToolTip = 'Test description';
                    Style = Strong;
                }
                field("Completed Date"; Rec."Completed Date")
                {
                    ApplicationArea = All;
                    ToolTip = 'When test was completed';
                }
                // field("Critical Value"; Rec."Critical Value")
                // {
                //     ApplicationArea = All;
                //     ToolTip = 'Critical value that triggered alert';
                //     Style = Unfavorable;
                // }
                field("Verified By"; Rec."Verified By")
                {
                    ApplicationArea = All;
                    ToolTip = 'Who verified the results';
                }
            }
        }
    }

    trigger OnOpenPage()
    begin
        // Rec.SetRange("Is Critical", true);
        // Rec.SetRange(Status, Rec.Status::Completed);
        Rec.SetCurrentKey("Completed Date");
        Rec.Ascending(false);
    end;
}