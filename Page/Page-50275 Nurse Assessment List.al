page 50275 "Nursing Assessment List"
{
    PageType = List;
    ApplicationArea = All;
    UsageCategory = Lists;
    SourceTable = "Nursing Assessment";
    Caption = 'Nursing Assessments';
    CardPageId = "Nursing Assessment Card";
    Editable = false;

    layout
    {
        area(Content)
        {
            repeater(General)
            {
                field("Assessment No."; Rec."Assessment No.")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the unique assessment number.';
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
                    Editable = false;
                }
                field("Assessment Date"; Rec."Assessment Date")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the assessment date.';
                }
                field("Assessment Time"; Rec."Assessment Time")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the assessment time.';
                }
                field("Admitting Nurse"; Rec."Admitting Nurse")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the admitting nurse.';
                }
                field("Patient Type"; Rec."Patient Type")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the patient type.';
                }
                field("Mode of Arrival"; Rec."Mode of Arrival")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the mode of arrival.';
                }
                field("Provisional Diagnosis"; Rec."Provisional Diagnosis")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the provisional diagnosis.';
                }
                field("Nurse Diagnosis"; Rec."Nurse Diagnosis")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the nursing diagnosis.';
                }
                field("Blood Group"; Rec."Blood Group")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the blood group.';
                }
                field("Blood Transfusion Required"; Rec."Blood Transfusion Required")
                {
                    ApplicationArea = All;
                    ToolTip = 'Indicates if blood transfusion is required.';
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
            action("New Assessment")
            {
                ApplicationArea = All;
                Caption = 'New Assessment';
                Image = New;
                Promoted = true;
                PromotedCategory = New;
                PromotedIsBig = true;
                ToolTip = 'Create a new nursing assessment.';

                trigger OnAction()
                var
                    NursingAssessment: Record "Nursing Assessment";
                    NursingAssessmentCard: Page "Nursing Assessment Card";
                begin
                    NursingAssessment.Init();
                    NursingAssessmentCard.SetTableView(NursingAssessment);
                    NursingAssessmentCard.RunModal();
                end;
            }

            action("Quick Assessment")
            {
                ApplicationArea = All;
                Caption = 'Quick Assessment';
                Image = Create;
                Promoted = true;
                PromotedCategory = New;
                ToolTip = 'Create a quick nursing assessment from dashboard.';
                //RunObject = page "Nurse Station Dashboard";
            }

            action("Print Assessment")
            {
                ApplicationArea = All;
                Caption = 'Print Assessment';
                Image = Print;
                Promoted = true;
                PromotedCategory = Report;
                ToolTip = 'Print the selected nursing assessment.';

                // trigger OnAction()
                // begin
                //     Report.Run(Report::"Nursing Assessment Form", true, false, Rec);
                // end;
            }

            action("Export to PDF")
            {
                ApplicationArea = All;
                Caption = 'Export to PDF';
                Image = ExportFile;
                Promoted = true;
                PromotedCategory = Report;
                ToolTip = 'Export assessment to PDF format.';

                trigger OnAction()
                begin
                    ExportAssessmentToPDF();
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
                ToolTip = 'View admission details for this patient.';
                RunObject = page "Admission List";
                RunPageLink = "Patient No." = field("Patient No.");
            }

            action("Vital Signs History")
            {
                ApplicationArea = All;
                Caption = 'Vital Signs History';
                Image = Measure;
                Promoted = true;
                PromotedCategory = Process;
                ToolTip = 'View vital signs history for this patient.';
                // RunObject = page "Vital Signs History";
                // RunPageLink = "Patient No." = field("Patient No.");
            }

            action("Today's Assessments")
            {
                ApplicationArea = All;
                Caption = 'Today''s Assessments';
                Image = Filter;
                Promoted = true;
                PromotedCategory = Process;
                ToolTip = 'Show assessments from today.';

                trigger OnAction()
                begin
                    Rec.SetRange("Assessment Date", Today());
                    CurrPage.Update(false);
                end;
            }

            action("This Week's Assessments")
            {
                ApplicationArea = All;
                Caption = 'This Week''s Assessments';
                Image = Filter;
                Promoted = true;
                PromotedCategory = Process;
                ToolTip = 'Show assessments from this week.';

                trigger OnAction()
                begin
                    Rec.SetFilter("Assessment Date", '%1..%2', CalcDate('<-CW>', Today()), Today());
                    CurrPage.Update(false);
                end;
            }

            action("Show All")
            {
                ApplicationArea = All;
                Caption = 'Show All';
                Image = ClearFilter;
                Promoted = true;
                PromotedCategory = Process;
                ToolTip = 'Show all nursing assessments.';

                trigger OnAction()
                begin
                    Rec.Reset();
                    CurrPage.Update(false);
                end;
            }
        }

        area(Reporting)
        {
            action("Nursing Assessment Report")
            {
                ApplicationArea = All;
                Caption = 'Nursing Assessment Report';
                Image = Report;
                Promoted = true;
                PromotedCategory = Report;
                ToolTip = 'Generate comprehensive nursing assessment report.';

                // trigger OnAction()
                // begin
                //     Report.Run(Report::"Nursing Assessment Report", true, false, Rec);
                // end;
            }

            action("Patient Care Plan Report")
            {
                ApplicationArea = All;
                Caption = 'Patient Care Plan Report';
                Image = Report;
                Promoted = true;
                PromotedCategory = Report;
                ToolTip = 'Generate patient care plan report.';

                // trigger OnAction()
                // begin
                //     Report.Run(Report::"Patient Care Plan Report", true, false, Rec);
                // end;
            }
        }
    }

    trigger OnOpenPage()
    begin
        // Set default sorting - newest assessments first
        Rec.SetCurrentKey("Assessment Date", "Assessment Time");
        Rec.Ascending(false);
    end;

    trigger OnAfterGetRecord()
    begin
        // UpdatePatientName();
    end;

    trigger OnAfterGetCurrRecord()
    begin
        // UpdatePatientName();
    end;

    // local procedure UpdatePatientName()
    // var
    //     Patient: Record Patient;
    // begin
    //     if Patient.Get(Rec."Patient No.") then
    //         Rec."Patient Name" := Patient.Name
    //     else
    //         Rec."Patient Name" := '';
    // end;

    local procedure ExportAssessmentToPDF()
    begin
        // Implementation for PDF export
        Message('PDF export functionality would be implemented here.');
    end;
}