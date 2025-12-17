page 50276 "Nursing Assessment Card"
{
    PageType = Card;
    ApplicationArea = All;
    UsageCategory = Documents;
    SourceTable = "Nursing Assessment";
    Caption = 'Nursing Assessment';
    DelayedInsert = true;

    layout
    {
        area(Content)
        {
            group(General)
            {
                Caption = 'General Information';

                field("Assessment No."; Rec."Assessment No.")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the unique assessment number.';
                    ShowMandatory = true;
                }
                field("Patient No."; Rec."Patient No.")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the patient number.';
                    ShowMandatory = true;

                    trigger OnValidate()
                    begin
                        UpdatePatientDetails();
                        CurrPage.Update(true);
                    end;
                }
                field("Patient Name"; Rec."Patient Name")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the patient name.';
                    Editable = false;
                }
                field("Assessment Date"; Rec."Assessment Date")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the assessment date.';
                    ShowMandatory = true;
                }
                field("Assessment Time"; Rec."Assessment Time")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the assessment time.';
                    ShowMandatory = true;
                }

                field("Mode of Arrival"; Rec."Mode of Arrival")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the mode of arrival.';
                }
                field(Referral; Rec.Referral)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies referral information.';
                }
                field("Admitting Doctor"; Rec."Admitting Doctor")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the admitting doctor.';

                }
                field("Time Notified"; Rec."Time Notified")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the time nursing staff was notified.';
                }
                field("Provisional Diagnosis"; Rec."Provisional Diagnosis")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the provisional diagnosis.';
                    MultiLine = true;
                }
                field("Admitting Nurse"; Rec."Admitting Nurse")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the admitting nurse.';
                    ShowMandatory = true;
                }
                field("Patient Type"; Rec."Patient Type")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the patient type.';
                }
                field("Source Information"; Rec."Source Information")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies source information.';
                    MultiLine = true;
                }
            }

            group(ClinicalAssessment)
            {
                Caption = 'Clinical Assessment';

                field("Patient Complaint"; Rec."Patient Complaint")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies patient complaints.';
                    MultiLine = true;
                }
                field(Investigation; Rec.Investigation)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies required investigations.';
                    MultiLine = true;
                }
                field("Vital Signs"; Rec."Vital Signs")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies vital signs.';
                    MultiLine = true;
                }
                field(Allergies; Rec.Allergies)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies known allergies.';
                    MultiLine = true;
                }
            }

            group(MedicalHistory)
            {
                Caption = 'Medical History';

                field(Hypertension; Rec.Hypertension)
                {
                    ApplicationArea = All;
                    ToolTip = 'Indicates history of hypertension.';
                }
                field(Diabetes; Rec.Diabetes)
                {
                    ApplicationArea = All;
                    ToolTip = 'Indicates history of diabetes.';
                }
                field("Liver Disease"; Rec."Liver Disease")
                {
                    ApplicationArea = All;
                    ToolTip = 'Indicates history of liver disease.';
                }
                field(Cancer; Rec.Cancer)
                {
                    ApplicationArea = All;
                    ToolTip = 'Indicates history of cancer.';
                }
                field("Heart Disease"; Rec."Heart Disease")
                {
                    ApplicationArea = All;
                    ToolTip = 'Indicates history of heart disease.';
                }
                field("Kidney Disease"; Rec."Kidney Disease")
                {
                    ApplicationArea = All;
                    ToolTip = 'Indicates history of kidney disease.';
                }
                field("Respiratory Disease"; Rec."Respiratory Disease")
                {
                    ApplicationArea = All;
                    ToolTip = 'Indicates history of respiratory disease.';
                }
                field(Others; Rec.Others)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies other medical conditions.';
                    MultiLine = true;
                }
                field("Current Treatment"; Rec."Current Treatment")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies current treatments and medications.';
                    MultiLine = true;
                }
                field("Family History"; Rec."Family History")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies family medical history.';
                    MultiLine = true;
                }
            }

            group(BloodTransfusion)
            {
                Caption = 'Blood Transfusion';

                field("Blood Transfusion Required"; Rec."Blood Transfusion Required")
                {
                    ApplicationArea = All;
                    ToolTip = 'Indicates if blood transfusion is required.';
                }
                field("Blood Group"; Rec."Blood Group")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the blood group.';
                }
                field("Cross Match Done"; Rec."Cross Match Done")
                {
                    ApplicationArea = All;
                    ToolTip = 'Indicates if cross matching is completed.';
                }
                field("Transfusion History"; Rec."Transfusion History")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies transfusion history.';
                    MultiLine = true;
                }
                field("Transfusion Reaction"; Rec."Transfusion Reaction")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies transfusion reaction history.';
                    MultiLine = true;
                }
            }

            group(NursingCare)
            {
                Caption = 'Nursing Care & Diagnosis';

                field("Nurse Diagnosis"; Rec."Nurse Diagnosis")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies nursing diagnosis.';
                    MultiLine = true;
                }
                field("Nursing Problems"; Rec."Nursing Problems")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies identified nursing problems.';
                    MultiLine = true;
                }
                field("Nursing Interventions"; Rec."Nursing Interventions")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies nursing interventions.';
                    MultiLine = true;
                }
                field("Care Plan"; Rec."Care Plan")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the nursing care plan.';
                    MultiLine = true;
                }
                field("Assessment Notes"; Rec."Assessment Notes")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies additional assessment notes.';
                    MultiLine = true;
                }
            }
        }

        area(FactBoxes)
        {

        }
    }

    actions
    {
        area(Processing)
        {
            action("Save Assessment")
            {
                ApplicationArea = All;
                Caption = 'Save Assessment';
                Image = Save;
                Promoted = true;
                PromotedCategory = Process;
                PromotedIsBig = true;
                ToolTip = 'Save the nursing assessment.';

                trigger OnAction()
                begin
                    if Confirm('Save nursing assessment?') then begin
                        Rec.Modify(true);
                        Message('Nursing assessment saved successfully.');
                    end;
                end;
            }

            action("Print Assessment")
            {
                ApplicationArea = All;
                Caption = 'Print Assessment';
                Image = Print;
                Promoted = true;
                PromotedCategory = Report;
                ToolTip = 'Print the nursing assessment form.';

                trigger OnAction()
                begin
                    // Report.Run(Report::"Nursing Assessment Form", true, false, Rec);
                end;
            }

            action("Create Care Plan")
            {
                ApplicationArea = All;
                Caption = 'Create Care Plan';
                Image = Planning;
                Promoted = true;
                PromotedCategory = Process;
                ToolTip = 'Create nursing care plan from assessment.';

                trigger OnAction()
                begin
                    CreateNursingCarePlan();
                end;
            }

            action("Copy Previous Assessment")
            {
                ApplicationArea = All;
                Caption = 'Copy Previous Assessment';
                Image = Copy;
                Promoted = true;
                PromotedCategory = Process;
                ToolTip = 'Copy data from previous assessment.';

                trigger OnAction()
                begin
                    CopyPreviousAssessment();
                end;
            }
        }

        area(Navigation)
        {
            action("Patient Chart")
            {
                ApplicationArea = All;
                Caption = 'Patient Chart';
                Image = Customer;
                Promoted = true;
                PromotedCategory = Process;
                ToolTip = 'Open patient medical record.';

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

            action("Admission Details")
            {
                ApplicationArea = All;
                Caption = 'Admission Details';
                Image = Document;
                Promoted = true;
                PromotedCategory = Process;
                ToolTip = 'View admission details.';
                RunObject = page "Admission List";
                RunPageLink = "Patient No." = field("Patient No.");
            }

            action("Lab Results")
            {
                ApplicationArea = All;
                Caption = 'Lab Results';
                Image = Test;
                Promoted = true;
                PromotedCategory = Process;
                ToolTip = 'View laboratory results.';
                // RunObject = page "Lab Test Result List";
                // RunPageLink = "Patient No." = field("Patient No.");
            }

            action("Medication Orders")
            {
                ApplicationArea = All;
                Caption = 'Medication Orders';
                Image = Medication;
                Promoted = true;
                PromotedCategory = Process;
                ToolTip = 'View medication orders.';
                // RunObject = page "Medication Order List";
                // RunPageLink = "Patient No." = field("Patient No.");
            }
        }
    }

    trigger OnAfterGetRecord()
    begin
        UpdatePatientDetails();
    end;

    trigger OnAfterGetCurrRecord()
    begin
        UpdatePatientDetails();
    end;

    trigger OnNewRecord(BelowxRec: Boolean)
    begin
        Rec."Assessment Date" := Today();
        Rec."Assessment Time" := Time();
        Rec."Admitting Nurse" := UserId;
        Rec."Time Notified" := Time();
    end;

    local procedure UpdatePatientDetails()
    var
        Patient: Record Patient;
    begin
        if Patient.Get(Rec."Patient No.") then begin
            Rec."Patient Name" := Patient.Name;
            Rec."Blood Group" := Patient."Blood Group";
        end else begin
            Rec."Patient Name" := '';
            Clear(Rec."Blood Group");
        end;
    end;

    local procedure CreateNursingCarePlan()
    var
    // NursingCarePlan: Record "Nursing Care Plan";
    begin
        // Implementation for creating care plan from assessment
        Message('Nursing care plan creation functionality would be implemented here.');
    end;

    local procedure CopyPreviousAssessment()
    var
        PrevAssessment: Record "Nursing Assessment";
    begin
        PrevAssessment.Reset();
        PrevAssessment.SetRange("Patient No.", Rec."Patient No.");
        PrevAssessment.SetFilter("Assessment No.", '<>%1', Rec."Assessment No.");
        PrevAssessment.SetCurrentKey("Assessment Date", "Assessment Time");
        PrevAssessment.Ascending(false);

        if PrevAssessment.FindFirst() then begin
            Rec.Referral := PrevAssessment.Referral;
            Rec."Admitting Doctor" := PrevAssessment."Admitting Doctor";
            Rec."Provisional Diagnosis" := PrevAssessment."Provisional Diagnosis";
            Rec."Patient Type" := PrevAssessment."Patient Type";
            Rec."Patient Complaint" := PrevAssessment."Patient Complaint";
            Rec.Allergies := PrevAssessment.Allergies;
            Rec.Hypertension := PrevAssessment.Hypertension;
            Rec.Diabetes := PrevAssessment.Diabetes;
            Rec."Liver Disease" := PrevAssessment."Liver Disease";
            Rec.Cancer := PrevAssessment.Cancer;
            Rec."Heart Disease" := PrevAssessment."Heart Disease";
            Rec."Kidney Disease" := PrevAssessment."Kidney Disease";
            Rec."Respiratory Disease" := PrevAssessment."Respiratory Disease";
            Rec.Others := PrevAssessment.Others;
            Rec."Current Treatment" := PrevAssessment."Current Treatment";
            Rec."Family History" := PrevAssessment."Family History";
            Rec."Blood Group" := PrevAssessment."Blood Group";
            Rec."Transfusion History" := PrevAssessment."Transfusion History";
            Rec."Transfusion Reaction" := PrevAssessment."Transfusion Reaction";

            Message('Data copied from previous assessment dated %1.', PrevAssessment."Assessment Date");
            CurrPage.Update(true);
        end else begin
            Message('No previous assessment found for this patient.');
        end;
    end;
}