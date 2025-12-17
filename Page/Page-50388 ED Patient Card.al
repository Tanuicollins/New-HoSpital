page 50388 "ED Patient Card"
{
    PageType = Card;
    ApplicationArea = All;
    UsageCategory = Documents;
    SourceTable = Visit;
    Caption = 'ED Patient Card';
    DelayedInsert = true;

    layout
    {
        area(Content)
        {
            group(PatientInformation)
            {
                Caption = 'Patient Information';

                field("Visit No."; Rec."Visit No.")
                {
                    ApplicationArea = All;
                    ToolTip = 'Unique visit identifier';
                    ShowMandatory = true;
                    Style = Strong;
                }
                field("Patient No."; Rec."Patient No.")
                {
                    ApplicationArea = All;
                    ToolTip = 'Patient number';
                    ShowMandatory = true;

                    trigger OnValidate()
                    begin
                        CurrPage.Update(true);
                    end;
                }
                field("Patient Name"; Rec."Patient Name")
                {
                    ApplicationArea = All;
                    ToolTip = 'Patient name';
                    Editable = false;
                }
                field("Patient Age"; Rec."Patient Age")
                {
                    ApplicationArea = All;
                    ToolTip = 'Patient age';
                    Editable = false;
                }
                field("Visit Type"; Rec."Visit Type")
                {
                    ApplicationArea = All;
                    ToolTip = 'Visit type';
                    Editable = false;
                }
                group(ArrivalInformation)
                {
                    Caption = 'Arrival Information';
                    field("Visit Date/Time"; Rec."Visit Date/Time")
                    {
                        ApplicationArea = All;
                        ToolTip = 'Hospital arrival time';
                        Editable = false;
                    }
                    field("ED Arrival Time"; Rec."ED Arrival Time")
                    {
                        ApplicationArea = All;
                        ToolTip = 'ED arrival time';
                        ShowMandatory = true;
                    }
                    field("Chief Complaint"; Rec."Chief Complaint")
                    {
                        ApplicationArea = All;
                        ToolTip = 'Chief complaint';
                        ShowMandatory = true;
                        MultiLine = true;
                    }
                    // field("Mode of Arrival"; Rec)
                    // {
                    //     ApplicationArea = All;
                    //     ToolTip = 'How patient arrived';
                    // }
                }
            }

            group(TriageAssessment)
            {
                Caption = 'Triage Assessment';
                Visible = Rec."Visit Type" = Rec."Visit Type"::Emergency;

                field("Triage Category"; Rec."Triage Category")
                {
                    ApplicationArea = All;
                    ToolTip = 'Triage category';
                    StyleExpr = TriageCategoryStyle;
                    ShowMandatory = true;
                }
                // field("Triage DateTime"; Rec."Triage DateTime")
                // {
                //     ApplicationArea = All;
                //     ToolTip = 'When triage was performed';
                // }
                field("Triage Nurse"; Rec."Triage Nurse")
                {
                    ApplicationArea = All;
                    ToolTip = 'Triage nurse';
                }
                field("Triage Notes"; Rec."Triage Notes")
                {
                    ApplicationArea = All;
                    ToolTip = 'Triage assessment notes';
                    MultiLine = true;
                }
            }

            group(EDLocation)
            {
                Caption = 'ED Location & Assignment';
                Visible = Rec."Visit Type" = Rec."Visit Type"::Emergency;

                field("ED Location"; Rec."ED Location")
                {
                    ApplicationArea = All;
                    ToolTip = 'Current ED location';
                }
                field("ED Bed"; Rec."ED Bed")
                {
                    ApplicationArea = All;
                    ToolTip = 'Assigned ED bed';
                }
                field("ED Physician"; Rec."ED Physician")
                {
                    ApplicationArea = All;
                    ToolTip = 'Assigned ED physician';
                }
                field("ED Nurse"; Rec."ED Nurse")
                {
                    ApplicationArea = All;
                    ToolTip = 'Primary ED nurse';
                }
                field("ED Status"; Rec."ED Status")
                {
                    ApplicationArea = All;
                    ToolTip = 'Current ED status';
                    StyleExpr = EDStatusStyle;
                }
                field("ED LOS"; Rec."ED LOS")
                {
                    ApplicationArea = All;
                    ToolTip = 'ED length of stay (minutes)';
                    Editable = false;
                    StyleExpr = LOSStyle;
                }
            }

            group(VitalSigns)
            {
                Caption = 'Vital Signs';
                Visible = Rec."Visit Type" = Rec."Visit Type"::Emergency;

                group(CurrentVitals)
                {
                    Caption = 'Current Vitals';
                    field("Heart Rate"; Rec."Heart Rate")
                    {
                        ApplicationArea = All;
                        ToolTip = 'Heart rate (bpm)';
                    }
                    field("Respiratory Rate"; Rec."Respiratory Rate")
                    {
                        ApplicationArea = All;
                        ToolTip = 'Respiratory rate (bpm)';
                    }
                    field("Blood Pressure Systolic"; Rec."Blood Pressure Systolic")
                    {
                        ApplicationArea = All;
                        ToolTip = 'BP systolic (mmHg)';
                    }
                    field("Blood Pressure Diastolic"; Rec."Blood Pressure Diastolic")
                    {
                        ApplicationArea = All;
                        ToolTip = 'BP diastolic (mmHg)';
                    }
                    field("Oxygen Saturation"; Rec."Oxygen Saturation")
                    {
                        ApplicationArea = All;
                        ToolTip = 'O2 saturation (%)';
                    }
                    field(Temperature; Rec.Temperature)
                    {
                        ApplicationArea = All;
                        ToolTip = 'Temperature (°C)';
                    }
                    // field("Pain Score"; Rec."Pain Score")
                    // {
                    //     ApplicationArea = All;
                    //     ToolTip = 'Pain score (0-10)';
                    // }
                }
            }

            group(ClinicalAssessment)
            {
                Caption = 'Clinical Assessment';
                Visible = Rec."Visit Type" = Rec."Visit Type"::Emergency;

                field("Primary Diagnosis"; Rec."Primary Diagnosis")
                {
                    ApplicationArea = All;
                    ToolTip = 'Primary diagnosis';
                }
                field("Clinical Notes"; Rec."Clinical Notes")
                {
                    ApplicationArea = All;
                    ToolTip = 'Clinical assessment notes';
                    MultiLine = true;
                }
                field("Allergies"; Rec.Allergies)
                {
                    ApplicationArea = All;
                    ToolTip = 'Patient allergies';
                    MultiLine = true;
                }
                // field("Current Medications"; Rec."Current Medications")
                // {
                //     ApplicationArea = All;
                //     ToolTip = 'Current medications';
                //     MultiLine = true;
                // }
                field("Medical History"; Rec."Medical History")
                {
                    ApplicationArea = All;
                    ToolTip = 'Relevant medical history';
                    MultiLine = true;
                }
            }

            group(Investigations)
            {
                Caption = 'Investigations & Orders';
                Visible = Rec."Visit Type" = Rec."Visit Type"::Emergency;

                field("Lab Orders"; Rec."Lab Orders")
                {
                    ApplicationArea = All;
                    ToolTip = 'Laboratory tests ordered';
                    MultiLine = true;
                }
                field("Imaging Orders"; Rec."Imaging Orders")
                {
                    ApplicationArea = All;
                    ToolTip = 'Imaging studies ordered';
                    MultiLine = true;
                }
                field("Consultation Orders"; Rec."Consultation Orders")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specialty consultations requested';
                    MultiLine = true;
                }
                field("Procedure Orders"; Rec."Procedure Orders")
                {
                    ApplicationArea = All;
                    ToolTip = 'Procedures ordered';
                    MultiLine = true;
                }
            }

            group(DispositionPlanning)
            {
                Caption = 'Disposition Planning';
                Visible = Rec."Visit Type" = Rec."Visit Type"::Emergency;

                field(Disposition; Rec.Disposition)
                {
                    ApplicationArea = All;
                    ToolTip = 'Planned disposition';
                    ShowMandatory = true;
                }
                field("Disposition Time"; Rec."Disposition Time")
                {
                    ApplicationArea = All;
                    ToolTip = 'When disposition was decided';
                }
                field("Disposition Notes"; Rec."Disposition Notes")
                {
                    ApplicationArea = All;
                    ToolTip = 'Disposition details and instructions';
                    MultiLine = true;
                }
                field("Admission Referral No."; Rec."Admission Referral No.")
                {
                    ApplicationArea = All;
                    ToolTip = 'Admission referral number';
                }
                field("Transfer Facility"; Rec."Transfer Facility")
                {
                    ApplicationArea = All;
                    ToolTip = 'Transfer facility name';
                    Visible = Rec.Disposition = Rec.Disposition::Transfer;
                }
                field("Follow-up Instructions"; Rec."Follow-up Instructions")
                {
                    ApplicationArea = All;
                    ToolTip = 'Discharge instructions';
                    MultiLine = true;
                    Visible = Rec.Disposition = Rec.Disposition::Discharge;
                }
            }

            group(DischargeInformation)
            {
                Caption = 'Discharge Information';
                Visible = (Rec."Visit Type" = Rec."Visit Type"::Emergency) and (Rec."ED Status" = Rec."ED Status"::Discharged);

                field("ED Discharge Time"; Rec."ED Discharge Time")
                {
                    ApplicationArea = All;
                    ToolTip = 'ED discharge time';
                    Editable = false;
                }
                field("Discharge Condition"; Rec."Discharge Condition")
                {
                    ApplicationArea = All;
                    ToolTip = 'Condition at discharge';
                }
                field("Discharge Diagnosis"; Rec."Discharge Diagnosis")
                {
                    ApplicationArea = All;
                    ToolTip = 'Final diagnosis at discharge';
                }
                field("Discharge Medications"; Rec."Discharge Medications")
                {
                    ApplicationArea = All;
                    ToolTip = 'Medications prescribed at discharge';
                    MultiLine = true;
                }
            }
        }

        area(FactBoxes)
        {
            //     part(PatientDetails; "ED Patient Details FactBox")
            //     {
            //         ApplicationArea = All;
            //         Caption = 'Patient Details';
            //         SubPageLink = "No." = field("Patient No.");
            //     }
            //     part(VitalSignsHistory; "ED Vital Signs History")
            //     {
            //         ApplicationArea = All;
            //         Caption = 'Vital Signs History';
            //         SubPageLink = "Visit No." = field("Visit No.");
            //     }
            //     part(EDOrders; "ED Orders FactBox")
            //     {
            //         ApplicationArea = All;
            //         Caption = 'Active Orders';
            //         SubPageLink = "Visit No." = field("Visit No.");
            //     }
        }
    }

    actions
    {
        area(Processing)
        {
            group(EDWorkflow)
            {
                Caption = 'ED Workflow';
                Image = Workflow;

                action(StartTriage)
                {
                    ApplicationArea = All;
                    Caption = 'Start Triage';
                    Image = Checklist;
                    Promoted = true;
                    PromotedCategory = Process;
                    PromotedIsBig = true;
                    ToolTip = 'Start triage assessment';
                    Enabled = Rec."Triage Category" = Rec."Triage Category"::" ";

                    // trigger OnAction()
                    // begin
                    //     if Confirm('Start triage assessment for this patient?', true) then begin
                    //         Rec."Triage DateTime" := CurrentDateTime;
                    //         Rec."Triage Nurse" := UserId;
                    //         Rec.Modify(true);
                    //         Message('Triage assessment started for patient %1.', Rec."Patient Name");
                    //     end;
                    // end;
                }

                action(AssignEDBed)
                {
                    ApplicationArea = All;
                    Caption = 'Assign ED Bed';
                    Image = Assign;
                    Promoted = true;
                    PromotedCategory = Process;
                    ToolTip = 'Assign patient to ED bed';
                    Enabled = Rec."ED Bed" = '';

                    // trigger OnAction()
                    // var
                    //     EDBed: Code[20];
                    // begin
                    //     if InputBox('Assign ED Bed', 'Enter ED Bed Number:', EDBed) then begin
                    //         Rec."ED Bed" := EDBed;
                    //         Rec."ED Status" := Rec."ED Status"::"In ED";
                    //         Rec.Modify(true);
                    //         Message('Patient assigned to ED bed %1.', EDBed);
                    //     end;
                    // end;
                }

                action(UpdateVitals)
                {
                    ApplicationArea = All;
                    Caption = 'Update Vital Signs';
                    Image = VitalSigns;
                    Promoted = true;
                    PromotedCategory = Process;
                    ToolTip = 'Record new vital signs';

                    // trigger OnAction()
                    // var
                    //     VitalSigns: Record "Vital Signs";
                    // begin
                    //     // Create new vital signs record
                    //     VitalSigns.Init();
                    //     VitalSigns."Visit No." := Rec."Visit No.";
                    //     VitalSigns."Patient No." := Rec."Patient No.";
                    //     VitalSigns."Recorded DateTime" := CurrentDateTime;
                    //     VitalSigns."Recorded By" := UserId;
                    //     VitalSigns.Insert(true);

                    //     Page.Run(Page::"Vital Signs Card", VitalSigns);
                    //     Message('Vital signs recording started.');
                    // end;
                }

                action(OrderTests)
                {
                    ApplicationArea = All;
                    Caption = 'Order Tests';
                    Image = Test;
                    Promoted = true;
                    PromotedCategory = Process;
                    ToolTip = 'Order laboratory tests and imaging';

                    trigger OnAction()
                    begin
                        // Page.Run(Page::"ED Order Entry");
                        Message('Test ordering interface would open.');
                    end;
                }

                action(CompleteDisposition)
                {
                    ApplicationArea = All;
                    Caption = 'Complete Disposition';
                    Image = Complete;
                    Promoted = true;
                    PromotedCategory = Process;
                    PromotedIsBig = true;
                    ToolTip = 'Complete patient disposition';
                    Enabled = Rec.Disposition <> Rec.Disposition::" ";

                    trigger OnAction()
                    begin
                        case Rec.Disposition of
                            Rec.Disposition::Admit:
                                begin
                                    if Confirm('Admit patient to hospital?', true) then
                                        CompleteAdmission();
                                end;
                            Rec.Disposition::Discharge:
                                begin
                                    if Confirm('Discharge patient from ED?', true) then
                                        CompleteDischarge();
                                end;
                            Rec.Disposition::Transfer:
                                begin
                                    if Confirm('Transfer patient to another facility?', true) then
                                        CompleteTransfer();
                                end;
                            Rec.Disposition::Observation:
                                begin
                                    if Confirm('Send patient to observation unit?', true) then
                                        CompleteObservation();
                                end;
                        end;
                    end;
                }
            }

            action(MarkAsSeen)
            {
                ApplicationArea = All;
                Caption = 'Mark as Seen by Physician';
                Image = Approved;
                Promoted = true;
                PromotedCategory = Process;
                ToolTip = 'Mark patient as seen by ED physician';
                Enabled = Rec."ED Physician" = '';

                trigger OnAction()
                begin
                    Rec."ED Physician" := UserId;
                    Rec.Modify(true);
                    Message('Patient marked as seen by physician.');
                end;
            }

            action(CreateAdmissionReferral)
            {
                ApplicationArea = All;
                Caption = 'Create Admission Referral';
                Image = Transfer;
                Promoted = true;
                PromotedCategory = Process;
                ToolTip = 'Create admission referral for this patient';
                Enabled = Rec.Disposition = Rec.Disposition::Admit;

                trigger OnAction()
                var
                    AdmissionReferral: Record "Admission Referral";
                begin
                    AdmissionReferral.Init();
                    AdmissionReferral."Visit No." := Rec."Visit No.";
                    AdmissionReferral."Patient No." := Rec."Patient No.";
                    AdmissionReferral."Patient Name" := Rec."Patient Name";
                    AdmissionReferral."Reason for Admission" := Rec."Primary Diagnosis";
                    AdmissionReferral.Insert(true);

                    Rec."Admission Referral No." := AdmissionReferral."Admission Referral No.";
                    Rec.Modify(true);

                    Page.Run(Page::"Admission Referral Card", AdmissionReferral);
                    Message('Admission referral created: %1', AdmissionReferral."Admission Referral No.");
                end;
            }

            action(PrintEDRecord)
            {
                ApplicationArea = All;
                Caption = 'Print ED Record';
                Image = Print;
                Promoted = true;
                PromotedCategory = Report;
                ToolTip = 'Print ED patient record';

                trigger OnAction()
                begin
                    // Report.Run(Report::"ED Patient Record", true, false, Rec);
                    Message('ED patient record would be printed.');
                end;
            }
        }

        area(Navigation)
        {
            action(OpenTriageAssessment)
            {
                ApplicationArea = All;
                Caption = 'Triage Assessment';
                Image = Checklist;
                Promoted = true;
                PromotedCategory = Process;
                ToolTip = 'Open detailed triage assessment';
                RunObject = page "ED Triage List";
                RunPageLink = "Visit No." = field("Visit No.");
            }

            action(OpenPatientChart)
            {
                ApplicationArea = All;
                Caption = 'Patient Chart';
                Image = ContactPerson;
                Promoted = true;
                PromotedCategory = Process;
                ToolTip = 'Open complete patient medical record';
                RunObject = page "Patient Card";
                RunPageLink = "No." = field("Patient No.");
            }

            action(ViewLabResults)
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

            action(ViewImagingResults)
            {
                ApplicationArea = All;
                Caption = 'Imaging Results';
                Image = Picture;
                Promoted = true;
                PromotedCategory = Process;
                ToolTip = 'View imaging study results';
                // RunObject = page "Imaging Results List";
                // RunPageLink = "Patient No." = field("Patient No.");

                trigger OnAction()
                begin
                    Message('Imaging results would open for patient %1.', Rec."Patient Name");
                end;
            }
        }
    }

    trigger OnAfterGetRecord()
    begin
        UpdateCalculations();
        SetStyle();
    end;

    trigger OnNewRecord(BelowxRec: Boolean)
    begin
        Rec."Visit Type" := Rec."Visit Type"::Emergency;
        Rec."Visit Date/Time" := CurrentDateTime;
        Rec."ED Arrival Time" := CurrentDateTime;
        Rec."ED Status" := Rec."ED Status"::"In ED";
    end;

    trigger OnOpenPage()
    begin
        UpdateCalculations();
        SetStyle();
    end;

    local procedure UpdateCalculations()
    begin
        // Calculate ED LOS
        if Rec."ED Arrival Time" <> 0DT then
            Rec."ED LOS" := Round((CurrentDateTime - Rec."ED Arrival Time") / 60000, 1)
        else
            Rec."ED LOS" := 0;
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
            Rec."Triage Category"::"Non-Urgent":
                TriageCategoryStyle := 'Favorable';
            else
                TriageCategoryStyle := 'Standard';
        end;

        // Set ED status style
        case Rec."ED Status" of
            Rec."ED Status"::"In ED":
                EDStatusStyle := 'AttentionAccent';
            Rec."ED Status"::Discharged:
                EDStatusStyle := 'Favorable';
            Rec."ED Status"::Admitted:
                EDStatusStyle := 'Standard';
            Rec."ED Status"::Transferred:
                EDStatusStyle := 'Subordinate';
            else
                EDStatusStyle := 'Standard';
        end;

        // Set LOS style
        if Rec."ED LOS" > 240 then
            LOSStyle := 'Unfavorable'
        else if Rec."ED LOS" > 120 then
            LOSStyle := 'Attention'
        else
            LOSStyle := 'Favorable';
    end;

    local procedure CompleteAdmission()
    begin
        Rec."ED Status" := Rec."ED Status"::Admitted;
        Rec."ED Discharge Time" := CurrentDateTime;
        Rec.Modify(true);
        Message('Patient admitted to hospital.');
    end;

    local procedure CompleteDischarge()
    begin
        Rec."ED Status" := Rec."ED Status"::Discharged;
        Rec."ED Discharge Time" := CurrentDateTime;
        Rec.Modify(true);
        Message('Patient discharged from ED.');
    end;

    local procedure CompleteTransfer()
    begin
        Rec."ED Status" := Rec."ED Status"::Transferred;
        Rec."ED Discharge Time" := CurrentDateTime;
        Rec.Modify(true);
        Message('Patient transferred to another facility.');
    end;

    local procedure CompleteObservation()
    begin
        Rec."ED Status" := Rec."ED Status"::Admitted; // Or create Observation status
        Rec.Modify(true);
        Message('Patient sent to observation unit.');
    end;

    var
        TriageCategoryStyle: Text;
        EDStatusStyle: Text;
        LOSStyle: Text;
}