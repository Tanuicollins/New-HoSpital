page 50265 "Admission List"
{
    PageType = List;
    ApplicationArea = All;
    UsageCategory = Lists;
    SourceTable = "Admission Header";
    Caption = 'Patient Admissions';
    CardPageId = "Admission Card";
    Editable = false;

    layout
    {
        area(Content)
        {
            repeater(General)
            {
                field("Admission No."; Rec."Admission No.")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the unique admission number.';
                }
                field("Patient No."; Rec."Patient No.")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the patient number.';
                }
                field("Patient Name"; Rec."Patient Name")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the name of the patient.';
                }
                field("Admission Date"; Rec."Admission Date")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the date of admission.';
                }
                field("Admission Time"; Rec."Admission Time")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the time of admission.';
                }
                // field("Admission Type"; Rec."Admission Type")
                // {
                //     ApplicationArea = All;
                //     ToolTip = 'Specifies the type of admission.';
                // }
                field("Visit Type"; Rec."Visit Type")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the type of visit.';
                }
                field("Ward Code"; Rec."Ward Code")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the ward code.';
                }
                field("Ward Description"; Rec."Ward Description")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the ward description.';
                }
                field("Bed No."; Rec."Bed No.")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the bed number.';
                }
                field("Bed Category"; Rec."Bed Category")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the bed category.';
                }
                field("Floor"; Rec."Floor")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the floor number.';
                }
                field("Room No."; Rec."Room No.")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the room number.';
                }
                field("Clinic or Department"; Rec."Clinic or Department")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the clinic or department.';
                }
                field("Admitting Doctor"; Rec."Admitting Doctor")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the admitting doctor.';
                }
                field("Admitting Doctor Name"; Rec."Admitting Doctor Name")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the admitting doctor name.';
                }
                field("Bill Category"; Rec."Bill Category")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the bill category.';
                }
                field("Payer Type"; Rec."Payer Type")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the payer type.';
                }
                field("Payer Name"; Rec."Payer Name")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the payer name.';
                }
                field("Sponsor Name"; Rec."Sponsor Name")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the sponsor name.';
                }
                field("Kin Name"; Rec."Kin Name")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the next of kin name.';
                }
                field("Kin Relationship"; Rec."Kin Relationship")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the relationship to patient.';
                }
                field("Kin Mobile No."; Rec."Kin Mobile No.")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the next of kin mobile number.';
                }
                // field("Expected Discharge Date"; Rec."Expected Discharge Date")
                // {
                //     ApplicationArea = All;
                //     ToolTip = 'Specifies the expected discharge date.';
                // }
                field("Actual Discharge Date"; Rec."Actual Discharge Date")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the actual discharge date.';
                }
                // field(Status; Rec.Status)
                // {
                //     ApplicationArea = All;
                //     ToolTip = 'Specifies the admission status.';
                //     StyleExpr = StatusStyle;
                // }
                field("Length of Stay"; Rec."Length of Stay")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the current length of stay in days.';
                    Editable = false;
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
            // part(WardAvailability; "Ward Availability FactBox")
            // {
            //     ApplicationArea = All;
            //     SubPageLink = "Ward Code" = field("Ward Code");
            // }
        }
    }

    actions
    {
        area(Processing)
        {
            action("New Admission")
            {
                ApplicationArea = All;
                Caption = 'New Admission';
                Image = New;
                Promoted = true;
                PromotedCategory = New;
                PromotedIsBig = true;
                ToolTip = 'Create a new patient admission.';

                trigger OnAction()
                var
                    AdmissionHeader: Record "Admission Header";
                    AdmissionCard: Page "Admission Card";
                begin
                    AdmissionHeader.Init();
                    AdmissionCard.SetTableView(AdmissionHeader);
                    AdmissionCard.RunModal();
                end;
            }

            action("Admit Patient")
            {
                ApplicationArea = All;
                Caption = 'Admit Patient';
                Image = Check;
                Promoted = true;
                PromotedCategory = Process;
                ToolTip = 'Formally admit the selected patient.';
                // Enabled = Rec.Status = Rec.Status::"Pending Admission";

                // trigger OnAction()
                // begin
                //     if Confirm('Admit patient %1?', true, Rec."Patient Name") then begin
                //         Rec.ValidateAdmission();
                //         Rec.Status := Rec.Status::Admitted;
                //         Rec."Admitted By" := UserId;
                //         Rec.Modify(true);
                //         Message('Patient %1 has been admitted successfully.', Rec."Patient Name");
                //     end;
                // end;
            }

            action("Transfer Patient")
            {
                ApplicationArea = All;
                Caption = 'Transfer Patient';
                Image = Move;
                Promoted = true;
                PromotedCategory = Process;
                ToolTip = 'Transfer patient to a different ward or bed.';
                // Enabled = Rec.Status = Rec.Status::Admitted;

                // trigger OnAction()
                // var
                //     TransferPage: Page "Patient Transfer";
                // begin
                //     TransferPage.SetAdmissionNo(Rec."Admission No.");
                //     TransferPage.RunModal();
                // end;
            }

            action("Discharge Patient")
            {
                ApplicationArea = All;
                Caption = 'Discharge Patient';
                Image = Exit;
                Promoted = true;
                PromotedCategory = Process;
                ToolTip = 'Discharge the selected patient.';
                // Enabled = Rec.Status = Rec.Status::Admitted;

                // trigger OnAction()
                // var
                //     DischargePage: Page "Patient Discharge";
                // begin
                //     DischargePage.SetAdmissionNo(Rec."Admission No.");
                //     DischargePage.RunModal();
                // end;
            }

            action("Print Admission Form")
            {
                ApplicationArea = All;
                Caption = 'Print Admission Form';
                Image = Print;
                Promoted = true;
                PromotedCategory = Report;
                ToolTip = 'Print the admission form and documents.';

                // trigger OnAction()
                // begin
                //     Report.Run(Report::"Admission Form", true, false, Rec);
                // end;
            }

            action("Print ID Band")
            {
                ApplicationArea = All;
                Caption = 'Print ID Band';
                Image = Barcode;
                Promoted = true;
                PromotedCategory = Report;
                ToolTip = 'Print patient identification band.';

                // trigger OnAction()
                // begin
                //     Report.Run(Report::"Patient ID Band", true, false, Rec);
                // end;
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

            action("Admission Notes")
            {
                ApplicationArea = All;
                Caption = 'Admission Notes';
                Image = Notes;
                Promoted = true;
                PromotedCategory = Process;
                ToolTip = 'View and add admission notes.';
                // RunObject = page "Admission Notes";
                // RunPageLink = "Admission No." = field("Admission No.");
            }

            action("Ward Management")
            {
                ApplicationArea = All;
                Caption = 'Ward Management';
                Image = Warehouse;
                Promoted = true;
                PromotedCategory = Process;
                ToolTip = 'Manage wards and bed availability.';
                // RunObject = page "Ward List";
            }

            action("Current Admissions")
            {
                ApplicationArea = All;
                Caption = 'Current Admissions';
                Image = Filter;
                Promoted = true;
                PromotedCategory = Process;
                ToolTip = 'Show only currently admitted patients.';

                // trigger OnAction()
                // begin
                //     Rec.SetRange(Status, Rec.Status::Admitted);
                //     CurrPage.Update(false);
                // end;
            }

            action("Pending Admissions")
            {
                ApplicationArea = All;
                Caption = 'Pending Admissions';
                Image = Filter;
                Promoted = true;
                PromotedCategory = Process;
                ToolTip = 'Show pending admissions.';

                // trigger OnAction()
                // begin
                //     Rec.SetRange(Status, Rec.Status::"Pending Admission");
                //     CurrPage.Update(false);
                // end;
            }

            action("Discharged Patients")
            {
                ApplicationArea = All;
                Caption = 'Discharged Patients';
                Image = Filter;
                Promoted = true;
                PromotedCategory = Process;
                ToolTip = 'Show discharged patients.';

                // trigger OnAction()
                // begin
                //     Rec.SetRange(Status, Rec.Status::Discharged);
                //     CurrPage.Update(false);
                // end;
            }

            action("Show All")
            {
                ApplicationArea = All;
                Caption = 'Show All';
                Image = ClearFilter;
                Promoted = true;
                PromotedCategory = Process;
                ToolTip = 'Show all admissions.';

                trigger OnAction()
                begin
                    Rec.Reset();
                    CurrPage.Update(false);
                end;
            }
        }

        area(Reporting)
        {
            action("Admission Register")
            {
                ApplicationArea = All;
                Caption = 'Admission Register';
                Image = Report;
                Promoted = true;
                PromotedCategory = Report;
                ToolTip = 'View admission register report.';

                // trigger OnAction()
                // begin
                //     Report.Run(Report::"Admission Register", true, false, Rec);
                // end;
            }

            action("Bed Occupancy Report")
            {
                ApplicationArea = All;
                Caption = 'Bed Occupancy Report';
                Image = Report;
                Promoted = true;
                PromotedCategory = Report;
                ToolTip = 'View bed occupancy and availability report.';

                // trigger OnAction()
                // begin
                //     Report.Run(Report::"Bed Occupancy Report");
                // end;
            }

            action("Patient Census")
            {
                ApplicationArea = All;
                Caption = 'Patient Census';
                Image = Report;
                Promoted = true;
                PromotedCategory = Report;
                ToolTip = 'View patient census report.';

                // trigger OnAction()
                // begin
                //     Report.Run(Report::"Patient Census Report");
                // end;
            }
        }
    }

    trigger OnOpenPage()
    begin
        // Set default sorting - newest admissions first
        Rec.SetCurrentKey("Admission Date", "Admission Time");
        Rec.Ascending(false);
    end;

    trigger OnAfterGetRecord()
    begin
        // CalculateLengthOfStay();
        // SetStyleExpressions();
    end;

    trigger OnAfterGetCurrRecord()
    begin
        // CalculateLengthOfStay();
        // SetStyleExpressions();
    end;

    // local procedure CalculateLengthOfStay()
    // begin
    //     if Rec.Status = Rec.Status::Admitted then begin
    //         if Rec."Admission Date" <> 0D then
    //             Rec."Length of Stay" := Today() - Rec."Admission Date"
    //         else
    //             Rec."Length of Stay" := 0;
    //     end else if Rec.Status = Rec.Status::Discharged then begin
    //         if (Rec."Admission Date" <> 0D) and (Rec."Actual Discharge Date" <> 0D) then
    //             Rec."Length of Stay" := Rec."Actual Discharge Date" - Rec."Admission Date"
    //         else
    //             Rec."Length of Stay" := 0;
    //     end else begin
    //         Rec."Length of Stay" := 0;
    //     end;
    // end;

    // local procedure SetStyleExpressions()
    // begin
    //     case Rec.Status of
    //         Rec.Status::Admitted:
    //             StatusStyle := 'Favorable';
    //         Rec.Status::Discharged:
    //             StatusStyle := 'Standard';
    //         Rec.Status::"Pending Admission":
    //             StatusStyle := 'AttentionAccent';
    //         Rec.Status::Cancelled:
    //             StatusStyle := 'Unfavorable';
    //         Rec.Status::Transferred:
    //             StatusStyle := 'Ambiguous';
    //         else
    //             StatusStyle := 'Standard';
    //     end;
    // end;

    var
        StatusStyle: Text;
}