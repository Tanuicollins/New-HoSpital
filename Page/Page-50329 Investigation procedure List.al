page 50329 "Investigation Procedure List"
{
    PageType = List;
    ApplicationArea = All;
    UsageCategory = Lists;
    SourceTable = "Investigation Procedure Line";
    Caption = 'Investigations & Procedures';
    CardPageId = "Investigation Procedure Card";
    Editable = false;

    layout
    {
        area(Content)
        {
            repeater(Lines)
            {
                field("Line No."; Rec."Line No.")
                {
                    ApplicationArea = All;
                    Visible = false;
                }
                field("Visit No."; Rec."Visit No.")
                {
                    ApplicationArea = All;
                    Caption = 'Visit No.';


                }
                field("Patient Name"; Rec."Patient Name")
                {
                    ApplicationArea = All;
                    Caption = 'Patient Name';
                }
                field("Item Type"; Rec."Item Type")
                {
                    ApplicationArea = All;
                    Caption = 'Type';
                }
                field("Item Description"; Rec."Item Description")
                {
                    ApplicationArea = All;
                    Caption = 'Investigation/Procedure';
                }
                field("Default Department"; Rec."Default Department")
                {
                    ApplicationArea = All;
                    Caption = 'Department';
                }
                field("Order Date"; Rec."Order Date")
                {
                    ApplicationArea = All;
                    Caption = 'Order Date';
                }
                field("Priority"; Rec."Priority")
                {
                    ApplicationArea = All;
                    Caption = 'Priority';
                    StyleExpr = PriorityStyle;
                }
                field("Scheduled Date"; Rec."Scheduled Date")
                {
                    ApplicationArea = All;
                    Caption = 'Scheduled Date';
                }
                field("Results"; Rec."Results")
                {
                    ApplicationArea = All;
                    Caption = 'Results';
                    ToolTip = 'Preliminary results if available';
                }
                field("Standard Cost"; Rec."Standard Cost")
                {
                    ApplicationArea = All;
                    Caption = 'Cost';
                    ToolTip = 'Standard cost of the procedure';
                }
            }
        }
    }

    actions
    {
        area(Processing)
        {
            action("New Investigation")
            {
                ApplicationArea = All;
                Caption = 'New Investigation';
                Image = New;
                Promoted = true;
                PromotedCategory = New;
                PromotedIsBig = true;
                ToolTip = 'Order a new investigation or procedure';

                trigger OnAction()
                var
                    InvProcLine: Record "Investigation Procedure Line";
                    InvProcCard: Page "Investigation Procedure Card";
                begin
                    InvProcLine.Init();
                    InvProcLine."Visit No." := Rec.GetFilter("Visit No.");
                    // InvProcLine."Patient No." := Rec.GetFilter("Patient No.");
                    InvProcCard.SetTableView(InvProcLine);
                    InvProcCard.RunModal();
                end;
            }

            action("Mark In Progress")
            {
                ApplicationArea = All;
                Caption = 'Mark In Progress';
                Image = Start;
                Promoted = true;
                PromotedCategory = Process;
                ToolTip = 'Mark selected item as in progress';

                trigger OnAction()
                begin
                    if Confirm('Mark %1 as in progress?', true, Rec."Item Description") then begin
                        Rec.Status := Rec.Status::"In Progress";
                        Rec."Start Date" := Today();
                        Rec."Start Time" := Time();
                        Rec.Modify(true);
                        Message('%1 marked as in progress.', Rec."Item Description");
                    end;
                end;
            }

            action("Mark Completed")
            {
                ApplicationArea = All;
                Caption = 'Mark Completed';
                Image = Complete;
                Promoted = true;
                PromotedCategory = Process;
                ToolTip = 'Mark selected item as completed';

                trigger OnAction()
                begin
                    if Confirm('Mark %1 as completed?', true, Rec."Item Description") then begin
                        Rec.Status := Rec.Status::Completed;
                        Rec."Completed Date" := Today();
                        Rec."Completed Time" := Time();
                        Rec.Modify(true);
                        Message('%1 marked as completed.', Rec."Item Description");
                    end;
                end;
            }

            action("Enter Results")
            {
                ApplicationArea = All;
                Caption = 'Enter Results';
                Image = Check;
                Promoted = true;
                PromotedCategory = Process;
                ToolTip = 'Enter results for the investigation';

                trigger OnAction()
                var

                begin

                    EnterInvestigationResults();
                end;
            }
        }



    }

    trigger OnOpenPage()
    begin
        // Set default sorting by order date (newest first)
        if Rec.GetFilter("Visit No.") <> '' then
            Rec.SetCurrentKey("Order Date", "Order Time")

        // Rec.SetCurrentKey("Patient No.", "Order Date");
    end;

    trigger OnAfterGetRecord()
    begin
        SetStyleExpressions();
    end;

    trigger OnAfterGetCurrRecord()
    begin
        SetStyleExpressions();
    end;

    local procedure SetStyleExpressions()
    begin
        // Priority style expressions
        case Rec.Priority of
            Rec.Priority::Stat:
                PriorityStyle := 'StrongAccent';
            Rec.Priority::Urgent:
                PriorityStyle := 'Unfavorable';
            Rec.Priority::Routine:
                PriorityStyle := 'Standard';
            else
                PriorityStyle := 'Standard';
        end;
    end;

    local procedure EnterInvestigationResults()
    var
        ResultsText: Text[500];
        InterpretationText: Text[250];
    begin
        ResultsText := Rec.Results;
        InterpretationText := Rec.Interpretation;


        begin

            begin
                Rec.Results := CopyStr(ResultsText, 1, 500);
                Rec.Interpretation := CopyStr(InterpretationText, 1, 250);
                Rec.Status := Rec.Status::"Results Available";
                Rec.Modify(true);
                Message('Results entered for %1.', Rec."Item Description");
            end;
        end;
    end;



    var
        PriorityStyle: Text;
}