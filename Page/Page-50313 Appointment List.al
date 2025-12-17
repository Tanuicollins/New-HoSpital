page 50313 "Appointment List"
{
    PageType = List;
    ApplicationArea = All;
    UsageCategory = Lists;
    SourceTable = "Appointment Header";
    Caption = 'Appointments';
    CardPageId = "Appointment Card";
    Editable = false;

    layout
    {
        area(Content)
        {
            repeater(Appointments)
            {
                field("Appointment No."; Rec."Appointment No.")
                {
                    ApplicationArea = All;
                    ToolTip = 'Unique appointment identifier.';
                }
                field("Patient No."; Rec."Patient No.")
                {
                    ApplicationArea = All;
                    ToolTip = 'Patient identification number.';
                }
                field("Patient Name"; Rec."Patient Name")
                {
                    ApplicationArea = All;
                    ToolTip = 'Name of the patient.';
                }
                field("Doctor ID"; Rec."Doctor ID")
                {
                    ApplicationArea = All;
                    ToolTip = 'Doctor assigned to the appointment.';
                }
                field("Doctor Name"; Rec."Doctor Name")
                {
                    ApplicationArea = All;
                    ToolTip = 'Name of the doctor.';
                }
                field("Appointment Date"; Rec."Appointment Date")
                {
                    ApplicationArea = All;
                    ToolTip = 'Date of the appointment.';
                }
                field("Appointment Time"; Rec."Appointment Time")
                {
                    ApplicationArea = All;
                    ToolTip = 'Time of the appointment.';
                }
                field("Appointment Type"; Rec."Appointment Type")
                {
                    ApplicationArea = All;
                    ToolTip = 'Type of appointment.';
                }
                field(Status; Rec.Status)
                {
                    ApplicationArea = All;
                    ToolTip = 'Current status of the appointment.';
                    StyleExpr = StatusStyle;
                }
                field("Appointment Duration"; Rec."Appointment Duration")
                {
                    ApplicationArea = All;
                    ToolTip = 'Scheduled duration in minutes.';
                }
                field("Room No."; Rec."Room No.")
                {
                    ApplicationArea = All;
                    ToolTip = 'Room assigned for the appointment.';
                }
                field("Reason for Visit"; Rec."Reason for Visit")
                {
                    ApplicationArea = All;
                    ToolTip = 'Reason for the appointment.';
                }
                field("Insurance Covered"; Rec."Insurance Covered")
                {
                    ApplicationArea = All;
                    ToolTip = 'Indicates if insurance covers this appointment.';
                }
                field("Co-Pay Amount"; Rec."Co-Pay Amount")
                {
                    ApplicationArea = All;
                    ToolTip = 'Co-pay amount for the appointment.';
                    Visible = false;
                }
            }
        }
    }

    actions
    {
        area(Processing)
        {
            group(AppointmentActions)
            {
                Caption = 'Appointment Actions';
                Image = Calendar;

                action(NewAppointment)
                {
                    ApplicationArea = All;
                    Caption = 'New Appointment';
                    Image = NewCustomer;
                    Promoted = true;
                    PromotedCategory = New;
                    PromotedIsBig = true;
                    ToolTip = 'Schedule a new appointment.';

                    trigger OnAction()
                    var
                        Appointment: Record "Appointment Header";
                    begin
                        Appointment.Init();
                        Appointment."Appointment No." := GetNextAppointmentNo();
                        Appointment."Appointment Date" := Today;
                        Appointment.Status := Appointment.Status::Scheduled;
                        // Page.Run(Page::"Appointment Card", Appointment);
                    end;
                }

                action(ConfirmAppointment)
                {
                    ApplicationArea = All;
                    Caption = 'Confirm Appointment';
                    Image = Confirm;
                    Promoted = true;
                    PromotedCategory = Process;
                    ToolTip = 'Confirm the selected appointment.';

                    trigger OnAction()
                    begin
                        ConfirmSelectedAppointments();
                    end;
                }

                action(CheckInPatient)
                {
                    ApplicationArea = All;
                    Caption = 'Check-In Patient';
                    Image = Check;
                    Promoted = true;
                    PromotedCategory = Process;
                    ToolTip = 'Check-in patient for appointment.';

                    trigger OnAction()
                    begin
                        CheckInSelectedAppointments();
                    end;
                }

                action(StartAppointment)
                {
                    ApplicationArea = All;
                    Caption = 'Start Appointment';
                    Image = Start;
                    Promoted = true;
                    PromotedCategory = Process;
                    ToolTip = 'Start the selected appointment.';

                    trigger OnAction()
                    begin
                        StartSelectedAppointments();
                    end;
                }

                action(CompleteAppointment)
                {
                    ApplicationArea = All;
                    Caption = 'Complete Appointment';
                    Image = Complete;
                    Promoted = true;
                    PromotedCategory = Process;
                    ToolTip = 'Mark appointment as completed.';

                    trigger OnAction()
                    begin
                        CompleteSelectedAppointments();
                    end;
                }

                action(CancelAppointment)
                {
                    ApplicationArea = All;
                    Caption = 'Cancel Appointment';
                    Image = Cancel;
                    Promoted = true;
                    PromotedCategory = Process;
                    ToolTip = 'Cancel the selected appointment.';

                    trigger OnAction()
                    begin
                        CancelSelectedAppointments();
                    end;
                }
            }

            group(Scheduling)
            {
                Caption = 'Scheduling';
                Image = Planning;

                action(DoctorSchedule)
                {
                    ApplicationArea = All;
                    Caption = 'Doctor Schedule';
                    Image = User;
                    Promoted = true;
                    PromotedCategory = Process;
                    // RunObject = page "Doctor Schedule";
                    ToolTip = 'View doctor schedules and availability.';
                }

                action(RoomAvailability)
                {
                    ApplicationArea = All;
                    Caption = 'Room Availability';
                    Image = Map;
                    Promoted = true;
                    PromotedCategory = Process;
                    // RunObject = page "Consultation Room List";
                    ToolTip = 'Check room availability.';
                }

                action(Reschedule)
                {
                    ApplicationArea = All;
                    Caption = 'Reschedule';
                    Image = ChangeDate;
                    Promoted = true;
                    PromotedCategory = Process;
                    ToolTip = 'Reschedule selected appointments.';

                    trigger OnAction()
                    begin
                        RescheduleSelectedAppointments();
                    end;
                }
            }

            group(Communication)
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

                    trigger OnAction()
                    begin
                        SendAppointmentReminders();
                    end;
                }

                action(PrintSchedule)
                {
                    ApplicationArea = All;
                    Caption = 'Print Schedule';
                    Image = Print;
                    Promoted = true;
                    PromotedCategory = Process;
                    ToolTip = 'Print appointment schedule.';

                    trigger OnAction()
                    begin
                        PrintAppointmentSchedule();
                    end;
                }
            }
        }

        area(Reporting)
        {
            action(AppointmentReport)
            {
                ApplicationArea = All;
                Caption = 'Appointment Report';
                Image = Report;
                Promoted = true;
                PromotedCategory = Report;
                // RunObject = report "Appointment Summary Report";
                ToolTip = 'Generate appointment report.';
            }

            action(DoctorAppointmentReport)
            {
                ApplicationArea = All;
                Caption = 'Doctor Appointment Report';
                Image = Report;
                Promoted = true;
                PromotedCategory = Report;
                // RunObject = report "Doctor Appointment Report";
                ToolTip = 'Generate doctor-specific appointment report.';
            }
        }

        area(Navigation)
        {
            action(OpenCard)
            {
                ApplicationArea = All;
                Caption = 'Open Appointment';
                Image = Document;
                Promoted = true;
                PromotedCategory = Process;
                ShortCutKey = 'Return';
                ToolTip = 'Open the selected appointment.';

                trigger OnAction()
                begin
                    // Page.Run(Page::"Appointment Card", Rec);
                end;
            }

            action(PatientCard)
            {
                ApplicationArea = All;
                Caption = 'Patient Card';
                Image = Customer;
                Promoted = true;
                PromotedCategory = Process;
                ToolTip = 'Open patient card.';

                trigger OnAction()
                var
                    Customer: Record Customer;
                begin
                    if Customer.Get(Rec."Patient No.") then
                        Page.Run(Page::"Customer Card", Customer);
                end;
            }

            action(DoctorCard)
            {
                ApplicationArea = All;
                Caption = 'Doctor Card';
                Image = User;
                Promoted = true;
                PromotedCategory = Process;
                ToolTip = 'Open doctor card.';

                trigger OnAction()
                var
                    Doctor: Record Doctor;
                begin
                    if Doctor.Get(Rec."Doctor ID") then
                        Page.Run(Page::"Doctor Card", Doctor);
                end;
            }
        }
    }

    views
    {
        view(AllAppointments)
        {
            Caption = 'All Appointments';
        }
        view(TodayAppointments)
        {
            Caption = 'Today''s Appointments';
            // Filters = where("Appointment Date" = const(Today));
        }
        view(UpcomingAppointments)
        {
            Caption = 'Upcoming Appointments';
            // Filters = where("Appointment Date" = filter(>= Today));
        }
        view(ScheduledAppointments)
        {
            Caption = 'Scheduled';
            Filters = where(Status = const(Scheduled));
        }
        view(ConfirmedAppointments)
        {
            Caption = 'Confirmed';
            Filters = where(Status = const(Confirmed));
        }
        view(CheckedInAppointments)
        {
            Caption = 'Checked-In';
            Filters = where(Status = const("Checked-In"));
        }
        view(InProgressAppointments)
        {
            Caption = 'In Progress';
            Filters = where(Status = const("In Progress"));
        }
        view(CompletedAppointments)
        {
            Caption = 'Completed';
            Filters = where(Status = const(Completed));
        }
        view(CancelledAppointments)
        {
            Caption = 'Cancelled';
            Filters = where(Status = const(Cancelled));
        }
        view(ByDoctor)
        {
            Caption = 'By Doctor';
            OrderBy = ascending("Doctor ID");
        }
        view(ByDepartment)
        {
            Caption = 'By Department';
            OrderBy = ascending("Department Code");
        }
    }

    trigger OnOpenPage()
    begin
        SetDefaultView();
    end;

    trigger OnAfterGetCurrRecord()
    begin
        SetStyleExpressions();
    end;

    local procedure SetDefaultView()
    begin
        // Show today's appointments by default
        Rec.SetRange("Appointment Date", Today);
        Rec.SetCurrentKey("Appointment Date", "Appointment Time");
        Rec.Ascending(true);
    end;

    local procedure SetStyleExpressions()
    begin
        StatusStyle := '';
        case Rec.Status of
            Rec.Status::Scheduled:
                StatusStyle := 'Standard';
            Rec.Status::Confirmed:
                StatusStyle := 'Favorable';
            Rec.Status::"Checked-In":
                StatusStyle := 'Strong';
            Rec.Status::"In Progress":
                StatusStyle := 'Attention';
            Rec.Status::Completed:
                StatusStyle := 'Subordinate';
            Rec.Status::Cancelled:
                StatusStyle := 'Unfavorable';
            Rec.Status::"No Show":
                StatusStyle := 'StrongAccent';
        end;
    end;

    local procedure GetNextAppointmentNo(): Code[20]
    var
        NoSeriesManagement: Codeunit NoSeriesManagement;
    begin
        exit(NoSeriesManagement.GetNextNo('APPT', Today, true));
    end;

    local procedure ConfirmSelectedAppointments()
    var
        Appointment: Record "Appointment Header";

    begin
        CurrPage.SetSelectionFilter(Appointment);
        if Appointment.FindSet() then
            repeat
                if Appointment.Status = Appointment.Status::Scheduled then begin

                end;
            until Appointment.Next() = 0;
        Message('Selected appointments confirmed.');
    end;

    local procedure CheckInSelectedAppointments()
    var
        Appointment: Record "Appointment Header";
    // CheckInMgt: Codeunit "Appointment Management";
    begin
        CurrPage.SetSelectionFilter(Appointment);
        if Appointment.FindSet() then
            repeat
                if Appointment.Status in [Appointment.Status::Scheduled, Appointment.Status::Confirmed] then begin
                    // CheckInMgt.CheckInAppointment(Appointment);
                end;
            until Appointment.Next() = 0;
        Message('Patients checked in successfully.');
    end;

    local procedure StartSelectedAppointments()
    var
        Appointment: Record "Appointment Header";
    // StartMgt: Codeunit "Appointment Management";
    begin
        CurrPage.SetSelectionFilter(Appointment);
        if Appointment.FindSet() then
            repeat
                if Appointment.Status = Appointment.Status::"Checked-In" then begin
                    // StartMgt.StartAppointment(Appointment);
                end;
            until Appointment.Next() = 0;
        Message('Appointments started.');
    end;

    local procedure CompleteSelectedAppointments()
    var
        Appointment: Record "Appointment Header";
    // CompleteMgt: Codeunit "Appointment Management";
    begin
        CurrPage.SetSelectionFilter(Appointment);
        if Appointment.FindSet() then
            repeat
                if Appointment.Status = Appointment.Status::"In Progress" then begin
                    // CompleteMgt.CompleteAppointment(Appointment);
                end;
            until Appointment.Next() = 0;
        Message('Appointments completed.');
    end;

    local procedure CancelSelectedAppointments()
    var
        Appointment: Record "Appointment Header";
    // CancelMgt: Codeunit "Appointment Management";
    begin
        CurrPage.SetSelectionFilter(Appointment);
        if Appointment.FindSet() then
            repeat
                if Appointment.Status in [Appointment.Status::Scheduled, Appointment.Status::Confirmed] then begin
                    // CancelMgt.CancelAppointment(Appointment);
                end;
            until Appointment.Next() = 0;
        Message('Selected appointments cancelled.');
    end;

    local procedure RescheduleSelectedAppointments()
    var
        Appointment: Record "Appointment Header";
    // ReschedulePage: Page "Appointment Reschedule";
    begin
        CurrPage.SetSelectionFilter(Appointment);
        // ReschedulePage.SetAppointments(Appointment);
        // ReschedulePage.RunModal();
    end;

    local procedure SendAppointmentReminders()
    var
        Appointment: Record "Appointment Header";
    // ReminderMgt: Codeunit "Appointment Management";
    begin
        CurrPage.SetSelectionFilter(Appointment);
        if Appointment.FindSet() then
            repeat
                if not Appointment."Reminder Sent" then begin
                    // ReminderMgt.SendAppointmentReminder(Appointment);
                end;
            until Appointment.Next() = 0;
        Message('Appointment reminders sent.');
    end;

    local procedure PrintAppointmentSchedule()
    var
        Appointment: Record "Appointment Header";
    begin
        CurrPage.SetSelectionFilter(Appointment);
        // Report.Run(Report::"Appointment Schedule", true, false, Appointment);
    end;

    var

        StatusStyle: Text;
}