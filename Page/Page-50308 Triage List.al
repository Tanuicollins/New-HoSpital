page 50308 "Triage List"
{
    PageType = List;
    ApplicationArea = All;
    UsageCategory = Lists;
    SourceTable = "Triage Header";
    Caption = 'Triage Queue';
    CardPageId = "Triage Card";
    Editable = false;
    InsertAllowed = false;
    ModifyAllowed = false;
    DeleteAllowed = false;

    layout
    {
        area(Content)
        {
            repeater(TriageQueue)
            {
                field("Triage No."; Rec."Triage No.")
                {
                    ApplicationArea = All;
                    ToolTip = 'Triage reference number.';
                }
                field("Patient No."; Rec."Patient No.")
                {
                    ApplicationArea = All;
                    ToolTip = 'Patient identification number.';
                }
                field("Patient Name"; Rec."Patient Name")
                {
                    ApplicationArea = All;
                    ToolTip = 'Name of patient.';
                }
                field("Triage Priority"; Rec."Triage Priority")
                {
                    ApplicationArea = All;
                    ToolTip = 'Emergency priority level (Red/Yellow/Green).';
                    StyleExpr = PriorityStyle;
                }
                field("Triage Status"; Rec."Triage Status")
                {
                    ApplicationArea = All;
                    ToolTip = 'Current triage status.';
                }
                field("Arrival Time"; Rec."Arrival Time")
                {
                    ApplicationArea = All;
                    ToolTip = 'Time patient arrived for triage.';
                }
                field("Waiting Time"; Rec."Waiting Time")
                {
                    ApplicationArea = All;
                    ToolTip = 'Time spent waiting for triage.';
                    DecimalPlaces = 0;
                }
                field("Chief Complaint"; Rec."Chief Complaint")
                {
                    ApplicationArea = All;
                    ToolTip = 'Main reason for visit.';
                }
                field("Triage Nurse"; Rec."Triage Nurse")
                {
                    ApplicationArea = All;
                    ToolTip = 'Nurse assigned to triage.';
                }
                field("Vital Signs Taken"; Rec."Vital Signs Taken")
                {
                    ApplicationArea = All;
                    ToolTip = 'Whether vital signs have been recorded.';
                }
            }
        }
    }

    actions
    {
        area(Processing)
        {
            group(TriageActions)
            {
                Caption = 'Triage Actions';
                Image = Emergency;

                action(NewTriage)
                {
                    ApplicationArea = All;
                    Caption = 'New Triage';
                    Image = NewCustomer;
                    Promoted = true;
                    PromotedCategory = New;
                    PromotedIsBig = true;
                    ToolTip = 'Start new triage assessment.';

                    trigger OnAction()
                    var
                        TriageHeader: Record "Triage Header";
                    begin
                        TriageHeader.Init();
                        TriageHeader."Triage No." := GetNextTriageNo();
                        TriageHeader."Arrival Time" := CurrentDateTime;
                        TriageHeader."Triage Status" := TriageHeader."Triage Status"::"Waiting Triage";
                        Page.Run(Page::"Triage Card", TriageHeader);
                    end;
                }

                action(PerformTriage)
                {
                    ApplicationArea = All;
                    Caption = 'Perform Triage';
                    Image = Checklist;
                    Promoted = true;
                    PromotedCategory = Process;
                    ToolTip = 'Perform triage assessment on selected patient.';

                    trigger OnAction()
                    begin
                        PerformTriageAssessment();
                    end;
                }

                action(QuickTriage)
                {
                    ApplicationArea = All;
                    Caption = 'Quick Triage';
                    Image = Emergency;
                    Promoted = true;
                    PromotedCategory = Process;
                    ToolTip = 'Quick emergency triage for critical patients.';

                    trigger OnAction()
                    begin
                        OpenQuickTriage();
                    end;
                }
            }

            group(ClinicalActions)
            {
                Caption = 'Clinical';
                Image = Medical;

                action(RecordVitalSign)
                {
                    ApplicationArea = All;
                    Caption = 'Record Vital Signs';
                    Image = Heart;
                    ToolTip = 'Record patient vital signs.';

                    trigger OnAction()
                    begin
                        RecordVitalSigns();
                    end;
                }

                action(AllergyScreening)
                {
                    ApplicationArea = All;
                    Caption = 'Allergy Screening';
                    Image = Allergy;
                    ToolTip = 'Perform allergy screening.';

                    trigger OnAction()
                    begin
                        PerformAllergyScreening();
                    end;
                }
            }

            group(DispositionActions)
            {
                Caption = 'Disposition';
                Image = Directions;

                action(SendToEmergency)
                {
                    ApplicationArea = All;
                    Caption = 'Send to Emergency';
                    Image = Emergency;
                    ToolTip = 'Send patient to emergency department.';

                    trigger OnAction()
                    begin
                        SendToEmergencyDepartment();
                    end;
                }

                action(SendTooOPDepartment)
                {
                    ApplicationArea = All;
                    Caption = 'Send to OPD';
                    Image = Customer;
                    ToolTip = 'Send patient to outpatient department.';

                    trigger OnAction()
                    begin
                        SendToOPD();
                    end;
                }

                action(AdmitToWard)
                {
                    ApplicationArea = All;
                    Caption = 'Admit to Ward';
                    Image = Hospital;
                    ToolTip = 'Admit patient directly to ward.';

                    trigger OnAction()
                    begin
                        InitiateDirectAdmission();
                    end;
                }

                action(DischargeHome)
                {
                    ApplicationArea = All;
                    Caption = 'Discharge Home';
                    Image = Exit;
                    ToolTip = 'Discharge patient with advice.';

                    trigger OnAction()
                    begin
                        DischargeWithAdvice();
                    end;
                }
            }
        }
    }

    views
    {
        view(WaitingTriage)
        {
            Caption = 'Waiting Triage';
            Filters = where("Triage Status" = const("Waiting Triage"));
        }
        view(InProgressTriage)
        {
            Caption = 'Triage in Progress';
            Filters = where("Triage Status" = const("In Progress"));
        }
        view(CompletedTriage)
        {
            Caption = 'Completed Triage';
            Filters = where("Triage Status" = const(Completed));
        }
        view(RedPriority)
        {
            Caption = 'Red (Critical)';
            Filters = where("Triage Priority" = const(Red));
        }
        view(YellowPriority)
        {
            Caption = 'Yellow (Urgent)';
            Filters = where("Triage Priority" = const(Yellow));
        }
        view(GreenPriority)
        {
            Caption = 'Green (Non-Urgent)';
            Filters = where("Triage Priority" = const(Green));
        }
    }

    trigger OnOpenPage()
    begin
        SetDefaultView();
    end;

    trigger OnAfterGetCurrRecord()
    begin
        CalculateWaitingTime();
        SetStyleExpressions();
    end;

    local procedure SetDefaultView()
    begin
        // Show patients waiting for triage by default
        Rec.SetRange("Triage Status", Rec."Triage Status"::"Waiting Triage");
        Rec.SetCurrentKey("Arrival Time");
        Rec.Ascending(true); // Oldest first
    end;

    local procedure CalculateWaitingTime()
    begin
        if Rec."Arrival Time" <> 0DT then
            Rec."Waiting Time" := (CurrentDateTime - Rec."Arrival Time") / 60000; // Minutes
    end;

    local procedure SetStyleExpressions()
    begin
        PriorityStyle := '';
        case Rec."Triage Priority" of
            Rec."Triage Priority"::Red:
                PriorityStyle := 'StrongAccent';
            Rec."Triage Priority"::Yellow:
                PriorityStyle := 'Attention';
            Rec."Triage Priority"::Green:
                PriorityStyle := 'Favorable';
        end;
    end;

    local procedure GetNextTriageNo(): Code[20]
    var
        NoSeriesManagement: Codeunit NoSeriesManagement;
    begin
        exit(NoSeriesManagement.GetNextNo('TRIAGE', Today, true));
    end;

    local procedure PerformTriageAssessment()
    begin
        if Rec."Triage Status" = Rec."Triage Status"::"Waiting Triage" then begin
            Rec."Triage Status" := Rec."Triage Status"::"In Progress";
            Rec."Triage Nurse" := UserId;
            Rec.Modify();
            Page.Run(Page::"Triage Card", Rec);
        end;
    end;

    local procedure OpenQuickTriage()
    var
    // QuickTriage: Page "Quick Triage";
    begin
        // QuickTriage.SetPatient(Rec."Patient No.");
        // QuickTriage.RunModal();
    end;

    local procedure RecordVitalSigns()
    var
    // VitalSigns: Page "Vital Signs Entry";
    begin
        // VitalSigns.SetPatient(Rec."Patient No.");
        // VitalSigns.RunModal();
    end;

    local procedure PerformAllergyScreening()
    var
    // AllergyScreening: Page "Allergy Screening";
    begin
        // AllergyScreening.SetPatient(Rec."Patient No.");
        // AllergyScreening.RunModal();
    end;

    local procedure SendToEmergencyDepartment()
    begin
        Rec."Disposition" := Rec."Disposition"::"Emergency Department";
        Rec."Triage Status" := Rec."Triage Status"::Completed;
        Rec.Modify();
        CreateEmergencyEncounter();
    end;

    local procedure SendToOPD()
    begin
        Rec."Disposition" := Rec."Disposition"::"OPD Clinic";
        Rec."Triage Status" := Rec."Triage Status"::Completed;
        Rec.Modify();
        CreateOPDAppointment();
    end;

    local procedure InitiateDirectAdmission()
    begin
        Rec."Disposition" := Rec."Disposition"::"Direct Admission";
        Rec."Triage Status" := Rec."Triage Status"::Completed;
        Rec.Modify();
        CreateAdmissionFromTriage();
    end;

    local procedure DischargeWithAdvice()
    begin
        Rec."Disposition" := Rec."Disposition"::"Discharge Home";
        Rec."Triage Status" := Rec."Triage Status"::Completed;
        Rec.Modify();
        CreateDischargeAdvice();
    end;

    local procedure CreateEmergencyEncounter()
    var

    begin

    end;

    local procedure CreateOPDAppointment()
    var

    begin

    end;

    local procedure CreateAdmissionFromTriage()
    var
    // AdmissionHeader: Record "Admission Header";
    begin

    end;

    local procedure CreateDischargeAdvice()
    var
    // DischargeAdvice: Record "Discharge Advice";
    begin

    end;

    var

        PriorityStyle: Text;
}