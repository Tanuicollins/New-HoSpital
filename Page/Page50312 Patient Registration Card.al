page 50312 "Patient Registration Card"
{
    PageType = Card;
    ApplicationArea = All;
    UsageCategory = Documents;
    Caption = 'Patient Registration';
    SourceTable = "Patient Registration";
    DelayedInsert = true;

    layout
    {
        area(Content)
        {
            group(General)
            {
                Caption = 'General Information';
                field("Registration No."; Rec."Registration No.")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the registration number.';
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
                    end;
                }
                field("Patient Name"; Rec."Patient Name")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the patient name.';
                    ShowMandatory = true;
                }
                field("Registration Date"; Rec."Registration Date")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the registration date.';
                    ShowMandatory = true;
                }
                field(Status; Rec.Status)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the registration status.';
                    ShowMandatory = true;
                }
            }

            group(QueueDetails)
            {
                Caption = 'Queue Details';
                field("Queue Position"; Rec."Queue Position")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the position in the registration queue.';
                    Editable = false;
                }
                field("Estimated Wait Time"; Rec."Estimated Wait Time")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the estimated wait time in minutes.';
                    Editable = false;
                }
                field("Priority Code"; Rec."Priority Code")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the priority code for urgent cases.';

                    trigger OnValidate()
                    begin
                        UpdateQueuePosition();
                    end;
                }
            }

            group(MedicalInformation)
            {
                // Caption = 'Medical Information';
                // field("Medical Condition"; Rec."Medical Condition")
                // {
                //     ApplicationArea = All;
                //     ToolTip = 'Specifies the primary medical condition.';
                //     MultiLine = true;
                // }
                // field("Emergency Contact"; Rec."Emergency Contact")
                // {
                //     ApplicationArea = All;
                //     ToolTip = 'Specifies the emergency contact information.';
                // }
                // field("Insurance Provider"; Rec."Insurance Provider")
                // {
                //     ApplicationArea = All;
                //     ToolTip = 'Specifies the insurance provider.';
                // }
                // field("Policy Number"; Rec."Policy Number")
                // {
                //     ApplicationArea = All;
                //     ToolTip = 'Specifies the insurance policy number.';
                // }
            }

            group(AdditionalDetails)
            {
                // Caption = 'Additional Details';
                // field("Referring Physician"; Rec."Referring Physician")
                // {
                //     ApplicationArea = All;
                //     ToolTip = 'Specifies the referring physician.';
                // }
                // field("Department Code"; Rec."Department Code")
                // {
                //     ApplicationArea = All;
                //     ToolTip = 'Specifies the department for registration.';
                // }
                // field(Comments; Rec.Comments)
                // {
                //     ApplicationArea = All;
                //     ToolTip = 'Additional comments or notes.';
                //     MultiLine = true;
                // }
            }
        }
        area(FactBoxes)
        {
            // part(PatientInfo; "Patient Details FactBox")
            // {
            //     ApplicationArea = All;
            //     SubPageLink = "No." = field("Patient No.");
            // }
            // part(QueueStats; "Queue Statistics FactBox")
            // {
            //     ApplicationArea = All;
            //     SubPageLink = "Registration No." = field("Registration No.");
            // }
            systempart(Links; Links)
            {
                ApplicationArea = All;
            }
            systempart(Notes; Notes)
            {
                ApplicationArea = All;
            }
        }
    }

    actions
    {
        area(Processing)
        {
            group(Registration)
            {
                Caption = 'Registration';
                action(ProcessRegistration)
                {
                    ApplicationArea = All;
                    Caption = 'Process Registration';
                    Image = CompleteLine;
                    ToolTip = 'Mark this registration as processed.';
                    Promoted = true;
                    PromotedCategory = Process;
                    PromotedIsBig = true;

                    trigger OnAction()
                    begin
                        if Confirm('Mark this registration as processed?', true) then begin
                            Rec.Status := Rec.Status::Completed;
                            Rec.Modify();
                            Message('Registration %1 has been processed successfully.', Rec."Registration No.");
                        end;
                    end;
                }

                action(StartProcessing)
                {
                    ApplicationArea = All;
                    Caption = 'Start Processing';
                    Image = Start;
                    ToolTip = 'Start processing this registration.';
                    Promoted = true;
                    PromotedCategory = Process;

                    trigger OnAction()
                    begin
                        if Rec.Status = Rec.Status::Pending then begin
                            Rec.Status := Rec.Status::"In Progress";
                            Rec.Modify();
                            Message('Registration %1 is now in progress.', Rec."Registration No.");
                        end;
                    end;
                }

                action(CancelRegistration)
                {
                    ApplicationArea = All;
                    Caption = 'Cancel Registration';
                    Image = Cancel;
                    ToolTip = 'Cancel this registration.';
                    Promoted = true;
                    PromotedCategory = Process;

                    trigger OnAction()
                    begin
                        if Confirm('Cancel this registration?', false) then begin
                            Rec.Status := Rec.Status::Cancelled;
                            Rec.Modify();
                            Message('Registration %1 has been cancelled.', Rec."Registration No.");
                        end;
                    end;
                }
            }

            group(Priority)
            {
                Caption = 'Priority';
                action(AssignHighPriority)
                {
                    ApplicationArea = All;
                    Caption = 'High Priority';
                    Image = PriorityHigh;
                    ToolTip = 'Assign high priority to this registration.';
                    Promoted = true;
                    PromotedCategory = Category4;

                    trigger OnAction()
                    begin
                        Rec."Priority Code" := 'HIGH';
                        Rec.Modify();
                        UpdateQueuePosition();
                        Message('High priority assigned to registration %1.', Rec."Registration No.");
                    end;
                }

                action(AssignMediumPriority)
                {
                    ApplicationArea = All;
                    Caption = 'Medium Priority';
                    Image = Priority;
                    ToolTip = 'Assign medium priority to this registration.';
                    Promoted = true;
                    PromotedCategory = Category4;

                    trigger OnAction()
                    begin
                        Rec."Priority Code" := 'MEDIUM';
                        Rec.Modify();
                        UpdateQueuePosition();
                        Message('Medium priority assigned to registration %1.', Rec."Registration No.");
                    end;
                }

                action(AssignLowPriority)
                {
                    ApplicationArea = All;
                    Caption = 'Low Priority';
                    Image = PriorityLow;
                    ToolTip = 'Assign low priority to this registration.';
                    Promoted = true;
                    PromotedCategory = Category4;

                    trigger OnAction()
                    begin
                        Rec."Priority Code" := 'LOW';
                        Rec.Modify();
                        UpdateQueuePosition();
                        Message('Low priority assigned to registration %1.', Rec."Registration No.");
                    end;
                }
            }

            group(Navigation)
            {
                Caption = 'Navigation';
                action(OpenPatientCard)
                {
                    ApplicationArea = All;
                    Caption = 'Open Patient Card';
                    Image = ContactPerson;
                    ToolTip = 'Open the patient card for more details.';
                    Promoted = true;
                    PromotedCategory = Category5;

                    trigger OnAction()
                    var
                        Patient: Record Patient;
                    begin
                        if Patient.Get(Rec."Patient No.") then
                            Page.Run(Page::"Patient Card", Patient)
                        else
                            Message('Patient card not found for patient %1.', Rec."Patient No.");
                    end;
                }

                action(BackToQueue)
                {
                    ApplicationArea = All;
                    Caption = 'Back to Queue';
                    Image = Return;
                    ToolTip = 'Return to the registration queue.';
                    Promoted = true;
                    PromotedCategory = Category5;

                    trigger OnAction()
                    begin
                        CurrPage.Close();
                    end;
                }
            }
        }
    }

    var
    // PatientManagement: Codeunit "Patient Management";

    trigger OnNewRecord(BelowxRec: Boolean)
    begin
        Rec."Registration Date" := Today;
        Rec.Status := Rec.Status::Pending;
        Rec."Queue Position" := CalculateNextQueuePosition();
    end;

    trigger OnAfterGetCurrRecord()
    begin
        UpdateFactBoxes();
    end;

    trigger OnQueryClosePage(CloseAction: Action): Boolean
    begin
        if Rec.Status = Rec.Status::Pending then
            if not Confirm('Registration is still pending. Are you sure you want to close?', false) then
                exit(false);
    end;

    local procedure UpdatePatientDetails()
    var
        Patient: Record Patient;
    begin
        if Patient.Get(Rec."Patient No.") then begin
            Rec."Patient Name" := Patient.Name;
            // You can add more field mappings here as needed
        end else begin
            Rec."Patient Name" := '';
        end;
    end;

    local procedure UpdateQueuePosition()
    begin
        // This would typically call a codeunit to recalculate queue positions
        // based on priority and registration time
        if Rec."Priority Code" = 'HIGH' then
            Rec."Estimated Wait Time" := 5 // 5 minutes
        else if Rec."Priority Code" = 'MEDIUM' then
            Rec."Estimated Wait Time" := 15 // 15 minutes
        else
            Rec."Estimated Wait Time" := 30; // 30 minutes

        Rec.Modify();
    end;

    local procedure CalculateNextQueuePosition(): Integer
    var
        PatientRegistration: Record "Patient Registration";
    begin
        PatientRegistration.Reset();
        PatientRegistration.SetRange(Status, PatientRegistration.Status::Pending);
        if PatientRegistration.FindLast() then
            exit(PatientRegistration."Queue Position" + 1)
        else
            exit(1);
    end;

    local procedure UpdateFactBoxes()
    begin
        // CurrPage.PatientInfo.Page.Update();
        // CurrPage.QueueStats.Page.Update();
    end;
}