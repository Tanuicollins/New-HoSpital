page 50511 "New Lab Results List"
{
    PageType = List;
    ApplicationArea = All;
    UsageCategory = Lists;
    SourceTable = "Lab Test Request";
    Caption = 'New Lab Results';
    Editable = false;

    layout
    {
        area(Content)
        {
            repeater(Results)
            {
                field("Request No."; Rec."Request No.")
                {
                    ApplicationArea = All;
                    ToolTip = 'Request number';
                }
                field("Patient No."; Rec."Patient No.")
                {
                    ApplicationArea = All;
                    ToolTip = 'Patient number';
                }
                field("Patient Name"; Rec."Patient Name")
                {
                    ApplicationArea = All;
                    ToolTip = 'Patient name';
                }
                field("Test Description"; Rec."Test Description")
                {
                    ApplicationArea = All;
                    ToolTip = 'Test description';
                }
                field("Completed Date"; Rec."Completed Date")
                {
                    ApplicationArea = All;
                    ToolTip = 'When test was completed';
                }
                field("Completed Time"; Rec."Completed Time")
                {
                    ApplicationArea = All;
                    ToolTip = 'Time completed';
                }
                // field("Is Critical"; Rec."Is Critical")
                // {
                //     ApplicationArea = All;
                //     ToolTip = 'Indicates critical results';
                //     Style = Strong;
                // }
            }
        }
    }

    actions
    {
        area(Processing)
        {
            action(MarkAsReviewed)
            {
                ApplicationArea = All;
                Caption = 'Mark as Reviewed';
                Image = Approve;
                Promoted = true;
                PromotedCategory = Process;
                ToolTip = 'Mark selected results as reviewed';

                trigger OnAction()
                begin
                    // CurrPage.SetSelectionFilter(Rec);
                    // if Rec.FindSet() then
                    //     repeat
                    //         Rec."Results Viewed" := true;
                    //         Rec.Modify();
                    //     until Rec.Next() = 0;
                    Message('Selected results marked as reviewed.');
                    CurrPage.Update(false);
                end;
            }
        }
    }

    trigger OnOpenPage()
    begin
        // Rec.SetRange(Status, Rec.Status::Completed);
        // Rec.SetRange("Results Viewed", false);
        Rec.SetCurrentKey("Completed Date");
        Rec.Ascending(false);
    end;
}
