page 50358 "Specialist Referral Card"
{
    PageType = Card;
    ApplicationArea = All;
    UsageCategory = Documents;
    SourceTable = "Specialist Referral";
    Caption = 'Specialist Referral';
    DelayedInsert = true;

    layout
    {
        area(Content)
        {
            group(General)
            {
                Caption = 'General Information';

                field("Referral No."; Rec."Referral No.")
                {
                    ApplicationArea = All;
                    ToolTip = 'Referral number';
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

            group(SpecialistDetails)
            {
                Caption = 'Specialist Details';

                field("Specialty Code"; Rec."Specialty Code")
                {
                    ApplicationArea = All;
                    ToolTip = 'Medical specialty required';
                    ShowMandatory = true;

                    // trigger OnValidate()
                    // var
                    //     MedicalSpecialty: Record "Medical Specialty";
                    // begin
                    //     if MedicalSpecialty.Get(Rec."Specialty Code") then
                    //         Rec."Specialty Description" := MedicalSpecialty.Description
                    //     else
                    //         Rec."Specialty Description" := '';
                    // end;
                }
                field("Specialty Description"; Rec."Specialty Description")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specialty description';
                    Editable = false;
                }
                field("Referred Doctor ID"; Rec."Referred Doctor ID")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specific doctor to refer to';

                    trigger OnValidate()
                    var
                        Doctor: Record Doctor;
                    begin
                        if Doctor.Get(Rec."Referred Doctor ID") then
                            Rec."Referred Doctor Name" := Doctor.Name
                        else
                            Rec."Referred Doctor Name" := '';
                    end;
                }
                field("Referred Doctor Name"; Rec."Referred Doctor Name")
                {
                    ApplicationArea = All;
                    ToolTip = 'Referred doctor name';
                    Editable = false;
                }
            }

            group(ClinicalInformation)
            {
                Caption = 'Clinical Information';

                field(Urgency; Rec.Urgency)
                {
                    ApplicationArea = All;
                    ToolTip = 'Urgency of referral';
                    ShowMandatory = true;
                }
                field("Reason for Referral"; Rec."Reason for Referral")
                {
                    ApplicationArea = All;
                    ToolTip = 'Primary reason for referral';
                    MultiLine = true;
                }
                field("Clinical Summary"; Rec."Clinical Summary")
                {
                    ApplicationArea = All;
                    ToolTip = 'Clinical summary and history';
                    MultiLine = true;
                }
                field("Relevant Findings"; Rec."Relevant Findings")
                {
                    ApplicationArea = All;
                    ToolTip = 'Relevant clinical findings';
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
                    ToolTip = 'Specific questions for specialist';
                    MultiLine = true;
                }
            }

            group(Appointment)
            {
                Caption = 'Appointment Details';
                Visible = Rec.Status = Rec.Status::Scheduled;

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

            group(Outcome)
            {
                Caption = 'Referral Outcome';
                Visible = Rec.Status = Rec.Status::Completed;

                field("Specialist Notes"; Rec."Specialist Notes")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specialist assessment notes';
                    MultiLine = true;
                }
                field(Recommendations; Rec.Recommendations)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specialist recommendations';
                    MultiLine = true;
                }
                field("Follow-up Required"; Rec."Follow-up Required")
                {
                    ApplicationArea = All;
                    ToolTip = 'Follow-up care required';
                }
                field("Follow-up Instructions"; Rec."Follow-up Instructions")
                {
                    ApplicationArea = All;
                    ToolTip = 'Follow-up instructions';
                    MultiLine = true;
                }
            }
        }
    }

    actions
    {
        area(Processing)
        {
            action(ScheduleAppointment)
            {
                ApplicationArea = All;
                Caption = 'Schedule Appointment';
                Image = Calendar;
                Promoted = true;
                PromotedCategory = Process;
                PromotedIsBig = true;
                ToolTip = 'Schedule appointment with specialist';
                Enabled = Rec.Status = Rec.Status::Pending;

                trigger OnAction()
                begin
                    if Rec."Referred Doctor ID" = '' then
                        Error('Please select a referred doctor first.');

                    if Confirm('Schedule appointment for this referral?', true) then begin
                        Rec.Status := Rec.Status::Scheduled;
                        Rec.Modify(true);
                        Message('Appointment scheduled for referral %1.', Rec."Referral No.");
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
                Enabled = Rec.Status = Rec.Status::Scheduled;

                trigger OnAction()
                begin
                    if Confirm('Mark referral as completed?', true) then begin
                        Rec.Status := Rec.Status::Completed;
                        Rec."Completed Date" := Today;
                        Rec.Modify(true);
                        Message('Referral %1 marked as completed.', Rec."Referral No.");
                    end;
                end;
            }

            action(PrintReferral)
            {
                ApplicationArea = All;
                Caption = 'Print Referral';
                Image = Print;
                Promoted = true;
                PromotedCategory = Report;
                ToolTip = 'Print referral form';

                trigger OnAction()
                begin
                    // Report.Run(Report::"Specialist Referral Form", true, false, Rec);
                    Message('Referral form printed for %1.', Rec."Referral No.");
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
        }
    }
}