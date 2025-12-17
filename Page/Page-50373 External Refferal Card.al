page 50373 "External Referral Card"
{
    PageType = Card;
    ApplicationArea = All;
    UsageCategory = Documents;
    SourceTable = "External Referral";
    Caption = 'External Referral';
    DelayedInsert = true;

    layout
    {
        area(Content)
        {
            group(General)
            {
                Caption = 'General Information';

                field("External Referral No."; Rec."External Referral No.")
                {
                    ApplicationArea = All;
                    ToolTip = 'External referral number';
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
                field("Referring Doctor ID"; Rec."Referring Doctor ID")
                {
                    ApplicationArea = All;
                    ToolTip = 'Referring doctor';
                    Editable = false;
                }
                field("Referring Doctor Name"; Rec."Referring Doctor Name")
                {
                    ApplicationArea = All;
                    ToolTip = 'Referring doctor name';
                    Editable = false;
                }
            }

            group(ExternalFacility)
            {
                Caption = 'External Facility Details';

                field("External Facility Code"; Rec."External Facility Code")
                {
                    ApplicationArea = All;
                    ToolTip = 'External facility';
                    ShowMandatory = true;

                    trigger OnValidate()
                    var
                        ExternalFacility: Record "External Facility";
                    begin
                        if ExternalFacility.Get(Rec."External Facility Code") then begin
                            Rec."External Facility Name" := ExternalFacility.Name;
                            Rec."External Facility Address" := ExternalFacility.Address;
                            Rec."External Facility Phone" := ExternalFacility."Phone No.";
                        end else begin
                            Rec."External Facility Name" := '';
                            Rec."External Facility Address" := '';
                            Rec."External Facility Phone" := '';
                        end;
                    end;
                }
                field("External Facility Name"; Rec."External Facility Name")
                {
                    ApplicationArea = All;
                    ToolTip = 'External facility name';
                    Editable = false;
                }
                field("External Facility Address"; Rec."External Facility Address")
                {
                    ApplicationArea = All;
                    ToolTip = 'External facility address';
                    Editable = false;
                }
                field("External Facility Phone"; Rec."External Facility Phone")
                {
                    ApplicationArea = All;
                    ToolTip = 'External facility phone';
                    Editable = false;
                }
                field("Contact Person"; Rec."Contact Person")
                {
                    ApplicationArea = All;
                    ToolTip = 'Contact person at facility';
                }
                field("Contact Phone"; Rec."Contact Phone")
                {
                    ApplicationArea = All;
                    ToolTip = 'Contact phone number';
                }
            }

            group(ReferralDetails)
            {
                Caption = 'Referral Details';

                field("Referral Reason"; Rec."Referral Reason")
                {
                    ApplicationArea = All;
                    ToolTip = 'Reason for external referral';
                    ShowMandatory = true;
                }
                field("Referral Specialty"; Rec."Referral Specialty")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specialty required';

                    // trigger OnValidate()
                    // var
                    //     MedicalSpecialty: Record "Medical Specialty";
                    // begin
                    //     if MedicalSpecialty.Get(Rec."Referral Specialty") then
                    //         Rec."Referral Specialty Description" := MedicalSpecialty.Description
                    //     else
                    //         Rec."Referral Specialty Description" := '';
                    // end;
                }
                field("Referral Specialty Description"; Rec."Referral Specialty Description")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specialty description';
                    Editable = false;
                }
                field(Urgency; Rec.Urgency)
                {
                    ApplicationArea = All;
                    ToolTip = 'Urgency of referral';
                    ShowMandatory = true;
                }
            }

            group(ClinicalInformation)
            {
                Caption = 'Clinical Information';

                field("Clinical Summary"; Rec."Clinical Summary")
                {
                    ApplicationArea = All;
                    ToolTip = 'Clinical summary and history';
                    MultiLine = true;
                }
                field("Reason for Referral"; Rec."Reason for Referral")
                {
                    ApplicationArea = All;
                    ToolTip = 'Detailed reason for referral';
                    MultiLine = true;
                }
                field("Relevant Findings"; Rec."Relevant Findings")
                {
                    ApplicationArea = All;
                    ToolTip = 'Relevant clinical findings';
                    MultiLine = true;
                }
                field("Treatment Given"; Rec."Treatment Given")
                {
                    ApplicationArea = All;
                    ToolTip = 'Treatment given so far';
                    MultiLine = true;
                }
                field("Current Medications"; Rec."Current Medications")
                {
                    ApplicationArea = All;
                    ToolTip = 'Current medications';
                    MultiLine = true;
                }
                field(Allergies; Rec.Allergies)
                {
                    ApplicationArea = All;
                    ToolTip = 'Patient allergies';
                    MultiLine = true;
                }
                field("Investigation Results"; Rec."Investigation Results")
                {
                    ApplicationArea = All;
                    ToolTip = 'Relevant investigation results';
                    MultiLine = true;
                }
                field("Specific Questions"; Rec."Specific Questions")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specific questions for receiving facility';
                    MultiLine = true;
                }
            }

            group(Logistics)
            {
                Caption = 'Logistics & Coordination';

                field("Medical Records Sent"; Rec."Medical Records Sent")
                {
                    ApplicationArea = All;
                    ToolTip = 'Medical records sent to facility';
                }
                field("Records Sent Date"; Rec."Records Sent Date")
                {
                    ApplicationArea = All;
                    ToolTip = 'Date records were sent';
                    Visible = Rec."Medical Records Sent";
                }
                field("Transportation Arranged"; Rec."Transportation Arranged")
                {
                    ApplicationArea = All;
                    ToolTip = 'Transportation arranged for patient';
                }
                field("Transportation Type"; Rec."Transportation Type")
                {
                    ApplicationArea = All;
                    ToolTip = 'Type of transportation';
                    Visible = Rec."Transportation Arranged";
                }
                field("Appointment Date"; Rec."Appointment Date")
                {
                    ApplicationArea = All;
                    ToolTip = 'Scheduled appointment date';
                }
                field("Appointment Time"; Rec."Appointment Time")
                {
                    ApplicationArea = All;
                    ToolTip = 'Scheduled appointment time';
                }
            }

            group(Financial)
            {
                Caption = 'Financial Information';

                field("Insurance Coverage"; Rec."Insurance Coverage")
                {
                    ApplicationArea = All;
                    ToolTip = 'Insurance coverage confirmed';
                }
                field("Insurance Authorization No."; Rec."Insurance Authorization No.")
                {
                    ApplicationArea = All;
                    ToolTip = 'Insurance authorization number';
                    Visible = Rec."Insurance Coverage";
                }
                field("Estimated Cost"; Rec."Estimated Cost")
                {
                    ApplicationArea = All;
                    ToolTip = 'Estimated cost of treatment';
                }
                field("Patient Accepted"; Rec."Patient Accepted")
                {
                    ApplicationArea = All;
                    ToolTip = 'Patient accepted the referral';
                }
            }

            group(FollowUp)
            {
                Caption = 'Follow-up & Outcome';
                Visible = Rec.Status = Rec.Status::Completed;

                field("Follow-up Required"; Rec."Follow-up Required")
                {
                    ApplicationArea = All;
                    ToolTip = 'Follow-up care required';
                }
                field("Follow-up Date"; Rec."Follow-up Date")
                {
                    ApplicationArea = All;
                    ToolTip = 'Follow-up appointment date';
                    Visible = Rec."Follow-up Required";
                }
                field("Outcome Notes"; Rec."Outcome Notes")
                {
                    ApplicationArea = All;
                    ToolTip = 'Outcome and recommendations';
                    MultiLine = true;
                }
                field("External Reference No."; Rec."External Reference No.")
                {
                    ApplicationArea = All;
                    ToolTip = 'Reference number from external facility';
                }
            }
        }
    }

    actions
    {
        area(Processing)
        {
            action(SubmitReferral)
            {
                ApplicationArea = All;
                Caption = 'Submit Referral';
                Image = SendTo;
                Promoted = true;
                PromotedCategory = Process;
                PromotedIsBig = true;
                ToolTip = 'Submit referral to external facility';
                Enabled = Rec.Status = Rec.Status::Draft;

                trigger OnAction()
                begin
                    if Rec."External Facility Code" = '' then
                        Error('Please select an external facility first.');

                    if Confirm('Submit this referral to %1?', true, Rec."External Facility Name") then begin
                        Rec.Status := Rec.Status::Submitted;
                        Rec.Modify(true);
                        Message('Referral %1 submitted to %2.', Rec."External Referral No.", Rec."External Facility Name");
                    end;
                end;
            }

            action(MarkAsAccepted)
            {
                ApplicationArea = All;
                Caption = 'Mark as Accepted';
                Image = Approve;
                Promoted = true;
                PromotedCategory = Process;
                ToolTip = 'Mark referral as accepted by facility';
                Enabled = Rec.Status = Rec.Status::Submitted;

                trigger OnAction()
                begin
                    if Confirm('Mark referral as accepted by external facility?', true) then begin
                        Rec.Status := Rec.Status::Accepted;
                        Rec.Modify(true);
                        Message('Referral %1 marked as accepted.', Rec."External Referral No.");
                    end;
                end;
            }

            action(CompleteReferral)
            {
                ApplicationArea = All;
                Caption = 'Complete Referral';
                Image = Complete;
                Promoted = true;
                PromotedCategory = Process;
                ToolTip = 'Mark referral as completed';
                Enabled = Rec.Status = Rec.Status::"In Progress";

                trigger OnAction()
                begin
                    if Confirm('Mark referral as completed?', true) then begin
                        Rec.Status := Rec.Status::Completed;
                        Rec.Modify(true);
                        Message('Referral %1 marked as completed.', Rec."External Referral No.");
                    end;
                end;
            }

            action(PrintReferralLetter)
            {
                ApplicationArea = All;
                Caption = 'Print Referral Letter';
                Image = Print;
                Promoted = true;
                PromotedCategory = Report;
                ToolTip = 'Print external referral letter';

                trigger OnAction()
                begin
                    // Report.Run(Report::"External Referral Letter", true, false, Rec);
                    Message('External referral letter printed for %1.', Rec."External Referral No.");
                end;
            }

            action(SendMedicalRecords)
            {
                ApplicationArea = All;
                Caption = 'Send Medical Records';
                Image = SendEmail;
                Promoted = true;
                PromotedCategory = Process;
                ToolTip = 'Send medical records to external facility';

                trigger OnAction()
                begin
                    Rec."Medical Records Sent" := true;
                    Rec."Records Sent Date" := Today;
                    Rec.Modify(true);
                    Message('Medical records marked as sent for referral %1.', Rec."External Referral No.");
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

            action(ViewExternalFacilities)
            {
                ApplicationArea = All;
                Caption = 'External Facilities';
                Image = List;
                Promoted = true;
                PromotedCategory = Process;
                ToolTip = 'View list of external facilities';
                RunObject = page "External Facility List";
            }
        }
    }
}