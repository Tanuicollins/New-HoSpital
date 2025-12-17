page 50350 "Recent Lab Results Part"
{
    PageType = ListPart;
    ApplicationArea = All;
    UsageCategory = None;
    SourceTable = "Lab Test Request";
    Caption = 'Recent Lab Results';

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
                field(Status; Rec.Status)
                {
                    ApplicationArea = All;
                    ToolTip = 'Current status';
                }
            }
        }
    }

    trigger OnOpenPage()
    begin
        // Set filters for recent completed tests
        Rec.Reset();
        // Rec.SetRange(Status, Rec.Status::Completed);
        // Rec.SetFilter("Completed Date", '>=%1', CalcDate('<-3D>', Today));
        Rec.SetCurrentKey("Completed Date");
        Rec.Ascending(false);
    end;
}