page 50314 "Appointment Card"
{
    PageType = Card;
    ApplicationArea = All;
    UsageCategory = Documents;
    SourceTable = "Appointment Header";
    Caption = 'Appointment Card';


    layout
    {
        area(Content)
        {
            group(AppointmentDetails)
            {
                Caption = 'Appointment Details';

                field("Appointment No."; Rec."Appointment No.")
                {
                    ApplicationArea = All;
                    ToolTip = 'Unique appointment identifier.';
                    ShowMandatory = true;
                    Style = Strong;
                }
                field("Patient No."; Rec."Patient No.")
                {
                    ApplicationArea = All;
                    ToolTip = 'Patient identification number.';
                    ShowMandatory = true;
                    TableRelation = Customer."No.";

                    trigger OnValidate()
                    begin
                        UpdatePatientDetails();
                        CurrPage.Update(true);
                    end;
                }
                field("Patient Name"; Rec."Patient Name")
                {
                    ApplicationArea = All;
                    ToolTip = 'Name of the patient.';
                    Editable = false;
                }
                field("Doctor ID"; Rec."Doctor ID")
                {
                    ApplicationArea = All;
                    ToolTip = 'Doctor assigned to the appointment.';
                    ShowMandatory = true;
                    TableRelation = Doctor."Doctor ID";

                    trigger OnValidate()
                    begin
                        UpdateDoctorDetails();
                        CurrPage.Update(true);
                    end;
                }
                field("Doctor Name"; Rec."Doctor Name")
                {
                    ApplicationArea = All;
                    ToolTip = 'Name of the doctor.';
                    Editable = false;
                }
                field("Appointment Date"; Rec."Appointment Date")
                {
                    ApplicationArea = All;
                    ToolTip = 'Date of the appointment.';
                    ShowMandatory = true;
                }
                field("Appointment Time"; Rec."Appointment Time")
                {
                    ApplicationArea = All;
                    ToolTip = 'Time of the appointment.';
                    ShowMandatory = true;
                }
                field("Appointment Type"; Rec."Appointment Type")
                {
                    ApplicationArea = All;
                    ToolTip = 'Type of appointment.';
                    ShowMandatory = true;
                }
                field("Appointment Duration"; Rec."Appointment Duration")
                {
                    ApplicationArea = All;
                    ToolTip = 'Scheduled duration in minutes.';
                    MinValue = 0;
                }
                field("Department Code"; Rec."Department Code")
                {
                    ApplicationArea = All;
                    ToolTip = 'Department for the appointment.';
                    // TableRelation = "Department".Code;
                }
                field("Room No."; Rec."Room No.")
                {
                    ApplicationArea = All;
                    ToolTip = 'Room assigned for the appointment.';
                    TableRelation = "Consultation Room"."Room No.";
                }
            }

            group(ClinicalInformation)
            {
                Caption = 'Clinical Information';
                Visible = Rec.Status >= Rec.Status::"Checked-In";

                field("Reason for Visit"; Rec."Reason for Visit")
                {
                    ApplicationArea = All;
                    ToolTip = 'Reason for the appointment.';
                    MultiLine = true;
                }
                // field("Chief Complaint"; Rec."Chief Complaint")
                // {
                //     ApplicationArea = All;
                //     ToolTip = 'Primary complaint or concern.';
                //     MultiLine = true;
                // }
                // field("Referral Source"; Rec."Referral Source")
                // {
                //     ApplicationArea = All;
                //     ToolTip = 'Source of referral if applicable.';
                // }
                // field("Previous Visit Date"; Rec."Previous Visit Date")
                // {
                //     ApplicationArea = All;
                //     ToolTip = 'Date of previous visit if follow-up.';
                // }
            }

            group(StatusTracking)
            {
                Caption = 'Status & Timing';
                field(Status; Rec.Status)
                {
                    ApplicationArea = All;
                    ToolTip = 'Current status of the appointment.';
                    StyleExpr = StatusStyle;
                    Editable = false;
                }
                // field("Scheduled DateTime"; Rec."Scheduled DateTime")
                // {
                //     ApplicationArea = All;
                //     ToolTip = 'When appointment was scheduled.';
                //     Editable = false;
                // }
                // field("Confirmed DateTime"; Rec."Confirmed DateTime")
                // {
                //     ApplicationArea = All;
                //     ToolTip = 'When appointment was confirmed.';
                //     Editable = false;
                // }
                // field("Check-In DateTime"; Rec."Check-In DateTime")
                // {
                //     ApplicationArea = All;
                //     ToolTip = 'When patient checked in.';
                //     Editable = false;
                // }
                // field("Start DateTime"; Rec."Start DateTime")
                // {
                //     ApplicationArea = All;
                //     ToolTip = 'When appointment started.';
                //     Editable = false;
                // }
                // field("End DateTime"; Rec."End DateTime")
                // {
                //     ApplicationArea = All;
                //     ToolTip = 'When appointment ended.';
                //     Editable = false;
                // }
                field("Actual Duration"; Rec."Actual Duration")
                {
                    ApplicationArea = All;
                    ToolTip = 'Actual duration in minutes.';
                    Editable = false;
                }
                // field("Wait Time"; Rec."Wait Time")
                // {
                //     ApplicationArea = All;
                //     ToolTip = 'Patient wait time in minutes.';
                //     Editable = false;
                //     StyleExpr = WaitTimeStyle;
                // }
            }

            group(Financial)
            {
                // Caption = 'Financial Information';
                // field("Insurance Covered"; Rec."Insurance Covered")
                // {
                //     ApplicationArea = All;
                //     ToolTip = 'Indicates if insurance covers this appointment.';
                // }
                // field("Insurance Provider"; Rec."Insurance Provider")
                // {
                //     ApplicationArea = All;
                //     ToolTip = 'Insurance provider name.';
                //     Visible = Rec."Insurance Covered";
                // }
                // field("Authorization No."; Rec."Authorization No.")
                // {
                //     ApplicationArea = All;
                //     ToolTip = 'Insurance authorization number.';
                //     Visible = Rec."Insurance Covered";
                // }
                // field("Co-Pay Amount"; Rec."Co-Pay Amount")
                // {
                //     ApplicationArea = All;
                //     ToolTip = 'Co-pay amount for the appointment.';
                // }
                // field("Total Charges"; Rec."Total Charges")
                // {
                //     ApplicationArea = All;
                //     ToolTip = 'Total charges for the appointment.';
                //     Editable = false;
                // }
                // field("Payment Status"; Rec."Payment Status")
                // {
                //     ApplicationArea = All;
                //     ToolTip = 'Payment status for the appointment.';
                //     Editable = false;
                // }
            }

            group(Communication)
            {
                // Caption = 'Communication & Notes';
                // field("Reminder Sent"; Rec."Reminder Sent")
                // {
                //     ApplicationArea = All;
                //     ToolTip = 'Indicates if reminder was sent.';
                //     Editable = false;
                // }
                // field("Reminder Date"; Rec."Reminder Date")
                // {
                //     ApplicationArea = All;
                //     ToolTip = 'Date reminder was sent.';
                //     Editable = false;
                // }
                // field("Confirmation Method"; Rec."Confirmation Method")
                // {
                //     ApplicationArea = All;
                //     ToolTip = 'Method used for confirmation.';
                // }
                // field("Cancellation Reason"; Rec."Cancellation Reason")
                // {
                //     ApplicationArea = All;
                //     ToolTip = 'Reason for cancellation if applicable.';
                //     Visible = Rec.Status = Rec.Status::Cancelled;
                //     MultiLine = true;
                // }
                // field("Clinical Notes"; Rec."Clinical Notes")
                // {
                //     ApplicationArea = All;
                //     ToolTip = 'Clinical notes from the appointment.';
                //     MultiLine = true;
                //     Visible = Rec.Status >= Rec.Status::"In Progress";
                // }
                // field("Follow-up Instructions"; Rec."Follow-up Instructions")
                // {
                //     ApplicationArea = All;
                //     ToolTip = 'Instructions for follow-up care.';
                //     MultiLine = true;
                //     Visible = Rec.Status = Rec.Status::Completed;
                // }
                // field("Next Appointment Date"; Rec."Next Appointment Date")
                // {
                //     ApplicationArea = All;
                //     ToolTip = 'Date for next appointment if scheduled.';
                //     Visible = Rec.Status = Rec.Status::Completed;
                // }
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
            group(AppointmentWorkflow)
            {
                Caption = 'Appointment Workflow';
                Image = Workflow;

                action(ConfirmAppointment)
                {
                    ApplicationArea = All;
                    Caption = 'Confirm Appointment';
                    Image = Confirm;
                    Promoted = true;
                    PromotedCategory = Process;
                    PromotedIsBig = true;
                    ToolTip = 'Confirm this appointment.';
                    // Enabled = Rec.Status = Rec.Status::Scheduled;

                    trigger OnAction()
                    begin
                        if Confirm('Confirm appointment for %1?', true, Rec."Patient Name") then begin
                            Rec.Status := Rec.Status::Confirmed;
                            // Rec."Confirmed DateTime" := CurrentDateTime;
                            Rec.Modify(true);
                            Message('Appointment confirmed for %1.', Rec."Patient Name");
                        end;
                    end;
                }

                action(CheckInPatient)
                {
                    ApplicationArea = All;
                    Caption = 'Check-In Patient';
                    Image = Check;
                    Promoted = true;
                    PromotedCategory = Process;
                    PromotedIsBig = true;
                    ToolTip = 'Check-in patient for appointment.';
                    // Enabled = Rec.Status in [Rec.Status::Scheduled, Rec.Status::Confirmed];

                    trigger OnAction()
                    begin
                        if Confirm('Check-in patient %1?', true, Rec."Patient Name") then begin
                            Rec.Status := Rec.Status::"Checked-In";
                            // Rec."Check-In DateTime" := CurrentDateTime;
                            Rec.Modify(true);
                            Message('Patient %1 checked in.', Rec."Patient Name");
                        end;
                    end;
                }

                action(StartAppointment)
                {
                    ApplicationArea = All;
                    Caption = 'Start Appointment';
                    Image = Start;
                    Promoted = true;
                    PromotedCategory = Process;
                    PromotedIsBig = true;
                    ToolTip = 'Start the appointment.';
                    // Enabled = Rec.Status = Rec.Status::"Checked-In";

                    trigger OnAction()
                    begin
                        if Confirm('Start appointment with %1?', true, Rec."Patient Name") then begin
                            Rec.Status := Rec.Status::"In Progress";
                            // Rec."Start DateTime" := CurrentDateTime;
                            Rec.Modify(true);
                            Message('Appointment started with %1.', Rec."Patient Name");
                        end;
                    end;
                }

                action(CompleteAppointment)
                {
                    ApplicationArea = All;
                    Caption = 'Complete Appointment';
                    Image = Complete;
                    Promoted = true;
                    PromotedCategory = Process;
                    PromotedIsBig = true;
                    ToolTip = 'Mark appointment as completed.';
                    // Enabled = Rec.Status = Rec.Status::"In Progress";

                    trigger OnAction()
                    begin
                        if Confirm('Complete appointment with %1?', true, Rec."Patient Name") then begin
                            Rec.Status := Rec.Status::Completed;
                            // Rec."End DateTime" := CurrentDateTime;
                            // CalculateActualDuration();
                            Rec.Modify(true);
                            Message('Appointment completed with %1.', Rec."Patient Name");
                        end;
                    end;
                }

                action(CancelAppointment)
                {
                    ApplicationArea = All;
                    Caption = 'Cancel Appointment';
                    Image = Cancel;
                    Promoted = true;
                    PromotedCategory = Process;
                    ToolTip = 'Cancel the appointment.';
                    // Enabled = Rec.Status in [Rec.Status::Scheduled, Rec.Status::Confirmed];

                    // trigger OnAction()
                    // var
                    //     CancelReason: Text[250];
                    // begin
                    //     if InputDialog('Cancellation Reason', 'Enter reason for cancellation:', CancelReason) then begin
                    //         Rec.Status := Rec.Status::Cancelled;
                    //         Rec."Cancellation Reason" := CopyStr(CancelReason, 1, 250);
                    //         Rec.Modify(true);
                    //         Message('Appointment cancelled. Reason: %1', CancelReason);
                    //     end;
                    // end;
                }

                action(MarkAsNoShow)
                {
                    ApplicationArea = All;
                    Caption = 'Mark as No Show';
                    Image = CancelLine;
                    Promoted = true;
                    PromotedCategory = Process;
                    ToolTip = 'Mark appointment as no show.';
                    // Enabled = Rec.Status in [Rec.Status::Scheduled, Rec.Status::Confirmed];

                    trigger OnAction()
                    begin
                        if Confirm('Mark appointment as no show for %1?', true, Rec."Patient Name") then begin
                            Rec.Status := Rec.Status::"No Show";
                            Rec.Modify(true);
                            Message('Appointment marked as no show for %1.', Rec."Patient Name");
                        end;
                    end;
                }
            }

            group(CommunicationActions)
            {
                Caption = 'Communication';
                Image = Email;

                action(SendReminder)
                {
                    ApplicationArea = All;
                    Caption = 'Send Reminder';
                    Image = Email;
                    Promoted = true;
                    PromotedCategory = Process;
                    ToolTip = 'Send appointment reminder to patient.';
                    Enabled = not Rec."Reminder Sent";

                    trigger OnAction()
                    begin
                        Rec."Reminder Sent" := true;
                        // Rec."Reminder Date" := Today;
                        Rec.Modify(true);
                        Message('Appointment reminder sent to %1.', Rec."Patient Name");
                    end;
                }

                action(Reschedule)
                {
                    ApplicationArea = All;
                    Caption = 'Reschedule';
                    Image = ChangeDate;
                    Promoted = true;
                    PromotedCategory = Process;
                    ToolTip = 'Reschedule this appointment.';

                    // trigger OnAction()
                    // var
                    //     NewDate: Date;
                    //     NewTime: Time;
                    // begin
                    //     if InputDialog('Reschedule Appointment', 'Enter new appointment date (YYYY-MM-DD):', Format(NewDate)) then begin
                    //         if InputDialog('Reschedule Appointment', 'Enter new appointment time (HH:MM):', Format(NewTime)) then begin
                    //             Rec."Appointment Date" := NewDate;
                    //             Rec."Appointment Time" := NewTime;
                    //             Rec.Status := Rec.Status::Scheduled;
                    //             Rec.Modify(true);
                    //             Message('Appointment rescheduled to %1 %2.', NewDate, NewTime);
                    //         end;
                    //     end;
                    // end;
                }
            }

            action(CreateFollowUp)
            {
                ApplicationArea = All;
                Caption = 'Create Follow-up';
                Image = CreateDocument;
                Promoted = true;
                PromotedCategory = Process;
                ToolTip = 'Create follow-up appointment.';
                // Enabled = Rec.Status = Rec.Status::Completed;

                trigger OnAction()
                var
                    NewAppointment: Record "Appointment Header";
                begin
                    NewAppointment.Init();
                    NewAppointment."Appointment No." := GetNextAppointmentNo();
                    NewAppointment."Patient No." := Rec."Patient No.";
                    NewAppointment."Patient Name" := Rec."Patient Name";
                    NewAppointment."Doctor ID" := Rec."Doctor ID";
                    NewAppointment."Doctor Name" := Rec."Doctor Name";
                    // NewAppointment."Appointment Date" := Rec."Next Appointment Date";
                    NewAppointment."Appointment Type" := Rec."Appointment Type";
                    NewAppointment."Reason for Visit" := 'Follow-up appointment';
                    NewAppointment.Status := NewAppointment.Status::Scheduled;
                    NewAppointment.Insert(true);

                    Page.Run(Page::"Appointment Card", NewAppointment);
                    Message('Follow-up appointment created: %1', NewAppointment."Appointment No.");
                end;
            }
        }

        area(Navigation)
        {
            action(OpenPatientCard)
            {
                ApplicationArea = All;
                Caption = 'Patient Card';
                Image = Customer;
                Promoted = true;
                PromotedCategory = Process;
                ToolTip = 'Open patient medical record.';
                RunObject = page "Patient Card";
                RunPageLink = "No." = field("Patient No.");
            }

            action(OpenDoctorCard)
            {
                ApplicationArea = All;
                Caption = 'Doctor Card';
                Image = User;
                Promoted = true;
                PromotedCategory = Process;
                ToolTip = 'Open doctor details.';
                RunObject = page "Doctor Card";
                RunPageLink = "Doctor ID" = field("Doctor ID");
            }

            action(OpenVisitRecord)
            {
                ApplicationArea = All;
                Caption = 'Visit Record';
                Image = Document;
                Promoted = true;
                PromotedCategory = Process;
                ToolTip = 'Open visit record if created.';
                // Enabled = Rec."Visit No." <> '';

                // trigger OnAction()
                // begin
                //     if Rec."Visit No." <> '' then
                //         Page.Run(Page::"Visit Card", Rec."Visit No.")
                //     else
                //         Message('No visit record created for this appointment.');
                // end;
            }
        }

        area(Reporting)
        {
            action(PrintAppointment)
            {
                ApplicationArea = All;
                Caption = 'Print Appointment';
                Image = Print;
                Promoted = true;
                PromotedCategory = Report;
                ToolTip = 'Print appointment details.';

                trigger OnAction()
                begin
                    // Report.Run(Report::"Appointment Details", true, false, Rec);
                    Message('Appointment details would be printed.');
                end;
            }

            action(PrintSummary)
            {
                ApplicationArea = All;
                Caption = 'Print Summary';
                Image = PrintReport;
                Promoted = true;
                PromotedCategory = Report;
                ToolTip = 'Print appointment summary.';
                Visible = Rec.Status = Rec.Status::Completed;

                trigger OnAction()
                begin
                    // Report.Run(Report::"Appointment Summary", true, false, Rec);
                    Message('Appointment summary would be printed.');
                end;
            }
        }
    }

    trigger OnAfterGetRecord()
    begin
        // UpdateCalculations();
        // SetStyle();
        // UpdateControls();
    end;

    trigger OnNewRecord(BelowxRec: Boolean)
    begin
        Rec."Appointment Date" := Today;
        Rec."Appointment Time" := Time;
        Rec.Status := Rec.Status::Scheduled;
        // Rec."Scheduled DateTime" := CurrentDateTime;
        Rec."Appointment Duration" := 30; // Default 30 minutes
    end;

    trigger OnOpenPage()
    begin
        // UpdateCalculations();
        // SetStyle();
        // UpdateControls();
    end;

    local procedure UpdatePatientDetails()
    var
        Customer: Record Customer;
    begin
        if Customer.Get(Rec."Patient No.") then begin
            Rec."Patient Name" := Customer.Name;
        end else begin
            Rec."Patient Name" := '';
        end;
    end;

    local procedure UpdateDoctorDetails()
    var
        Doctor: Record Doctor;
    begin
        if Doctor.Get(Rec."Doctor ID") then begin
            Rec."Doctor Name" := Doctor.Name;
            // Rec."Department Code" := Doctor.Department;
        end else begin
            Rec."Doctor Name" := '';
            Rec."Department Code" := '';
        end;
    end;

    // local procedure UpdateCalculations()
    // begin
    //     // Calculate wait time if checked in but not started
    //     if (Rec."Check-In DateTime" <> 0DT) and (Rec."Start DateTime" = 0DT) then
    //         Rec."Wait Time" := Round((CurrentDateTime - Rec."Check-In DateTime") / 60000, 1) // Minutes
    //     else
    //         Rec."Wait Time" := 0;

    //     // Calculate actual duration if started and completed
    //     if (Rec."Start DateTime" <> 0DT) and (Rec."End DateTime" <> 0DT) then
    //         Rec."Actual Duration" := Round((Rec."End DateTime" - Rec."Start DateTime") / 60000, 1);
    // end;

    // local procedure CalculateActualDuration()
    // begin
    //     if Rec."Start DateTime" <> 0DT then
    //         Rec."Actual Duration" := Round((CurrentDateTime - Rec."Start DateTime") / 60000, 1);
    // end;

    local procedure SetStyle()
    begin
        // Set status style
        case Rec.Status of
            Rec.Status::Scheduled:
                StatusStyle := 'Standard';
            Rec.Status::Confirmed:
                StatusStyle := 'Favorable';
            Rec.Status::"Checked-In":
                StatusStyle := 'Strong';
            Rec.Status::"In Progress":
                StatusStyle := 'AttentionAccent';
            Rec.Status::Completed:
                StatusStyle := 'Subordinate';
            Rec.Status::Cancelled:
                StatusStyle := 'Unfavorable';
            Rec.Status::"No Show":
                StatusStyle := 'StrongAccent';
            else
                StatusStyle := 'Standard';
        end;

        // Set wait time style
        // if Rec."Wait Time" > 30 then // More than 30 minutes
        //     WaitTimeStyle := 'Unfavorable'
        // else if Rec."Wait Time" > 15 then // More than 15 minutes
        //     WaitTimeStyle := 'Attention'
        // else
        WaitTimeStyle := 'Favorable';
    end;

    local procedure UpdateControls()
    begin
        // Control enabling based on status
        IsScheduled := Rec.Status = Rec.Status::Scheduled;
        IsConfirmed := Rec.Status = Rec.Status::Confirmed;
        IsCheckedIn := Rec.Status = Rec.Status::"Checked-In";
        IsInProgress := Rec.Status = Rec.Status::"In Progress";
        IsCompleted := Rec.Status = Rec.Status::Completed;
    end;

    local procedure GetNextAppointmentNo(): Code[20]
    var
        NoSeriesManagement: Codeunit NoSeriesManagement;
    begin
        exit(NoSeriesManagement.GetNextNo('APPT', Today, true));
    end;

    var
        StatusStyle: Text;
        WaitTimeStyle: Text;
        [InDataSet]
        IsScheduled: Boolean;
        [InDataSet]
        IsConfirmed: Boolean;
        [InDataSet]
        IsCheckedIn: Boolean;
        [InDataSet]
        IsInProgress: Boolean;
        [InDataSet]
        IsCompleted: Boolean;
}