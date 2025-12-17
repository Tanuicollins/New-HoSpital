page 50311 "Registration Queue"
{
    PageType = List;
    ApplicationArea = All;
    UsageCategory = Lists;
    Caption = 'Registration Queue';
    SourceTable = "Patient Registration";
    CardPageId = "Patient Registration Card";
    Editable = false;
    InsertAllowed = false;
    ModifyAllowed = false;
    DeleteAllowed = false;

    layout
    {
        area(Content)
        {
            repeater(General)
            {
                field("Registration No."; Rec."Registration No.")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the registration number.';
                }
                field("Patient No."; Rec."Patient No.")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the patient number.';
                }
                field("Patient Name"; Rec."Patient Name")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the patient name.';
                }
                field("Registration Date"; Rec."Registration Date")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the registration date.';
                }
                field(Status; Rec.Status)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the registration status.';
                    StyleExpr = StatusStyle;
                }
                field("Queue Position"; Rec."Queue Position")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the position in the registration queue.';
                }
                field("Estimated Wait Time"; Rec."Estimated Wait Time")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the estimated wait time.';
                }
                field("Priority Code"; Rec."Priority Code")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the priority code for urgent cases.';
                }
            }
        }
        area(FactBoxes)
        {
            // part(PatientDetails; "Patient Details FactBox")
            // {
            //     ApplicationArea = All;
            //     SubPageLink = "No." = field("Patient No.");
            // }
            systempart(Links; Links)
            {
                ApplicationArea = All;
            }
            systempart(Notes; Notes)
            {
                ApplicationArea = All;
            }
        }
    }

    actions
    {
        area(Processing)
        {

            action(PatientRegistrationSection)
            {
                ApplicationArea = All;
                Caption = 'Registration Queue';
                Image = NewCustomer;
                RunObject = page "Registration Queue";
                ToolTip = 'Manage patient registrations.';
            }
            action(ProcessRegistration)
            {
                ApplicationArea = All;
                Caption = 'Process Registration';
                Image = CompleteLine;
                ToolTip = 'Process the selected registration.';

                trigger OnAction()
                begin
                    ProcessSelectedRegistration();
                end;
            }

            action(AssignPriority)
            {
                ApplicationArea = All;
                Caption = 'Assign Priority';
                Image = Priority;
                ToolTip = 'Assign priority to the selected registration.';

                trigger OnAction()
                begin
                    AssignPriorityToRegistration();
                end;
            }

            action(RefreshQueue)
            {
                ApplicationArea = All;
                Caption = 'Refresh Queue';
                Image = Refresh;
                ToolTip = 'Refresh the registration queue.';

                trigger OnAction()
                begin
                    CurrPage.Update();
                end;
            }
        }
        area(Promoted)
        {
            group(PromotedGroup)
            {
                actionref(ProcessRegistration_Promoted; ProcessRegistration)
                {
                }
                actionref(AssignPriority_Promoted; AssignPriority)
                {
                }
                actionref(RefreshQueue_Promoted; RefreshQueue)
                {
                }
            }
        }
    }

    trigger OnAfterGetRecord()
    begin
        SetStyleExpression();
    end;

    var
        StatusStyle: Text;

    local procedure SetStyleExpression()
    begin
        case Rec.Status of
            Rec.Status::Pending:
                StatusStyle := 'Unfavorable';
            Rec.Status::"In Progress":
                StatusStyle := 'Ambiguous';
            Rec.Status::Completed:
                StatusStyle := 'Favorable';
            Rec.Status::Cancelled:
                StatusStyle := 'Unfavorable';
            else
                StatusStyle := 'Standard';
        end;
    end;

    local procedure ProcessSelectedRegistration()
    var
        PatientRegistration: Record "Patient Registration";
        PatientRegistrationCard: Page "Patient Registration Card";
    begin
        if PatientRegistration.Get(Rec."Registration No.") then begin
            PatientRegistrationCard.SetRecord(PatientRegistration);
            PatientRegistrationCard.RunModal();
            CurrPage.Update();
        end;
    end;

    local procedure AssignPriorityToRegistration()
    var
    // PriorityPage: Page "Priority Selection";
    begin
        // PriorityPage.SetRegistrationNo(Rec."Registration No.");
        // PriorityPage.RunModal();
        // CurrPage.Update();
    end;
}