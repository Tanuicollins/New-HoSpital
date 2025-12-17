page 50368 "ED Triage Card"
{
    PageType = Card;
    ApplicationArea = All;
    UsageCategory = Documents;
    SourceTable = "ED Triage";
    Caption = 'ED Triage Assessment';
    DelayedInsert = true;

    layout
    {
        area(Content)
        {
            group(General)
            {
                Caption = 'General Information';

                field("Triage No."; Rec."Triage No.")
                {
                    ApplicationArea = All;
                    ToolTip = 'Triage number';
                    ShowMandatory = true;
                }
                field("Visit No."; Rec."Visit No.")
                {
                    ApplicationArea = All;
                    ToolTip = 'Related visit number';
                    ShowMandatory = true;

                    trigger OnValidate()
                    var
                        Visit: Record Visit;
                    begin
                        if Visit.Get(Rec."Visit No.") then begin
                            Rec."Patient No." := Visit."Patient No.";
                            Rec."Patient Name" := Visit."Patient Name";
                            Rec.Allergies := Visit.Allergies;
                        end;
                    end;
                }
                field("Patient No."; Rec."Patient No.")
                {
                    ApplicationArea = All;
                    ToolTip = 'Patient number';
                    Editable = false;
                }
                field("Patient Name"; Rec."Patient Name")
                {
                    ApplicationArea = All;
                    ToolTip = 'Patient name';
                    Editable = false;
                }
                field("Chief Complaint"; Rec."Chief Complaint")
                {
                    ApplicationArea = All;
                    ToolTip = 'Chief complaint';
                    ShowMandatory = true;
                }
                field("Triage Nurse ID"; Rec."Triage Nurse ID")
                {
                    ApplicationArea = All;
                    ToolTip = 'Triage nurse';
                    Editable = false;
                }
                field("Triage Nurse Name"; Rec."Triage Nurse Name")
                {
                    ApplicationArea = All;
                    ToolTip = 'Triage nurse name';
                    Editable = false;
                }
            }

            group(Assessment)
            {
                Caption = ' Assessment';


                field("Airway"; Rec."Airway")
                {
                    ApplicationArea = All;
                    ToolTip = 'Airway status';
                    ShowMandatory = true;
                }




                field("Breathing"; Rec."Breathing")
                {
                    ApplicationArea = All;
                    ToolTip = 'Breathing status';
                    ShowMandatory = true;
                }
                field("Respiratory Rate"; Rec."Respiratory Rate")
                {
                    ApplicationArea = All;
                    ToolTip = 'Respiratory rate (breaths per minute)';
                }
                field("Oxygen Saturation"; Rec."Oxygen Saturation")
                {
                    ApplicationArea = All;
                    ToolTip = 'Oxygen saturation (%)';
                }




                field("Circulation"; Rec."Circulation")
                {
                    ApplicationArea = All;
                    ToolTip = 'Circulation status';
                    ShowMandatory = true;
                }
                field("Heart Rate"; Rec."Heart Rate")
                {
                    ApplicationArea = All;
                    ToolTip = 'Heart rate (beats per minute)';
                }
                field("Blood Pressure Systolic"; Rec."Blood Pressure Systolic")
                {
                    ApplicationArea = All;
                    ToolTip = 'Blood pressure systolic (mmHg)';
                }
                field("Blood Pressure Diastolic"; Rec."Blood Pressure Diastolic")
                {
                    ApplicationArea = All;
                    ToolTip = 'Blood pressure diastolic (mmHg)';
                }

                field("GCS Score"; Rec."GCS Score")
                {
                    ApplicationArea = All;
                    ToolTip = 'Glasgow Coma Scale (3-15)';
                }
                field("Pain Score"; Rec."Pain Score")
                {
                    ApplicationArea = All;
                    ToolTip = 'Pain score (0-10)';
                }



                field("Temperature"; Rec."Temperature")
                {
                    ApplicationArea = All;
                    ToolTip = 'Temperature (°C)';
                }
                field("Mechanism of Injury"; Rec."Mechanism of Injury")
                {
                    ApplicationArea = All;
                    ToolTip = 'Mechanism of injury';
                }
                field("Trauma Alert"; Rec."Trauma Alert")
                {
                    ApplicationArea = All;
                    ToolTip = 'Trauma alert activated';
                }

            }

            group(TriageResults)
            {
                Caption = 'Triage Results';

                field("Triage Score"; Rec."Triage Score")
                {
                    ApplicationArea = All;
                    ToolTip = 'Calculated triage score (1-5)';
                    Editable = false;
                    Style = Strong;
                }
                field("Triage Category"; Rec."Triage Category")
                {
                    ApplicationArea = All;
                    ToolTip = 'Triage category based on score';
                    Editable = false;
                    StyleExpr = TriageCategoryStyle;
                }
                field("Wait Time"; Rec."Wait Time")
                {
                    ApplicationArea = All;
                    ToolTip = 'Current wait time in minutes';
                    Editable = false;
                    StyleExpr = WaitTimeStyle;
                }
            }

            group(PatientHistory)
            {
                Caption = 'Patient History';

                field(Allergies; Rec.Allergies)
                {
                    ApplicationArea = All;
                    ToolTip = 'Patient allergies';
                    MultiLine = true;
                }
                field("Current Medications"; Rec."Current Medications")
                {
                    ApplicationArea = All;
                    ToolTip = 'Current medications';
                    MultiLine = true;
                }
                field("Medical History"; Rec."Medical History")
                {
                    ApplicationArea = All;
                    ToolTip = 'Relevant medical history';
                    MultiLine = true;
                }
            }

            group(InfectionControl)
            {
                Caption = 'Infection Control';

                field("Infectious Precautions"; Rec."Infectious Precautions")
                {
                    ApplicationArea = All;
                    ToolTip = 'Infectious precautions required';
                }
                field("Isolation Required"; Rec."Isolation Required")
                {
                    ApplicationArea = All;
                    ToolTip = 'Isolation required';
                }
                field("Isolation Type"; Rec."Isolation Type")
                {
                    ApplicationArea = All;
                    ToolTip = 'Type of isolation';
                    Visible = Rec."Isolation Required";
                }
            }

            group(Disposition1)
            {
                Caption = 'Disposition & Assignment';

                field("Assigned Area"; Rec."Assigned Area")
                {
                    ApplicationArea = All;
                    ToolTip = 'Assigned ED area';

                    trigger OnValidate()
                    var
                        EDArea: Record "ED Area";
                    begin
                        if EDArea.Get(Rec."Assigned Area") then
                            Rec."Assigned Area Name" := EDArea.Name
                        else
                            Rec."Assigned Area Name" := '';
                    end;
                }
                field("Assigned Area Name"; Rec."Assigned Area Name")
                {
                    ApplicationArea = All;
                    ToolTip = 'Assigned area name';
                    Editable = false;
                }
                field(Disposition; Rec.Disposition)
                {
                    ApplicationArea = All;
                    ToolTip = 'Patient disposition';
                }
                field("Disposition Notes"; Rec."Disposition Notes")
                {
                    ApplicationArea = All;
                    ToolTip = 'Disposition notes';
                    MultiLine = true;
                }
            }

            group(ClinicalNotes)
            {
                Caption = 'Clinical Notes';

                field("Triage Notes"; Rec."Triage Notes")
                {
                    ApplicationArea = All;
                    ToolTip = 'Triage assessment notes';
                    MultiLine = true;
                }
                field("Initial Assessment"; Rec."Initial Assessment")
                {
                    ApplicationArea = All;
                    ToolTip = 'Initial clinical assessment';
                    MultiLine = true;
                }
            }

            group(Reassessment)
            {
                Caption = 'Re-assessment';

                field("Re-triage Required"; Rec."Re-triage Required")
                {
                    ApplicationArea = All;
                    ToolTip = 'Re-triage assessment required';
                }
                field("Re-triage Time"; Rec."Re-triage Time")
                {
                    ApplicationArea = All;
                    ToolTip = 'Scheduled re-triage time';
                    Visible = Rec."Re-triage Required";
                }
            }
        }
    }

    actions
    {
        area(Processing)
        {
            action(CalculateTriageScore)
            {
                ApplicationArea = All;
                Caption = 'Calculate Triage Score';
                Image = Calculate;
                Promoted = true;
                PromotedCategory = Process;
                PromotedIsBig = true;
                ToolTip = 'Calculate triage score based on ABCDE assessment';

                // trigger OnAction()
                // begin
                //     Rec.CalculateTriageScore();
                //     CurrPage.Update();
                //     Message('Triage score calculated: %1 (%2)', Rec."Triage Score", Rec."Triage Category");
                // end;
            }

            action(AssignToArea)
            {
                ApplicationArea = All;
                Caption = 'Assign to ED Area';
                Image = Assign;
                Promoted = true;
                PromotedCategory = Process;
                ToolTip = 'Assign patient to ED treatment area';

                // trigger OnAction()
                // var
                //     EDArea: Record "ED Area";
                // begin
                //     if Page.RunModal(Page::"ED Area List", EDArea) = Action::LookupOK then begin
                //         Rec."Assigned Area" := EDArea.Code;
                //         Rec."Assigned Area Name" := EDArea.Name;
                //         Rec.Modify(true);
                //         Message('Patient assigned to %1.', EDArea.Name);
                //     end;
                // end;
            }

            action(CompleteTriage)
            {
                ApplicationArea = All;
                Caption = 'Complete Triage';
                Image = Complete;
                Promoted = true;
                PromotedCategory = Process;
                ToolTip = 'Mark triage assessment as completed';

                trigger OnAction()
                begin
                    if Confirm('Complete this triage assessment?', true) then begin
                        Rec.Status := Rec.Status::Completed;
                        Rec.Modify(true);
                        Message('Triage assessment completed.');
                    end;
                end;
            }

            action(PrintTriageForm)
            {
                ApplicationArea = All;
                Caption = 'Print Triage Form';
                Image = Print;
                Promoted = true;
                PromotedCategory = Report;
                ToolTip = 'Print triage assessment form';

                trigger OnAction()
                begin
                    // Report.Run(Report::"ED Triage Form", true, false, Rec);
                    Message('Triage assessment form would be printed.');
                end;
            }

            action(CreateReTriage)
            {
                ApplicationArea = All;
                Caption = 'Create Re-triage';
                Image = Refresh;
                Promoted = true;
                PromotedCategory = Process;
                ToolTip = 'Create follow-up triage assessment';
                Enabled = Rec.Status = Rec.Status::Active;

                trigger OnAction()
                var
                    NewTriage: Record "ED Triage";
                begin
                    NewTriage.Init();
                    NewTriage."Visit No." := Rec."Visit No.";
                    NewTriage."Patient No." := Rec."Patient No.";
                    NewTriage."Patient Name" := Rec."Patient Name";
                    NewTriage."Chief Complaint" := Rec."Chief Complaint";
                    NewTriage.Allergies := Rec.Allergies;
                    NewTriage."Current Medications" := Rec."Current Medications";
                    NewTriage."Medical History" := Rec."Medical History";
                    NewTriage.Insert(true);

                    Rec."Re-triage Required" := false;
                    Rec.Modify(true);

                    Page.Run(Page::"ED Triage Card", NewTriage);
                    Message('New triage assessment created for follow-up.');
                end;
            }
        }

        area(Navigation)
        {
            action(OpenVisitCard)
            {
                ApplicationArea = All;
                Caption = 'Open Visit';
                Image = Document;
                Promoted = true;
                PromotedCategory = Process;
                ToolTip = 'Open related visit card';
                RunObject = page "Visit Card";
                RunPageLink = "Visit No." = field("Visit No.");
            }

            action(OpenPatientCard)
            {
                ApplicationArea = All;
                Caption = 'Patient Details';
                Image = ContactPerson;
                Promoted = true;
                PromotedCategory = Process;
                ToolTip = 'Open patient card';
                RunObject = page "Patient Card";
                RunPageLink = "No." = field("Patient No.");
            }

            action(ViewEDAreas)
            {
                ApplicationArea = All;
                Caption = 'ED Areas';
                Image = List;
                Promoted = true;
                PromotedCategory = Process;
                ToolTip = 'View ED treatment areas';
                // RunObject = page "ED Area List";
            }
        }
    }

    trigger OnAfterGetRecord()
    begin
        SetStyle();
    end;

    local procedure SetStyle()
    begin
        // Set triage category style
        case Rec."Triage Category" of
            Rec."Triage Category"::Resuscitation:
                TriageCategoryStyle := 'StrongAccent';
            Rec."Triage Category"::Emergency:
                TriageCategoryStyle := 'Unfavorable';
            Rec."Triage Category"::Urgent:
                TriageCategoryStyle := 'Attention';
            Rec."Triage Category"::"Semi-Urgent":
                TriageCategoryStyle := 'Ambiguous';
            else
                TriageCategoryStyle := 'Favorable';
        end;

        // Set wait time style
        if Rec."Wait Time" > 120 then
            WaitTimeStyle := 'Unfavorable'
        else if Rec."Wait Time" > 60 then
            WaitTimeStyle := 'Attention'
        else
            WaitTimeStyle := 'Favorable';
    end;

    var
        TriageCategoryStyle: Text;
        WaitTimeStyle: Text;
}