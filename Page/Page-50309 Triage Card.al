page 50309 "Triage Card"
{
    PageType = Card;
    ApplicationArea = All;
    UsageCategory = Documents;
    SourceTable = "Triage Header";
    Caption = 'Triage Assessment';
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
                    ToolTip = 'Unique triage identifier.';
                    Editable = false;
                }
                field("Patient No."; Rec."Patient No.")
                {
                    ApplicationArea = All;
                    ToolTip = 'Patient identification number.';
                    ShowMandatory = true;

                    trigger OnValidate()
                    begin
                        UpdatePatientInfo();
                    end;
                }
                field("Patient Name"; Rec."Patient Name")
                {
                    ApplicationArea = All;
                    ToolTip = 'Name of the patient.';
                    Editable = false;
                }
                field("Arrival Time"; Rec."Arrival Time")
                {
                    ApplicationArea = All;
                    ToolTip = 'Time patient arrived for triage.';
                    Editable = false;
                }
                field("Triage Nurse"; Rec."Triage Nurse")
                {
                    ApplicationArea = All;
                    ToolTip = 'Nurse performing the triage assessment.';
                    Editable = false;
                }
                field("Triage Status"; Rec."Triage Status")
                {
                    ApplicationArea = All;
                    ToolTip = 'Current status of triage assessment.';
                    Editable = false;
                }
            }

            group(PriorityAssessment)
            {
                Caption = 'Priority Assessment';


                field("Triage Priority"; Rec."Triage Priority")
                {
                    ApplicationArea = All;
                    ToolTip = 'Triage priority based on ABCDE assessment.';
                    ShowMandatory = true;
                    Importance = Promoted;

                    trigger OnValidate()
                    begin
                        UpdatePriorityStyle();
                    end;
                }
                field("Airway"; Rec."Airway")
                {
                    ApplicationArea = All;
                    ToolTip = 'Airway status assessment.';
                    Importance = Additional;
                }
                field("Breathing"; Rec."Breathing")
                {
                    ApplicationArea = All;
                    ToolTip = 'Breathing status assessment.';
                    Importance = Additional;
                }
                field("Circulation"; Rec."Circulation")
                {
                    ApplicationArea = All;
                    ToolTip = 'Circulation status assessment.';
                    Importance = Additional;
                }


                group(VitalSigns)
                {
                    Caption = 'Vital Signs';
                    field("Vital Signs Taken"; Rec."Vital Signs Taken")
                    {
                        ApplicationArea = All;
                        ToolTip = 'Indicates if vital signs have been recorded.';

                        trigger OnValidate()
                        begin
                            if Rec."Vital Signs Taken" then
                                OpenVitalSignsEntry();
                        end;
                    }
                    field("GCS Score"; Rec."GCS Score")
                    {
                        ApplicationArea = All;
                        ToolTip = 'Glasgow Coma Scale score (3-15).';
                        MinValue = 3;
                        MaxValue = 15;
                    }
                    field("Pain Scale"; Rec."Pain Scale")
                    {
                        ApplicationArea = All;
                        ToolTip = 'Pain intensity scale (0-10).';
                        MinValue = 0;
                        MaxValue = 10;
                    }
                }

            }

            group(ClinicalInformation)
            {
                Caption = 'Clinical Information';
                field("Chief Complaint"; Rec."Chief Complaint")
                {
                    ApplicationArea = All;
                    ToolTip = 'Main reason for visit or chief complaint.';
                    MultiLine = true;
                    ShowMandatory = true;
                }
                field(Allergies; Rec.Allergies)
                {
                    ApplicationArea = All;
                    ToolTip = 'Known allergies or adverse reactions.';
                    MultiLine = true;
                }
                field("Current Medications"; Rec."Current Medications")
                {
                    ApplicationArea = All;
                    ToolTip = 'Current medications being taken.';
                    MultiLine = true;
                }
                field("Medical History"; Rec."Medical History")
                {
                    ApplicationArea = All;
                    ToolTip = 'Relevant medical history.';
                    MultiLine = true;
                }
                field("Mechanism of Injury"; Rec."Mechanism of Injury")
                {
                    ApplicationArea = All;
                    ToolTip = 'For trauma cases - mechanism of injury.';
                    MultiLine = true;
                }
            }

            group(Disposition)
            {
                Caption = 'Disposition & Final Assessment';
                field(Disposition1; Rec.Disposition)
                {
                    ApplicationArea = All;
                    ToolTip = 'Final disposition after triage assessment.';
                    Importance = Promoted;
                }
                field("Disposition Notes"; Rec."Disposition Notes")
                {
                    ApplicationArea = All;
                    ToolTip = 'Additional notes for disposition.';
                    MultiLine = true;
                }
                field("Reassessment Time"; Rec."Reassessment Time")
                {
                    ApplicationArea = All;
                    ToolTip = 'Time for next reassessment if needed.';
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

                action(StartTriage)
                {
                    ApplicationArea = All;
                    Caption = 'Start Triage';
                    Image = Start;
                    Promoted = true;
                    PromotedCategory = Process;
                    PromotedIsBig = true;
                    ToolTip = 'Begin the triage assessment.';
                    Visible = Rec."Triage Status" = Rec."Triage Status"::"Waiting Triage";

                    trigger OnAction()
                    begin
                        StartTriageAssessment();
                    end;
                }

                action(CompleteTriage)
                {
                    ApplicationArea = All;
                    Caption = 'Complete Triage';
                    Image = Complete;
                    Promoted = true;
                    PromotedCategory = Process;
                    PromotedIsBig = true;
                    ToolTip = 'Complete the triage assessment and set disposition.';
                    Visible = Rec."Triage Status" = Rec."Triage Status"::"In Progress";

                    trigger OnAction()
                    begin
                        CompleteTriageAssessment();
                    end;
                }

                action(RecordVitalSigns)
                {
                    ApplicationArea = All;
                    Caption = 'Record Vital Signs';
                    Image = Heart;
                    Promoted = true;
                    PromotedCategory = Process;
                    ToolTip = 'Record detailed vital signs.';

                    trigger OnAction()
                    begin
                        OpenVitalSignsEntry();
                    end;
                }

                action(QuickAssessment)
                {
                    ApplicationArea = All;
                    Caption = 'Quick Assessment';
                    Image = Checklist;
                    Promoted = true;
                    PromotedCategory = Process;
                    ToolTip = 'Perform quick ABCDE assessment.';

                    trigger OnAction()
                    begin
                        PerformQuickAssessment();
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
                    Promoted = true;
                    PromotedCategory = Process;
                    ToolTip = 'Send patient to emergency department.';

                    trigger OnAction()
                    begin
                        SetDispositionEmergency();
                    end;
                }
                action(SendToDoctor)
                {
                    ApplicationArea = All;
                    Caption = 'Send to Doctor Consultation';
                    Image = User;
                    Promoted = true;
                    PromotedCategory = Process;
                    PromotedIsBig = true;
                    ToolTip = 'Send patient to doctor for consultation.';

                    trigger OnAction()
                    begin
                        SendToDoctorConsultation();
                    end;
                }

                action(AdmitDirectly)
                {
                    ApplicationArea = All;
                    Caption = 'Direct Admission';
                    Image = Hospital;
                    Promoted = true;
                    PromotedCategory = Process;
                    ToolTip = 'Admit patient directly to ward.';

                    trigger OnAction()
                    begin
                        SetDispositionAdmission();
                    end;
                }

                action(DischargeHome)
                {
                    ApplicationArea = All;
                    Caption = 'Discharge Home';
                    Image = Exit;
                    Promoted = true;
                    PromotedCategory = Process;
                    ToolTip = 'Discharge patient with advice.';

                    trigger OnAction()
                    begin
                        SetDispositionDischarge();
                    end;
                }
            }

            group(ClinicalActions)
            {
                Caption = 'Clinical';
                Image = Medical;

                action(AllergyScreening)
                {
                    ApplicationArea = All;
                    Caption = 'Allergy Screening';
                    Image = Allergy;
                    ToolTip = 'Perform detailed allergy screening.';

                    trigger OnAction()
                    begin
                        OpenAllergyScreening();
                    end;
                }

                action(MedicationReconciliation)
                {
                    ApplicationArea = All;
                    Caption = 'Medication Reconciliation';
                    Image = Medicine;
                    ToolTip = 'Reconcile current medications.';

                    trigger OnAction()
                    begin
                        OpenMedicationReconciliation();
                    end;
                }

                action(ViewPatientHistory)
                {
                    ApplicationArea = All;
                    Caption = 'Patient History';
                    Image = History;
                    ToolTip = 'View patient medical history.';

                    trigger OnAction()
                    begin
                        OpenPatientHistory();
                    end;
                }
            }
        }

        area(Navigation)
        {
            action(PatientCard)
            {
                ApplicationArea = All;
                Caption = 'Patient Card';
                Image = Customer;
                Promoted = true;
                PromotedCategory = Process;
                ToolTip = 'Open patient master record.';

                // trigger OnAction()
                // var
                //     Patient: Record Patient;
                // begin
                //     if Patient.Get(Rec."Patient No.") then
                //         // Page.Run(Page::"Patient Card", Patient);
                // end;
            }

            action(MedicalRecord)
            {
                ApplicationArea = All;
                Caption = 'Medical Record';
                Image = Document;
                ToolTip = 'View complete medical record.';

                trigger OnAction()
                begin
                    OpenMedicalRecord();
                end;
            }
        }
    }

    trigger OnNewRecord(BelowxRec: Boolean)
    begin
        InitializeTriage();
    end;

    trigger OnOpenPage()
    begin
        SetActionVisibility();
    end;

    trigger OnAfterGetCurrRecord()
    begin
        UpdatePriorityStyle();
        SetActionVisibility();
    end;

    trigger OnQueryClosePage(CloseAction: Action): Boolean
    begin
        if Rec."Triage Status" = Rec."Triage Status"::"In Progress" then
            if not Confirm('Triage assessment is in progress. Are you sure you want to close without completing?') then
                exit(false);
    end;

    local procedure InitializeTriage()
    begin
        Rec."Arrival Time" := CurrentDateTime;
        Rec."Triage Status" := Rec."Triage Status"::"Waiting Triage";
        Rec."Triage Nurse" := UserId;
    end;

    local procedure UpdatePatientInfo()
    var
        Patient: Record Patient;
    begin
        if Patient.Get(Rec."Patient No.") then begin
            Rec."Patient Name" := Patient.Name;
            // Optionally load other patient details
        end else begin
            Rec."Patient Name" := '';
        end;
    end;

    local procedure StartTriageAssessment()
    begin
        if Rec."Patient No." = '' then
            Error('Please select a patient first.');

        Rec."Triage Status" := Rec."Triage Status"::"In Progress";
        Rec."Triage Nurse" := UserId;
        Rec.Modify(true);
        Message('Triage assessment started for patient %1.', Rec."Patient Name");
    end;

    local procedure CompleteTriageAssessment()
    begin
        // if Rec."Triage Priority" = Rec."Triage Priority"::" " then
        //     Error('Please set triage priority before completing.');

        // if Rec.Disposition = Rec.Disposition::" " then
        //     Error('Please set disposition before completing.');

        Rec."Triage Status" := Rec."Triage Status"::Completed;
        Rec.Modify(true);

        // Create appropriate encounter based on disposition
        case Rec.Disposition of
            Rec.Disposition::"Emergency Department":
                CreateEmergencyEncounter();
            Rec.Disposition::"OPD Clinic":
                CreateOPDAppointment();
            Rec.Disposition::"Direct Admission":
                CreateDirectAdmission();
            Rec.Disposition::"Discharge Home":
                CreateDischargeAdvice();
        end;

        Message('Triage assessment completed. Patient disposition: %1', Rec.Disposition);
    end;

    local procedure OpenVitalSignsEntry()
    var
    // VitalSigns: Page "Vital Signs Entry";
    begin
        // VitalSigns.SetPatient(Rec."Patient No.");
        // VitalSigns.SetTriageNo(Rec."Triage No.");
        // VitalSigns.RunModal();
        // Rec."Vital Signs Taken" := true;
        // Rec.Modify();
    end;

    local procedure PerformQuickAssessment()
    var
    // QuickAssessment: Page "Quick ABCDE Assessment";
    begin
        // QuickAssessment.SetTriageHeader(Rec);
        // QuickAssessment.RunModal();
    end;

    local procedure SetDispositionEmergency()
    begin
        Rec.Disposition := Rec.Disposition::"Emergency Department";
        Rec.Modify();
    end;

    local procedure SetDispositionOPD()
    begin
        Rec.Disposition := Rec.Disposition::"OPD Clinic";
        Rec.Modify();
    end;

    local procedure SetDispositionAdmission()
    begin
        Rec.Disposition := Rec.Disposition::"Direct Admission";
        Rec.Modify();
    end;

    local procedure SetDispositionDischarge()
    begin
        Rec.Disposition := Rec.Disposition::"Discharge Home";
        Rec.Modify();
    end;

    local procedure OpenAllergyScreening()
    var
    // AllergyScreening: Page "Allergy Screening";
    begin
        // AllergyScreening.SetPatient(Rec."Patient No.");
        // AllergyScreening.RunModal();
    end;

    local procedure OpenMedicationReconciliation()
    var
    // MedicationReconciliation: Page "Medication Reconciliation";
    begin
        // MedicationReconciliation.SetPatient(Rec."Patient No.");
        // MedicationReconciliation.RunModal();
    end;

    local procedure OpenPatientHistory()
    var
    // MedicalRecord: Record "Medical Record";
    begin
        // MedicalRecord.SetRange("Patient No.", Rec."Patient No.");
        // Page.Run(Page::"Medical Record List", MedicalRecord);
    end;

    local procedure OpenMedicalRecord()
    var
    // MedicalRecord: Record "Medical Record";
    begin
        // MedicalRecord.SetRange("Patient No.", Rec."Patient No.");
        // Page.Run(Page::"Medical Record Card", MedicalRecord);
    end;

    local procedure CreateEmergencyEncounter()
    var
    // EmergencyEncounter: Record "Emergency Encounter";
    begin
        // EmergencyEncounter.Init();
        // EmergencyEncounter."Encounter No." := GetNextEmergencyNo();
        // EmergencyEncounter."Patient No." := Rec."Patient No.";
        // EmergencyEncounter."Triage No." := Rec."Triage No.";
        // EmergencyEncounter."Triage Priority" := Rec."Triage Priority";
        // EmergencyEncounter.Insert();
    end;

    local procedure CreateOPDAppointment()
    var
    // Appointment: Record Appointment;
    begin
        // Appointment.Init();
        // Appointment."Appointment No." := GetNextAppointmentNo();
        // Appointment."Patient No." := Rec."Patient No.";
        // Appointment."Appointment Date" := Today;
        // Appointment."Appointment Time" := Time;
        // Appointment."Appointment Type" := Appointment."Appointment Type"::OPD;
        // Appointment.Insert();
    end;

    local procedure CreateDirectAdmission()
    var
    //     AdmissionHeader: Record "Admission Header";
    begin
        // AdmissionHeader.Init();
        // AdmissionHeader."Admission No." := GetNextAdmissionNo();
        // AdmissionHeader."Patient No." := Rec."Patient No.";
        // AdmissionHeader."Admission Type" := AdmissionHeader."Admission Type"::Emergency;
        // AdmissionHeader."Admission Status" := AdmissionHeader."Admission Status"::"Pending Admission";
        // AdmissionHeader.Insert();
    end;

    local procedure CreateDischargeAdvice()
    var
    // DischargeAdvice: Record "Discharge Advice";
    begin
        // DischargeAdvice.Init();
        // DischargeAdvice."Advice No." := GetNextAdviceNo();
        // DischargeAdvice."Patient No." := Rec."Patient No.";
        // DischargeAdvice."Triage No." := Rec."Triage No.";
        // DischargeAdvice.Insert();
    end;

    local procedure UpdatePriorityStyle()
    begin
        // This would typically update a style variable for UI formatting
    end;

    local procedure SetActionVisibility()
    begin
        // Control action visibility based on triage status
    end;

    local procedure GetNextEmergencyNo(): Code[20]
    var
        NoSeriesManagement: Codeunit NoSeriesManagement;
    begin
        exit(NoSeriesManagement.GetNextNo('EMERGENCY', Today, true));
    end;

    local procedure GetNextAppointmentNo(): Code[20]
    var
        NoSeriesManagement: Codeunit NoSeriesManagement;
    begin
        exit(NoSeriesManagement.GetNextNo('APPT', Today, true));
    end;

    local procedure GetNextAdmissionNo(): Code[20]
    var
        NoSeriesManagement: Codeunit NoSeriesManagement;
    begin
        exit(NoSeriesManagement.GetNextNo('ADM', Today, true));
    end;

    local procedure GetNextAdviceNo(): Code[20]
    var
        NoSeriesManagement: Codeunit NoSeriesManagement;
    begin
        exit(NoSeriesManagement.GetNextNo('ADVICE', Today, true));
    end;

    local procedure SendToDoctorConsultation()
    var
        Visit: Record Visit;
        Patient: Record Patient;
        DoctorSelection: Page "Doctor Patient List";
        DoctorID: Code[20];
        IsFollowUp: Boolean;
        OriginalVisitNo: Code[20];
    begin

        if Rec."Triage Status" <> Rec."Triage Status"::Completed then begin
            if not Confirm('Triage is not completed. Complete triage before sending to doctor?') then
                exit;

            Rec."Triage Status" := Rec."Triage Status"::Completed;
            Rec.Modify();
        end;
        if not Patient.Get(Rec."Patient No.") then
            Error('Patient record not found.');
        IsFollowUp := Confirm('Is this a follow-up visit?');

        if IsFollowUp then begin
            ;
        end;
        Clear(DoctorSelection);
        // if DoctorSelection.RunModal() = Action::OK then begin
        Visit.Init();
        Visit."Patient No." := Rec."Patient No.";
        Visit."Patient Name" := Rec."Patient Name";
        Visit."Visit Date/Time" := CurrentDateTime;
        Visit."Chief Complaint" := Rec."Chief Complaint";
        Visit."Doctor ID" := DoctorID;
        Visit.Status := Visit.Status::Open;
        Visit."Is Follow-up" := IsFollowUp;
        if IsFollowUp then begin
            Visit."Original Visit No." := OriginalVisitNo;
            Visit."Follow-up Status" := Visit."Follow-up Status"::Pending;
        end;

        Visit.Insert(true);


        // Rec."Disposition" := Rec."Disposition"::"Doctor Consultation";
        Rec.Modify();





    end;
    // end;

}