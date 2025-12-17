page 50323 "Patient Visit History"
{
    PageType = ListPart;
    ApplicationArea = All;
    UsageCategory = Lists;
    SourceTable = Visit;  // Editable = false;
    // InsertAllowed = false;
    // ModifyAllowed = false;
    // DeleteAllowed = false;isit;
    Caption = 'Visit History';
   


    layout
    {
        area(Content)
        {
            repeater(VisitLines)
            {
                field("Visit No."; Rec."Visit No.")
                {
                    ApplicationArea = All;
                    Caption = 'Visit No.';
                    ToolTip = 'View visit details';
                }
                field("Visit Date/Time"; Rec."Visit Date/Time")
                {
                    ApplicationArea = All;
                    Caption = 'Visit Date/Time';
                }
                field("Visit Type"; Rec."Visit Type")
                {
                    ApplicationArea = All;
                    Caption = 'Type';
                }
                field(Department; Rec.Department)
                {
                    ApplicationArea = All;
                    Caption = 'Department';
                }
                field("Doctor Name"; Rec."Doctor Name")
                {
                    ApplicationArea = All;
                    Caption = 'Doctor';
                }
                field("Chief Complaint"; Rec."Chief Complaint")
                {
                    ApplicationArea = All;
                    Caption = 'Complaint';
                    ToolTip = 'Chief Complaint';
                }
                field(Diagnosis; Rec.Diagnosis)
                {
                    ApplicationArea = All;
                    Caption = 'Diagnosis';
                }
                field(Status; Rec.Status)
                {
                    ApplicationArea = All;
                    Caption = 'Status';
                    StyleExpr = StatusStyle;
                }
                field("Next Appointment Date"; Rec."Next Appointment Date")
                {
                    ApplicationArea = All;
                    Caption = 'Next Appointment';
                }
            }
        }
    }

    actions
    {
        area(Processing)
        {
            action("Open Visit")
            {
                ApplicationArea = All;
                Caption = 'Open Visit';
                Image = Document;
                Promoted = true;
                PromotedCategory = Process;
                ToolTip = 'Open the selected visit';

                trigger OnAction()
                var

                begin

                end;
            }


        }
    }



    trigger OnAfterGetCurrRecord()
    begin
        SetStyle();
    end;

    local procedure SetStyle()
    begin
        case Rec.Status of
            Rec.Status::Completed:
                StatusStyle := 'Favorable';
            Rec.Status::Cancelled:
                StatusStyle := 'Unfavorable';
            Rec.Status::"In Progress":
                StatusStyle := 'Attention';
            else
                StatusStyle := 'Standard';
        end;
    end;

    var
        StatusStyle: Text;
}