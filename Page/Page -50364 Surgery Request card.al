page 50364 "Surgery Request Card"
{
    PageType = Card;
    ApplicationArea = All;
    UsageCategory = Documents;
    SourceTable = "Surgery Request";
    Caption = 'Surgery Request';
    DelayedInsert = true;

    layout
    {
        area(Content)
        {
            group(General)
            {
                Caption = 'General Information';

                field("Surgery Request No."; Rec."Surgery Request No.")
                {
                    ApplicationArea = All;
                    ToolTip = 'Surgery request number';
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
                field("Requesting Doctor ID"; Rec."Requesting Doctor ID")
                {
                    ApplicationArea = All;
                    ToolTip = 'Requesting doctor';
                    Editable = false;
                }
                field("Requesting Doctor Name"; Rec."Requesting Doctor Name")
                {
                    ApplicationArea = All;
                    ToolTip = 'Requesting doctor name';
                    Editable = false;
                }
            }

            group(SurgeryDetails)
            {
                Caption = 'Surgery Details';

                field("Surgery Type"; Rec."Surgery Type")
                {
                    ApplicationArea = All;
                    ToolTip = 'Type of surgery';
                    ShowMandatory = true;
                }
                field("Surgery Priority"; Rec."Surgery Priority")
                {
                    ApplicationArea = All;
                    ToolTip = 'Surgery priority';
                    ShowMandatory = true;
                }
                field("Procedure Code"; Rec."Procedure Code")
                {
                    ApplicationArea = All;
                    ToolTip = 'Surgical procedure code';
                    ShowMandatory = true;

                    trigger OnValidate()
                    var
                        SurgicalProcedure: Record "Surgical Procedure";
                    begin
                        if SurgicalProcedure.Get(Rec."Procedure Code") then begin
                            Rec."Procedure Description" := SurgicalProcedure.Description;
                            Rec."Procedure Category" := SurgicalProcedure."Procedure Category";
                            Rec."Estimated Duration" := SurgicalProcedure."Estimated Duration";
                            Rec."Anesthesia Type" := SurgicalProcedure."Standard Anesthesia";
                        end;
                    end;
                }
                field("Procedure Description"; Rec."Procedure Description")
                {
                    ApplicationArea = All;
                    ToolTip = 'Procedure description';
                    Editable = false;
                }
                field("Procedure Category"; Rec."Procedure Category")
                {
                    ApplicationArea = All;
                    ToolTip = 'Procedure category';
                    Editable = false;
                }
                field("Estimated Duration"; Rec."Estimated Duration")
                {
                    ApplicationArea = All;
                    ToolTip = 'Estimated duration in minutes';
                }
                field("Anesthesia Type"; Rec."Anesthesia Type")
                {
                    ApplicationArea = All;
                    ToolTip = 'Type of anesthesia required';
                }
            }

            group(RequestedTeam)
            {
                Caption = 'Requested Surgical Team';

                field("Requested Surgeon ID"; Rec."Requested Surgeon ID")
                {
                    ApplicationArea = All;
                    ToolTip = 'Requested surgeon';

                    trigger OnValidate()
                    var
                        Doctor: Record Doctor;
                    begin
                        if Doctor.Get(Rec."Requested Surgeon ID") then
                            Rec."Requested Surgeon Name" := Doctor.Name
                        else
                            Rec."Requested Surgeon Name" := '';
                    end;
                }
                field("Requested Surgeon Name"; Rec."Requested Surgeon Name")
                {
                    ApplicationArea = All;
                    ToolTip = 'Requested surgeon name';
                    Editable = false;
                }
                field("Requested Anesthesiologist ID"; Rec."Requested Anesthesiologist ID")
                {
                    ApplicationArea = All;
                    ToolTip = 'Requested anesthesiologist';

                    trigger OnValidate()
                    var
                        Doctor: Record Doctor;
                    begin
                        if Doctor.Get(Rec."Requested Anesthesiologist ID") then
                            Rec."Requested Anesthesiologist Name" := Doctor.Name
                        else
                            Rec."Requested Anesthesiologist Name" := '';
                    end;
                }
                field("Requested Anesthesiologist Name"; Rec."Requested Anesthesiologist Name")
                {
                    ApplicationArea = All;
                    ToolTip = 'Requested anesthesiologist name';
                    Editable = false;
                }
                field("Requested Theater"; Rec."Requested Theater")
                {
                    ApplicationArea = All;
                    ToolTip = 'Requested operating theater';


                }
                field("Requested Theater Name"; Rec."Requested Theater Name")
                {
                    ApplicationArea = All;
                    ToolTip = 'Requested theater name';
                    Editable = false;
                }
                field("Requested Date"; Rec."Requested Date")
                {
                    ApplicationArea = All;
                    ToolTip = 'Requested surgery date';
                }
                field("Requested Time"; Rec."Requested Time")
                {
                    ApplicationArea = All;
                    ToolTip = 'Requested surgery time';
                }
            }

            group(ClinicalInformation)
            {
                Caption = 'Clinical Information';

                field(Diagnosis; Rec.Diagnosis)
                {
                    ApplicationArea = All;
                    ToolTip = 'Primary diagnosis';
                }
                field("Clinical Indication"; Rec."Clinical Indication")
                {
                    ApplicationArea = All;
                    ToolTip = 'Clinical indication for surgery';
                    MultiLine = true;
                }
                field("Pre-op Assessment"; Rec."Pre-op Assessment")
                {
                    ApplicationArea = All;
                    ToolTip = 'Pre-operative assessment';
                    MultiLine = true;
                }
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
                field("Lab Results"; Rec."Lab Results")
                {
                    ApplicationArea = All;
                    ToolTip = 'Relevant lab results';
                    MultiLine = true;
                }
                field("Imaging Results"; Rec."Imaging Results")
                {
                    ApplicationArea = All;
                    ToolTip = 'Relevant imaging results';
                    MultiLine = true;
                }
                field("Special Requirements"; Rec."Special Requirements")
                {
                    ApplicationArea = All;
                    ToolTip = 'Special surgical requirements';
                    MultiLine = true;
                }
            }

            group(Preparations)
            {
                Caption = 'Pre-operative Preparations';

                field("Consent Obtained"; Rec."Consent Obtained")
                {
                    ApplicationArea = All;
                    ToolTip = 'Surgical consent obtained';
                }
                field("Consent Date"; Rec."Consent Date")
                {
                    ApplicationArea = All;
                    ToolTip = 'Date consent was obtained';
                    Visible = Rec."Consent Obtained";
                }
                field("Blood Crossmatched"; Rec."Blood Crossmatched")
                {
                    ApplicationArea = All;
                    ToolTip = 'Blood crossmatched and ready';
                }
                field("Blood Units Required"; Rec."Blood Units Required")
                {
                    ApplicationArea = All;
                    ToolTip = 'Blood units required';
                    Visible = Rec."Blood Crossmatched";
                }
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

            group(Scheduling)
            {
                Caption = 'Scheduling';
                Visible = Rec.Status >= Rec.Status::Approved;

                field("Scheduled Date"; Rec."Scheduled Date")
                {
                    ApplicationArea = All;
                    ToolTip = 'Scheduled surgery date';
                }
                field("Scheduled Time"; Rec."Scheduled Time")
                {
                    ApplicationArea = All;
                    ToolTip = 'Scheduled surgery time';
                }
                field("Assigned Surgeon ID"; Rec."Assigned Surgeon ID")
                {
                    ApplicationArea = All;
                    ToolTip = 'Assigned surgeon';

                    trigger OnValidate()
                    var
                        Doctor: Record Doctor;
                    begin
                        if Doctor.Get(Rec."Assigned Surgeon ID") then
                            Rec."Assigned Surgeon Name" := Doctor.Name
                        else
                            Rec."Assigned Surgeon Name" := '';
                    end;
                }
                field("Assigned Surgeon Name"; Rec."Assigned Surgeon Name")
                {
                    ApplicationArea = All;
                    ToolTip = 'Assigned surgeon name';
                    Editable = false;
                }
                field("Assigned Anesthesiologist ID"; Rec."Assigned Anesthesiologist ID")
                {
                    ApplicationArea = All;
                    ToolTip = 'Assigned anesthesiologist';

                    trigger OnValidate()
                    var
                        Doctor: Record Doctor;
                    begin
                        if Doctor.Get(Rec."Assigned Anesthesiologist ID") then
                            Rec."Assigned Anesthesiologist Name" := Doctor.Name
                        else
                            Rec."Assigned Anesthesiologist Name" := '';
                    end;
                }
                field("Assigned Anesthesiologist Name"; Rec."Assigned Anesthesiologist Name")
                {
                    ApplicationArea = All;
                    ToolTip = 'Assigned anesthesiologist name';
                    Editable = false;
                }
                field("Assigned Theater"; Rec."Assigned Theater")
                {
                    ApplicationArea = All;
                    ToolTip = 'Assigned operating theater';


                }
                field("Assigned Theater Name"; Rec."Assigned Theater Name")
                {
                    ApplicationArea = All;
                    ToolTip = 'Assigned theater name';
                    Editable = false;
                }
            }

            group(SurgeryExecution)
            {
                Caption = 'Surgery Execution';
                Visible = Rec.Status >= Rec.Status::"In Progress";

                field("Actual Start DateTime"; Rec."Actual Start DateTime")
                {
                    ApplicationArea = All;
                    ToolTip = 'Actual surgery start time';
                }
                field("Actual End DateTime"; Rec."Actual End DateTime")
                {
                    ApplicationArea = All;
                    ToolTip = 'Actual surgery end time';
                }
                field("Surgery Outcome"; Rec."Surgery Outcome")
                {
                    ApplicationArea = All;
                    ToolTip = 'Surgery outcome';
                }
                field(Complications; Rec.Complications)
                {
                    ApplicationArea = All;
                    ToolTip = 'Any complications encountered';
                    MultiLine = true;
                    Visible = Rec."Surgery Outcome" = Rec."Surgery Outcome"::Complications;
                }
                field("Post-op Instructions"; Rec."Post-op Instructions")
                {
                    ApplicationArea = All;
                    ToolTip = 'Post-operative instructions';
                    MultiLine = true;
                }
            }
        }
    }

    actions
    {
        area(Processing)
        {
            action(ApproveSurgery)
            {
                ApplicationArea = All;
                Caption = 'Approve Surgery';
                Image = Approve;
                Promoted = true;
                PromotedCategory = Process;
                PromotedIsBig = true;
                ToolTip = 'Approve this surgery request';
                Enabled = Rec.Status = Rec.Status::Pending;

                trigger OnAction()
                begin
                    if Confirm('Approve this surgery request?', true) then begin
                        Rec.Status := Rec.Status::Approved;
                        Rec."Approved By" := UserId;
                        Rec."Approval Date" := Today;
                        Rec.Modify(true);
                        Message('Surgery request %1 approved.', Rec."Surgery Request No.");
                    end;
                end;
            }

            action(ScheduleSurgery)
            {
                ApplicationArea = All;
                Caption = 'Schedule Surgery';
                Image = Calendar;
                Promoted = true;
                PromotedCategory = Process;
                ToolTip = 'Schedule the surgery';
                Enabled = Rec.Status = Rec.Status::Approved;

                trigger OnAction()
                begin
                    if (Rec."Assigned Surgeon ID" = '') or (Rec."Assigned Theater" = '') then
                        Error('Please assign a surgeon and theater first.');

                    Rec.Status := Rec.Status::Scheduled;
                    Rec.Modify(true);
                    Message('Surgery scheduled for request %1.', Rec."Surgery Request No.");
                end;
            }
        }
    }
}