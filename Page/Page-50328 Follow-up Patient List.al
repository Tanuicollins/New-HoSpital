page 50328 "Follow-up Patient List"
{
    PageType = List;
    ApplicationArea = All;
    UsageCategory = Lists;
    SourceTable = Visit;
    Caption = 'Follow-up Patients';
    CardPageId = "Visit Card";
    Editable = false;
    InsertAllowed = false;
    DeleteAllowed = false;

    layout
    {
        area(Content)
        {
            repeater(FollowUpList)
            {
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
                field("Patient Age"; Rec."Patient Age")
                {
                    ApplicationArea = All;
                    Caption = 'Age';
                }
                field("Original Visit No."; Rec."Original Visit No.")
                {
                    ApplicationArea = All;
                    Caption = 'Original Visit';
                    ToolTip = 'Reference to original consultation';
                }
                field("Original Diagnosis"; Rec."Original Diagnosis")
                {
                    ApplicationArea = All;
                    Caption = 'Original Diagnosis';
                    ToolTip = 'Diagnosis from previous visit';
                }
                field("Follow-up Reason"; Rec."Follow-up Reason")
                {
                    ApplicationArea = All;
                    Caption = 'Follow-up Reason';
                }
                field("Follow-up Date"; Rec."Follow-up Date")
                {
                    ApplicationArea = All;
                    Caption = 'Scheduled Date';
                    ToolTip = 'Scheduled follow-up date';
                }
                field("Follow-up Status"; Rec."Follow-up Status")
                {
                    ApplicationArea = All;
                    Caption = 'Follow-up Status';
                    StyleExpr = FollowUpStatusStyle;
                }
                field("Days Since Original"; Rec."Days Since Original")
                {
                    ApplicationArea = All;
                    Caption = 'Days Since Original';
                    Editable = false;
                    ToolTip = 'Days since original consultation';
                }
                field("Assigned Doctor"; Rec."Doctor Name")
                {
                    ApplicationArea = All;
                    Caption = 'Assigned Doctor';
                    Editable = false;
                }
                field(Status; Rec.Status)
                {
                    ApplicationArea = All;
                    Caption = 'Current Status';
                    StyleExpr = StatusStyle;
                }
            }
        }
    }

    actions
    {
        area(Processing)
        {
            group(ClinicalWorkflowGroup)
            {
                Caption = 'Clinical Workflow';
                Image = Workflow;

                action(PatientAssessment)
                {
                    ApplicationArea = All;
                    Caption = 'Patient Assessment';
                    Image = Checklist;
                    RunObject = page "Patient Assessment List";
                    ToolTip = 'Perform comprehensive patient assessment.';

                    trigger OnAction()
                    var
                        PatientAssessment: Record "Patient Assessment";
                    begin
                        // Set filters to show assessments for this visit
                        //    
                        Page.Run(Page::"Patient Assessment List", PatientAssessment);
                    end;
                }

                action(PresentingComplaint)
                {
                    ApplicationArea = All;
                    Caption = 'Presenting Complaint';
                    Image = Comment;
                    ToolTip = 'Document chief complaints and symptoms.';

                    trigger OnAction()
                    begin
                        // Open presenting complaint documentation
                        Message('Presenting complaint documentation for visit %1', Rec."Visit No.");
                        // Page.Run(Page::"Presenting Complaint List");
                    end;
                }

                action(HistoryExamination)
                {
                    ApplicationArea = All;
                    Caption = 'History & Examination';
                    Image = Document;
                    ToolTip = 'Document patient history and physical examination findings.';

                    trigger OnAction()
                    begin
                        // Open history and examination documentation
                        Message('History and examination documentation for visit %1', Rec."Visit No.");
                        // Page.Run(Page::"History Examination List");
                    end;
                }

                action(DiagnosisDocumentation)
                {
                    ApplicationArea = All;
                    Caption = 'Diagnosis';
                    Image = Diagnose;
                    ToolTip = 'Record preliminary and final diagnoses.';

                    trigger OnAction()
                    begin
                        // Open diagnosis documentation
                        Message('Diagnosis documentation for visit %1', Rec."Visit No.");
                        // Page.Run(Page::"Diagnosis List");
                    end;
                }

                action(OrderTests)
                {
                    ApplicationArea = All;
                    Caption = 'Order Tests & Procedures';
                    Image = Test;
                    ToolTip = 'Order laboratory tests and diagnostic procedures.';

                    trigger OnAction()
                    begin
                        // Open test ordering interface
                        Message('Test and procedure ordering for visit %1', Rec."Visit No.");
                        // Page.Run(Page::"Test Order List");
                    end;
                }

                action(PrescribeMedication)
                {
                    ApplicationArea = All;
                    Caption = 'Prescribe Medication';
                    Image = Prescription;
                    ToolTip = 'Prescribe medications and treatments.';

                    trigger OnAction()
                    begin
                        // Open prescription interface
                        Message('Medication prescription for visit %1', Rec."Visit No.");
                        // Page.Run(Page::"Prescription List");
                    end;
                }
            }

            action(StartConsultation)
            {
                ApplicationArea = All;
                Caption = 'Start Consultation';
                Image = Start;
                Promoted = true;
                PromotedCategory = Process;
                PromotedIsBig = true;
                ToolTip = 'Begin clinical consultation';
                Enabled = Rec.Status = Rec.Status::Open;

                trigger OnAction()
                begin
                    if Confirm('Start consultation for patient %1?', true, Rec."Patient Name") then begin
                        Rec.Status := Rec.Status::"In Progress";
                        Rec."Consultation Start DateTime" := CurrentDateTime;
                        Rec."Assigned User" := UserId;
                        Rec.Modify(true);
                        Message('Consultation started for %1.', Rec."Patient Name");
                    end;
                end;
            }

            action(CompleteConsultation)
            {
                ApplicationArea = All;
                Caption = 'Complete Consultation';
                Image = Complete;
                Promoted = true;
                PromotedCategory = Process;
                PromotedIsBig = true;
                ToolTip = 'Mark consultation as completed';
                Enabled = Rec.Status = Rec.Status::"In Progress";

                trigger OnAction()
                begin
                    if Confirm('Complete consultation for patient %1?', true, Rec."Patient Name") then begin
                        Rec.Status := Rec.Status::Completed;
                        Rec."Consultation End DateTime" := CurrentDateTime;
                        Rec.Modify(true);
                        Message('Consultation completed for %1.', Rec."Patient Name");
                    end;
                end;
            }

            action(AddClinicalNote)
            {
                ApplicationArea = All;
                Caption = 'Add Clinical Note';
                Image = Note;
                Promoted = true;
                PromotedCategory = Process;
                ToolTip = 'Add clinical progress note';

                trigger OnAction()
                var
                    ClinicalNote: Text[1024];
                begin
                end;
            }
        }

        area(Navigation)
        {
            action(OpenPatientCard)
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

            action(PatientHistory)
            {
                ApplicationArea = All;
                Caption = 'Visit History';
                Image = History;
                Promoted = true;
                PromotedCategory = Process;
                ToolTip = 'View patient''s previous visits';
                RunObject = page "Patient Visit History";
                RunPageLink = "Patient No." = field("Patient No.");
            }

            action(LabResults)
            {
                ApplicationArea = All;
                Caption = 'Lab Results';
                Image = TestResult;
                Promoted = true;
                PromotedCategory = Process;
                ToolTip = 'View laboratory test results';
                RunObject = page "New Lab Results List";
                RunPageLink = "Patient No." = field("Patient No.");
            }

            action(Prescriptions)
            {
                ApplicationArea = All;
                Caption = 'Prescriptions';
                Image = Prescription;
                Promoted = true;
                PromotedCategory = Process;
                ToolTip = 'View patient prescriptions';
                RunObject = page "Prescription List";
                RunPageLink = "Patient No." = field("Patient No.");
            }
        }

        area(Reporting)
        {
            action(PrintVisitSummary)
            {
                ApplicationArea = All;
                Caption = 'Print Visit Summary';
                Image = PrintReport;
                Promoted = true;
                PromotedCategory = Report;
                ToolTip = 'Print visit summary report';

                trigger OnAction()
                begin
                    // Report.Run(Report::"Visit Summary", true, false, Rec);
                    Message('Visit summary report would be printed.');
                end;
            }

            action(PrintDischargeSummary)
            {
                ApplicationArea = All;
                Caption = 'Print Discharge Summary';
                Image = Print;
                Promoted = true;
                PromotedCategory = Report;
                ToolTip = 'Print discharge summary';
                Visible = Rec.Status = Rec.Status::Completed;

                trigger OnAction()
                begin
                    // Report.Run(Report::"Discharge Summary", true, false, Rec);
                    Message('Discharge summary would be printed.');
                end;
            }
        }
    }

    trigger OnOpenPage()
    begin
        // Filter for follow-up visits
        Rec.SetRange("Is Follow-up", true);
        Rec.SetFilter(Status, '%1|%2', Rec.Status::Open, Rec.Status::"In Progress");
        Rec.SetCurrentKey("Follow-up Date");
        Rec.Ascending(true); // Soonest first
    end;

    trigger OnAfterGetRecord()
    begin
        CalculateDaysSinceOriginal();
        SetStyle();
    end;

    trigger OnAfterGetCurrRecord()
    begin
        CalculateDaysSinceOriginal();
        SetStyle();
    end;

    local procedure CalculateDaysSinceOriginal()
    begin
        if Rec."Original Visit Date" <> 0D then
            Rec."Days Since Original" := Today() - Rec."Original Visit Date"
        else
            Rec."Days Since Original" := 0;
    end;

    local procedure SetStyle()
    begin
        // Follow-up status style
        case Rec."Follow-up Status" of
            Rec."Follow-up Status"::Completed:
                FollowUpStatusStyle := 'Favorable';
            Rec."Follow-up Status"::"No Show":
                FollowUpStatusStyle := 'Unfavorable';
            Rec."Follow-up Status"::Pending:
                if Rec."Follow-up Date" < Today() then
                    FollowUpStatusStyle := 'StrongAccent' // Overdue
                else if Rec."Follow-up Date" = Today() then
                    FollowUpStatusStyle := 'Attention' // Due today
                else
                    FollowUpStatusStyle := 'Standard';
            else
                FollowUpStatusStyle := 'Standard';
        end;

        // Current status style
        case Rec.Status of
            Rec.Status::Completed:
                StatusStyle := 'Favorable';
            Rec.Status::Cancelled:
                StatusStyle := 'Unfavorable';
            Rec.Status::"In Progress":
                StatusStyle := 'AttentionAccent';
            else
                StatusStyle := 'Standard';
        end;
    end;

    local procedure CreateNewFollowUp(CurrentVisit: Record Visit; NextDate: Date)
    var
        NewFollowUp: Record Visit;
    begin
        NewFollowUp.Init();
        NewFollowUp."Visit No." := ''; // Auto-assigned by No. Series
        NewFollowUp."Patient No." := CurrentVisit."Patient No.";
        NewFollowUp."Patient Name" := CurrentVisit."Patient Name";
        NewFollowUp."Visit Type" := CurrentVisit."Visit Type";
        NewFollowUp.Department := CurrentVisit.Department;
        NewFollowUp."Doctor ID" := CurrentVisit."Doctor ID";
        NewFollowUp."Is Follow-up" := true;
        NewFollowUp."Original Visit No." := CurrentVisit."Original Visit No.";
        NewFollowUp."Original Diagnosis" := CurrentVisit.Diagnosis;
        NewFollowUp."Follow-up Date" := NextDate;
        NewFollowUp."Follow-up Reason" := 'Routine follow-up';
        NewFollowUp."Follow-up Status" := NewFollowUp."Follow-up Status"::Pending;
        NewFollowUp.Status := NewFollowUp.Status::Open;
        NewFollowUp.Insert(true);
    end;

    var
        FollowUpStatusStyle: Text;
        StatusStyle: Text;
}