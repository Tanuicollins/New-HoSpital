page 50260 "Pending Lab Tests Part"
{
    PageType = ListPart;
    ApplicationArea = All;
    UsageCategory = None;
    SourceTable = "Lab Test Request";
    Caption = 'Pending Lab Tests';

    layout
    {
        area(Content)
        {
            repeater(PendingTests)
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
                field("Request Date"; Rec."Request Date")
                {
                    ApplicationArea = All;
                    ToolTip = 'When test was requested';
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
        // Set filters for pending tests
        Rec.Reset();
        // Rec.SetRange(Status, Rec.Status::"In Progress");
        Rec.SetCurrentKey("Request Date");
        Rec.Ascending(true);
    end;
}