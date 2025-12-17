page 50354 "Admission Referral Card"
{
    PageType = Card;
    ApplicationArea = All;
    UsageCategory = Documents;
    SourceTable = "Admission Referral";
    Caption = 'Admission Referral';
    DelayedInsert = true;

    layout
    {
        area(Content)
        {
            group(General)
            {
                Caption = 'General Information';

                field("Admission Referral No."; Rec."Admission Referral No.")
                {
                    ApplicationArea = All;
                    ToolTip = 'Admission referral number';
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
                            Rec.Diagnosis := Visit."Primary Diagnosis";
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

            group(AdmissionDetails)
            {
                Caption = 'Admission Details';

                field("Admission Type"; Rec."Admission Type")
                {
                    ApplicationArea = All;
                    ToolTip = 'Type of admission';
                    ShowMandatory = true;
                }
                field("Admission Priority"; Rec."Admission Priority")
                {
                    ApplicationArea = All;
                    ToolTip = 'Admission priority';
                    ShowMandatory = true;
                }
                field("Requested Ward"; Rec."Requested Ward")
                {
                    ApplicationArea = All;
                    ToolTip = 'Requested ward for admission';

                    // trigger OnValidate()
                    // var
                    //     Ward: Record Ward;
                    // begin
                    //     if Ward.Get(Rec."Requested Ward") then
                    //         Rec."Requested Ward Name" := Ward.Name
                    //     else
                    //         Rec."Requested Ward Name" := '';
                    // end;
                }
                field("Requested Ward Name"; Rec."Requested Ward Name")
                {
                    ApplicationArea = All;
                    ToolTip = 'Requested ward name';
                    Editable = false;
                }
                field("Requested Bed"; Rec."Requested Bed")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specific bed requested';
                }
                field("Estimated LOS"; Rec."Estimated LOS")
                {
                    ApplicationArea = All;
                    ToolTip = 'Estimated length of stay in days';
                }
            }

            group(ClinicalInformation)
            {
                Caption = 'Clinical Information';

                field("Reason for Admission"; Rec."Reason for Admission")
                {
                    ApplicationArea = All;
                    ToolTip = 'Primary reason for admission';
                    MultiLine = true;
                }
                field("Clinical Justification"; Rec."Clinical Justification")
                {
                    ApplicationArea = All;
                    ToolTip = 'Clinical justification for admission';
                    MultiLine = true;
                }
                field(Diagnosis; Rec.Diagnosis)
                {
                    ApplicationArea = All;
                    ToolTip = 'Primary diagnosis';
                }
                field("Current Condition"; Rec."Current Condition")
                {
                    ApplicationArea = All;
                    ToolTip = 'Current patient condition';
                    MultiLine = true;
                }
                field("Vital Signs"; Rec."Vital Signs")
                {
                    ApplicationArea = All;
                    ToolTip = 'Current vital signs';
                    MultiLine = true;
                }
                field("Treatment Given"; Rec."Treatment Given")
                {
                    ApplicationArea = All;
                    ToolTip = 'Treatment given so far';
                    MultiLine = true;
                }
                field("Investigation Results"; Rec."Investigation Results")
                {
                    ApplicationArea = All;
                    ToolTip = 'Relevant investigation results';
                    MultiLine = true;
                }
            }

            group(PatientDetails)
            {
                Caption = 'Patient Specific Details';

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
                field("Special Instructions"; Rec."Special Instructions")
                {
                    ApplicationArea = All;
                    ToolTip = 'Special care instructions';
                    MultiLine = true;
                }
                field("Isolation Required"; Rec."Isolation Required")
                {
                    ApplicationArea = All;
                    ToolTip = 'Isolation precautions required';
                }
                field("Isolation Type"; Rec."Isolation Type")
                {
                    ApplicationArea = All;
                    ToolTip = 'Type of isolation required';
                    Visible = Rec."Isolation Required";
                }
            }

            group(Insurance)
            {
                Caption = 'Insurance Information';

                field("Insurance Preauthorization"; Rec."Insurance Preauthorization")
                {
                    ApplicationArea = All;
                    ToolTip = 'Insurance preauthorization obtained';
                }
                field("Insurance Authorization No."; Rec."Insurance Authorization No.")
                {
                    ApplicationArea = All;
                    ToolTip = 'Insurance authorization number';
                    Visible = Rec."Insurance Preauthorization";
                }
            }

            group(Approval)
            {
                Caption = 'Approval Details';
                Visible = Rec.Status >= Rec.Status::Approved;

                field("Approved By"; Rec."Approved By")
                {
                    ApplicationArea = All;
                    ToolTip = 'Who approved the admission';
                    Editable = false;
                }
                field("Approval Date"; Rec."Approval Date")
                {
                    ApplicationArea = All;
                    ToolTip = 'Approval date';
                    Editable = false;
                }
                field("Approval Time"; Rec."Approval Time")
                {
                    ApplicationArea = All;
                    ToolTip = 'Approval time';
                    Editable = false;
                }
                field("Rejection Reason"; Rec."Rejection Reason")
                {
                    ApplicationArea = All;
                    ToolTip = 'Reason for rejection';
                    Visible = Rec.Status = Rec.Status::Rejected;
                }
            }

            group(BedAssignment)
            {
                Caption = 'Bed Assignment';
                Visible = Rec.Status >= Rec.Status::"Bed Assigned";

                field("Assigned Ward"; Rec."Assigned Ward")
                {
                    ApplicationArea = All;
                    ToolTip = 'Assigned ward';

                    // trigger OnValidate()
                    // var
                    //     Ward: Record Ward;
                    // begin
                    //     if Ward.Get(Rec."Assigned Ward") then
                    //         Rec."Assigned Ward Name" := Ward.Name
                    //     else
                    //         Rec."Assigned Ward Name" := '';
                    // end;
                }
                field("Assigned Ward Name"; Rec."Assigned Ward Name")
                {
                    ApplicationArea = All;
                    ToolTip = 'Assigned ward name';
                    Editable = false;
                }
                field("Assigned Bed"; Rec."Assigned Bed")
                {
                    ApplicationArea = All;
                    ToolTip = 'Assigned bed';
                }
                field("Admission DateTime"; Rec."Admission DateTime")
                {
                    ApplicationArea = All;
                    ToolTip = 'Actual admission date and time';
                }
            }
        }
    }

    actions
    {
        area(Processing)
        {
            action(ApproveAdmission)
            {
                ApplicationArea = All;
                Caption = 'Approve Admission';
                Image = Approve;
                Promoted = true;
                PromotedCategory = Process;
                PromotedIsBig = true;
                ToolTip = 'Approve this admission referral';
                Enabled = Rec.Status = Rec.Status::Pending;

                trigger OnAction()
                begin
                    if Confirm('Approve this admission referral?', true) then begin
                        Rec.Status := Rec.Status::Approved;
                        Rec."Approved By" := UserId;
                        Rec."Approval Date" := Today;
                        Rec."Approval Time" := Time;
                        Rec.Modify(true);
                        Message('Admission referral %1 approved.', Rec."Admission Referral No.");
                    end;
                end;
            }

            action(RejectAdmission)
            {
                ApplicationArea = All;
                Caption = 'Reject Admission';
                Image = Reject;
                Promoted = true;
                PromotedCategory = Process;
                ToolTip = 'Reject this admission referral';
                Enabled = Rec.Status = Rec.Status::Pending;

                trigger OnAction()
                var
                    RejectionReason: Text[250];
                begin
                    // if InputDialog('Rejection Reason', 'Enter reason for rejection:', RejectionReason) then begin
                    //     Rec.Status := Rec.Status::Rejected;
                    //     Rec."Rejection Reason" := CopyStr(RejectionReason, 1, 250);
                    //     Rec.Modify(true);
                    //     Message('Admission referral %1 rejected.', Rec."Admission Referral No.");
                    // end;
                end;
            }

            action(AssignBed)
            {
                ApplicationArea = All;
                Caption = 'Assign Bed';
                Image = Assign;
                Promoted = true;
                PromotedCategory = Process;
                ToolTip = 'Assign a bed to this admission';
                Enabled = Rec.Status = Rec.Status::Approved;

                trigger OnAction()
                begin
                    if Rec."Assigned Ward" = '' then
                        Error('Please assign a ward first.');

                    Rec.Status := Rec.Status::"Bed Assigned";
                    Rec.Modify(true);
                    Message('Bed assigned for admission referral %1.', Rec."Admission Referral No.");
                end;
            }

            action(CompleteAdmission)
            {
                ApplicationArea = All;
                Caption = 'Complete Admission';
                Image = Complete;
                Promoted = true;
                PromotedCategory = Process;
                ToolTip = 'Mark patient as admitted';
                Enabled = Rec.Status = Rec.Status::"Bed Assigned";

                trigger OnAction()
                begin
                    if Rec."Assigned Bed" = '' then
                        Error('Please assign a bed first.');

                    Rec.Status := Rec.Status::Admitted;
                    Rec."Admission DateTime" := CurrentDateTime;
                    Rec.Modify(true);
                    Message('Patient admitted via referral %1.', Rec."Admission Referral No.");
                end;
            }

            action(PrintAdmissionForm)
            {
                ApplicationArea = All;
                Caption = 'Print Admission Form';
                Image = Print;
                Promoted = true;
                PromotedCategory = Report;
                ToolTip = 'Print admission referral form';

                trigger OnAction()
                begin
                    // Report.Run(Report::"Admission Referral Form", true, false, Rec);
                    Message('Admission referral form printed for %1.', Rec."Admission Referral No.");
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

            action(ViewAvailableBeds)
            {
                ApplicationArea = All;
                Caption = 'View Available Beds';
                Image = List;
                Promoted = true;
                PromotedCategory = Process;
                ToolTip = 'View available beds in wards';

                // trigger OnAction()
                // var
                //     Bed: Record Bed;
                // begin
                //     Bed.SetRange(Status, Bed.Status::Available);
                //     Page.Run(Page::"Bed List", Bed);
                // end;
            }
        }
    }
}