page 50327 "New Consultation List"
{
    PageType = List;
    ApplicationArea = All;
    UsageCategory = Lists;
    SourceTable = Visit;
    Caption = 'New Consultations';
    CardPageId = "Visit Card";
    Editable = false;
    InsertAllowed = false;
    DeleteAllowed = false;

    layout
    {
        area(Content)
        {
            repeater(ConsultationList)
            {
                field("Visit No."; Rec."Visit No.")
                {
                    ApplicationArea = All;
                    Caption = 'Visit No.';
                    ToolTip = 'Unique visit identifier';
                }
                field("Visit Date/Time"; Rec."Visit Date/Time")
                {
                    ApplicationArea = All;
                    Caption = 'Registration Time';
                    ToolTip = 'When patient was registered';
                }
                field("Waiting Time"; Rec."Waiting Time")
                {
                    ApplicationArea = All;
                    Caption = 'Waiting Time';
                    ToolTip = 'Time since registration';
                    Editable = false;
                }
                field(Department; Rec.Department)
                {
                    ApplicationArea = All;
                    Caption = 'Clinic/Department';
                }
                field("Patient Name"; Rec."Patient Name")
                {
                    ApplicationArea = All;
                    Caption = 'Patient Name';
                }
                field("Patient Age"; Rec."Patient Age")
                {
                    ApplicationArea = All;
                    Caption = 'Age';
                    ToolTip = 'Patient age';
                }
                field("Chief Complaint"; Rec."Chief Complaint")
                {
                    ApplicationArea = All;
                    Caption = 'Chief Complaint';
                    ToolTip = 'Presenting problem';
                }
                field("Visit Type"; Rec."Visit Type")
                {
                    ApplicationArea = All;
                    Caption = 'Visit Type';
                }
                field(Urgency; Rec.Urgency)
                {
                    ApplicationArea = All;
                    Caption = 'Urgency Level';
                    StyleExpr = UrgencyStyle;
                }
                field(Status; Rec.Status)
                {
                    ApplicationArea = All;
                    Caption = 'Status';
                    StyleExpr = StatusStyle;
                }
            }
        }
    }

    actions
    {
        area(Processing)
        {
            action("Start Consultation")
            {
                ApplicationArea = All;
                Caption = 'Start Consultation';
                Image = Start;
                Promoted = true;
                PromotedCategory = Process;
                PromotedIsBig = true;
                ToolTip = 'Begin consultation with this patient';

                trigger OnAction()
                begin
                    if Rec.Status = Rec.Status::Cancelled then
                        Error('Cannot start consultation for a cancelled visit.');

                    // Set assigned user to current user
                    Rec."Assigned User" := UserId;

                    // Update status to In Progress
                    if Rec.Status = Rec.Status::Open then
                        Rec.Status := Rec.Status::"In Progress";

                    // Set consultation start time
                    Rec."Consultation Start DateTime" := CurrentDateTime;

                    Rec.Modify(true);

                    // Open the Visit Card for clinical assessment
                    Page.Run(Page::"Visit Card", Rec);

                    Message('Consultation started for patient %1.', Rec."Patient Name");
                end;
            }

            action("Quick Triage")
            {
                ApplicationArea = All;
                Caption = 'Quick Triage';
                Image = CheckList;
                Promoted = true;
                PromotedCategory = Process;
                ToolTip = 'Perform quick triage assessment';

                trigger OnAction()
                var
                    TriageUrgency: Option " ","Low","Medium","High","Critical";
                    TriageNotes: Text[250];
                begin
                    TriageUrgency := Rec.Urgency;
                    TriageNotes := Rec."Triage Notes";

                    if Confirm('Perform quick triage for patient %1?', true, Rec."Patient Name") then begin
                        // Simple triage dialog
                        // if InputDialog('Quick Triage', 
                        //      'Set urgency level and notes:', 
                        //      Format(TriageUrgency), 
                        //      TriageNotes, 
                        //      TriageNotes) 
                        // then begin
                        Rec.Urgency := TriageUrgency;
                        Rec."Triage Notes" := CopyStr(TriageNotes, 1, 250);
                        Rec.Modify(true);
                        Message('Triage completed for patient %1.', Rec."Patient Name");
                    end;
                end;
                // end;
            }

            action("Assign to Me")
            {
                ApplicationArea = All;
                Caption = 'Assign to Me';
                Image = Assign;
                Promoted = true;
                PromotedCategory = Process;
                ToolTip = 'Assign this patient to yourself';

                trigger OnAction()
                begin
                    Rec."Assigned User" := UserId;
                    Rec.Modify(true);
                    Message('Patient %1 assigned to you.', Rec."Patient Name");
                end;
            }

            action("Mark as No Show")
            {
                ApplicationArea = All;
                Caption = 'Mark as No Show';
                Image = Cancel;
                Promoted = true;
                PromotedCategory = Process;
                ToolTip = 'Mark patient as did not show up';

                trigger OnAction()
                begin
                    if Confirm('Mark patient %1 as no show?', true, Rec."Patient Name") then begin
                        Rec.Status := Rec.Status::Cancelled;
                        Rec."Cancellation Reason" := 'No Show';
                        Rec.Modify(true);
                        Message('Patient %1 marked as no show.', Rec."Patient Name");
                    end;
                end;
            }
        }

        area(Navigation)
        {
            action("Open Patient Card")
            {
                ApplicationArea = All;
                Caption = 'Patient Details';
                Image = ContactPerson;
                Promoted = true;
                PromotedCategory = Process;
                ToolTip = 'View complete patient information';

                trigger OnAction()
                var
                    Patient: Record Patient;
                begin
                    if Patient.Get(Rec."Patient No.") then
                        Page.Run(Page::"Patient Card", Patient)
                    else
                        Error('Patient record not found.');
                end;
            }

            action("Patient History")
            {
                ApplicationArea = All;
                Caption = 'Visit History';
                Image = History;
                Promoted = true;
                PromotedCategory = Process;
                ToolTip = 'View patient''s previous visits';

                trigger OnAction()
                var
                    VisitHistory: Page "Patient Visit History";
                begin
                    VisitHistory.SetTableView(Rec);
                    VisitHistory.SetRecord(Rec);
                    VisitHistory.Run();
                end;
            }
        }
    }

    trigger OnOpenPage()
    begin
        // Filter for new consultations - Open status and no previous consultation completed
        Rec.SetRange(Status, Rec.Status::Open);
        Rec.SetRange("Is Follow-up", false);
        Rec.SetCurrentKey("Visit Date/Time");
        Rec.Ascending(true); // Oldest first - prioritize waiting time
    end;

    trigger OnAfterGetRecord()
    begin
        CalculateWaitingTime();
        SetStyle();
    end;

    trigger OnAfterGetCurrRecord()
    begin
        CalculateWaitingTime();
        SetStyle();
    end;

    local procedure CalculateWaitingTime()
    begin
        if Rec."Visit Date/Time" <> 0DT then
            Rec."Waiting Time" := Round((CurrentDateTime - Rec."Visit Date/Time") / 60000, 1) // Minutes
        else
            Rec."Waiting Time" := 0;
    end;

    local procedure SetStyle()
    begin
        // Set urgency style
        case Rec.Urgency of
            Rec.Urgency::Critical:
                UrgencyStyle := 'StrongAccent';
            Rec.Urgency::High:
                UrgencyStyle := 'Unfavorable';
            Rec.Urgency::Medium:
                UrgencyStyle := 'Attention';
            Rec.Urgency::Low:
                UrgencyStyle := 'Favorable';
            else
                UrgencyStyle := 'Standard';
        end;

        // Set status style
        case Rec.Status of
            Rec.Status::Open:
                StatusStyle := 'Standard';
            Rec.Status::"In Progress":
                StatusStyle := 'AttentionAccent';
            else
                StatusStyle := 'Standard';
        end;
    end;

    var
        UrgencyStyle: Text;
        StatusStyle: Text;
}