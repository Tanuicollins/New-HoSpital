page 50264 "Admission Card"
{
    PageType = Card;
    ApplicationArea = All;
    UsageCategory = Documents;
    SourceTable = "Admission Header";
    Caption = 'Patient Admission';
    DelayedInsert = true;

    layout
    {
        area(Content)
        {
            group(General)
            {
                Caption = 'General Information';

                field("Admission No."; Rec."Admission No.")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the unique admission number.';
                    ShowMandatory = true;
                }
                field("Patient No."; Rec."Patient No.")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the patient number.';
                    ShowMandatory = true;

                    trigger OnValidate()
                    begin
                        CurrPage.Update(true);
                    end;
                }
                field("Patient Name"; Rec."Patient Name")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the name of the patient.';
                    Editable = false;
                }
                group(AdmissionDetails)
                {
                    Caption = 'Admission Details';

                    field("Admission Date"; Rec."Admission Date")
                    {
                        ApplicationArea = All;
                        ToolTip = 'Specifies the date of admission.';
                        ShowMandatory = true;
                    }
                    field("Admission Time"; Rec."Admission Time")
                    {
                        ApplicationArea = All;
                        ToolTip = 'Specifies the time of admission.';
                    }
                    field("Visit Type"; Rec."Visit Type")
                    {
                        ApplicationArea = All;
                        ToolTip = 'Specifies the type of visit.';
                    }
                    // field("Admission Type"; Rec."Admission Type")
                    // {
                    //     ApplicationArea = All;
                    //     ToolTip = 'Specifies the type of admission.';
                    // }
                }
            }

            group(WardBedInformation)
            {
                Caption = 'Ward & Bed Information';

                field("Ward Code"; Rec."Ward Code")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the ward code.';
                    ShowMandatory = true;

                    trigger OnValidate()
                    begin
                        CurrPage.Update(true);
                    end;
                }
                field("Ward Description"; Rec."Ward Description")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the ward description.';
                    Editable = false;
                }
                field("Bed Category"; Rec."Bed Category")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the bed category.';
                }
                field("Bed No."; Rec."Bed No.")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the bed number.';
                    ShowMandatory = true;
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
            }

            group(MedicalInformation)
            {
                Caption = 'Medical Information';

                field("Clinic or Department"; Rec."Clinic or Department")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the clinic or department.';
                }
                field("Admitting Doctor"; Rec."Admitting Doctor")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the admitting doctor.';
                    ShowMandatory = true;
                }
                field("Admitting Doctor Name"; Rec."Admitting Doctor Name")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the admitting doctor name.';
                    Editable = false;
                }
                field("Referring Physician"; Rec."Admitting Doctor")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the referring physician.';
                }
                field("Admission Diagnosis"; Rec."Admission Diagnosis")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the admission diagnosis.';
                    MultiLine = true;
                }
                field("Clinical Notes"; Rec."Clinical Notes")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies clinical notes.';
                    MultiLine = true;
                }
            }

            group(NextOfKinDetails)
            {
                Caption = 'Next of Kin Details';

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
                field("Kin Address"; Rec."Kin Address")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the next of kin address.';
                    MultiLine = true;
                }
                field("Kin City"; Rec."Kin City")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the next of kin city.';
                }
                field("Kin Country"; Rec."Kin Country")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the next of kin country.';
                }
                field("Kin Mobile No."; Rec."Kin Mobile No.")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the next of kin mobile number.';
                }
                field("Kin Email"; Rec."Kin Email")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the next of kin email.';
                }
            }

            group(PayerInformation)
            {
                Caption = 'Payer Information';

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
                // field("Insurance Provider"; Rec."Insurance Provider")
                // {
                //     ApplicationArea = All;
                //     ToolTip = 'Specifies the insurance provider.';
                // }
                // field("Authorization No."; Rec."Authorization No.")
                // {
                //     ApplicationArea = All;
                //     ToolTip = 'Specifies the authorization number.';
                // }
                field("Policy No."; Rec."Policy No.")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the policy number.';
                }
                field("Insurance Valid Until"; Rec."Insurance Valid Until")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies insurance validity date.';
                }
            }

            // group(AdditionalInformation)
            // {
            //     Caption = 'Additional Information';

            //     field("Expected Discharge Date"; Rec."Expected Discharge Date")
            //     {
            //         ApplicationArea = All;
            //         ToolTip = 'Specifies the expected discharge date.';
            //     }
            //     field("Admission Reason"; Rec."Admission Reason")
            //     {
            //         ApplicationArea = All;
            //         ToolTip = 'Specifies the reason for admission.';
            //         MultiLine = true;
            //     }
            //     field("Emergency Contact"; Rec."Emergency Contact")
            //     {
            //         ApplicationArea = All;
            //         ToolTip = 'Specifies emergency contact person.';
            //     }
            //     field("Emergency Phone"; Rec."Emergency Phone")
            //     {
            //         ApplicationArea = All;
            //         ToolTip = 'Specifies emergency contact phone.';
            //     }
            //     field(Status; Rec.Status)
            //     {
            //         ApplicationArea = All;
            //         ToolTip = 'Specifies the admission status.';
            //         Editable = false;
            //     }
            // }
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
            // part(InsuranceInfo; "Insurance Details FactBox")
            // {
            //     ApplicationArea = All;
            //     SubPageLink = "Patient No." = field("Patient No.");
            // }
        }
    }

    actions
    {
        area(Processing)
        {
            action("Admit Patient")
            {
                ApplicationArea = All;
                Caption = 'Admit Patient';
                Image = Check;
                Promoted = true;
                PromotedCategory = Process;
                PromotedIsBig = true;
                ToolTip = 'Formally admit the patient.';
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

            action("Print Admission Form")
            {
                ApplicationArea = All;
                Caption = 'Print Admission Form';
                Image = Print;
                Promoted = true;
                PromotedCategory = Report;
                ToolTip = 'Print admission form and documents.';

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

            action("Transfer Patient")
            {
                ApplicationArea = All;
                Caption = 'Transfer Patient';
                Image = Move;
                Promoted = true;
                PromotedCategory = Process;
                ToolTip = 'Transfer patient to different ward/bed.';
                // Enabled = Rec.Status = Rec.Status::Admitted;

                // trigger OnAction()
                // var
                //     TransferPage: Page "Patient Transfer";
                // begin
                //     TransferPage.SetAdmissionNo(Rec."Admission No.");
                //     TransferPage.RunModal();
                //     CurrPage.Update(true);
                // end;
            }

            action("Discharge Patient")
            {
                ApplicationArea = All;
                Caption = 'Discharge Patient';
                Image = Exit;
                Promoted = true;
                PromotedCategory = Process;
                ToolTip = 'Discharge the patient.';
                // Enabled = Rec.Status = Rec.Status::Admitted;

                // trigger OnAction()
                // var
                //     DischargePage: Page "Patient Discharge";
                // begin
                //     DischargePage.SetAdmissionNo(Rec."Admission No.");
                //     DischargePage.RunModal();
                //     CurrPage.Update(true);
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

            action("Ward Management")
            {
                ApplicationArea = All;
                Caption = 'Ward Management';
                Image = Warehouse;
                Promoted = true;
                PromotedCategory = Process;
                ToolTip = 'Manage wards and bed availability.';
                //     RunObject = page "Ward List";
            }

            action("Bed Availability")
            {
                ApplicationArea = All;
                Caption = 'Bed Availability';
                Image = Map;
                Promoted = true;
                PromotedCategory = Process;
                ToolTip = 'View bed availability by ward.';
                // RunObject = page "Bed Availability List";
            }
        }
    }

    trigger OnAfterGetRecord()
    begin
        UpdatePatientDetails();
        // UpdateWardDetails();
        UpdateDoctorDetails();
    end;

    trigger OnAfterGetCurrRecord()
    begin
        UpdatePatientDetails();
        // UpdateWardDetails();
        UpdateDoctorDetails();
    end;

    trigger OnNewRecord(BelowxRec: Boolean)
    begin
        Rec."Admission Date" := Today();
        Rec."Admission Time" := Time();
        // Rec.Status := Rec.Status::"Pending Admission";
    end;

    local procedure UpdatePatientDetails()
    var
        Patient: Record Patient;
    begin
        if Patient.Get(Rec."Patient No.") then begin
            Rec."Patient Name" := Patient.Name;
            // You can add more patient details here
        end;
    end;

    // local procedure UpdateWardDetails()
    // var
    //     Ward: Record Ward;
    // begin
    //     if Ward.Get(Rec."Ward Code") then begin
    //         Rec."Ward Description" := Ward.Description;
    //         Rec.Floor := Ward.Floor;
    //     end;
    // end;

    local procedure UpdateDoctorDetails()
    var
        Physician: Record Doctor;
    begin
        if Physician.Get(Rec."Admitting Doctor") then begin
            Rec."Admitting Doctor Name" := Physician.Name;
        end;
    end;
}