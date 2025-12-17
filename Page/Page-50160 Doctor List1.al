page 50160 "Doctor List1"
{
    PageType = List;
    ApplicationArea = All;
    UsageCategory = Lists;
    SourceTable = Doctor;
    Caption = 'Doctors';
    CardPageId = "Doctor Card";
    Editable = false;

    layout
    {
        area(Content)
        {
            repeater(Doctors)
            {
                field("Doctor ID"; Rec."Doctor ID")
                {
                    ApplicationArea = All;
                    ToolTip = 'Unique identifier for the doctor.';
                }
                field(Name; Rec.Name)
                {
                    ApplicationArea = All;
                    ToolTip = 'Name of the doctor.';
                }
                field("Specialization Code"; Rec."Specialization Code")
                {
                    ApplicationArea = All;
                    ToolTip = 'Medical specialization of the doctor.';
                }
                field("Specialization Name"; Rec."Specialization Name")
                {
                    ApplicationArea = All;
                    ToolTip = 'Name of the medical specialization.';
                }
                field("Department Code"; Rec."Department Code")
                {
                    ApplicationArea = All;
                    ToolTip = 'Department where the doctor works.';
                }
                // field("Department Name"; Rec."Department Name")
                // {
                //     ApplicationArea = All;
                //     ToolTip = 'Name of the department.';
                // }
                field(Status; Rec.Status)
                {
                    ApplicationArea = All;
                    ToolTip = 'Current status of the doctor.';
                    StyleExpr = StatusStyle;
                }
                field("Available for Appointments"; Rec."Available for Appointments")
                {
                    ApplicationArea = All;
                    ToolTip = 'Indicates if the doctor is available for new appointments.';
                }

                field("Max Patients Per Day"; Rec."Max Patients Per Day")
                {
                    ApplicationArea = All;
                    ToolTip = 'Maximum number of patients the doctor can see per day.';
                }
                field("Contact No."; Rec."Contact No.")
                {
                    ApplicationArea = All;
                    ToolTip = 'Contact number of the doctor.';
                    Visible = false;
                }
                field(Email; Rec.Email)
                {
                    ApplicationArea = All;
                    ToolTip = 'Email address of the doctor.';
                    Visible = false;
                }
            }
        }
    }

    actions
    {
        area(Processing)
        {
            group(DoctorActions)
            {
                Caption = 'Doctor Actions';
                Image = User;

                action(NewDoctor)
                {
                    ApplicationArea = All;
                    Caption = 'New Doctor';
                    Image = NewCustomer;
                    Promoted = true;
                    PromotedCategory = New;
                    PromotedIsBig = true;
                    ToolTip = 'Register a new doctor.';

                    trigger OnAction()
                    var
                        Doctor: Record Doctor;
                    begin
                        Doctor.Init();
                        Doctor."Doctor ID" := GetNextDoctorID();
                        Doctor.Status := Doctor.Status::Active;
                        Doctor."Available for Appointments" := true;
                        Page.Run(Page::"Doctor Card", Doctor);
                    end;
                }

                action(DoctorSchedule)
                {
                    ApplicationArea = All;
                    Caption = 'Doctor Schedule';
                    Image = Calendar;
                    Promoted = true;
                    PromotedCategory = Process;
                    ToolTip = 'View and manage doctor schedules.';

                    trigger OnAction()
                    begin
                        OpenDoctorSchedule();
                    end;
                }

                action(DoctorAvailability)
                {
                    ApplicationArea = All;
                    Caption = 'Doctor Availability';
                    Image = Availability;
                    Promoted = true;
                    PromotedCategory = Process;
                    ToolTip = 'Check doctor availability and patient load.';

                    trigger OnAction()
                    begin
                        ShowDoctorAvailability();
                    end;
                }
            }

            group(MedicalActions)
            {
                Caption = 'Medical';
                Image = Medical;

                action(DoctorPatients)
                {
                    ApplicationArea = All;
                    Caption = 'Doctor''s Patients';
                    Image = Customer;
                    Promoted = true;
                    PromotedCategory = Process;
                    ToolTip = 'View patients assigned to this doctor.';

                    trigger OnAction()
                    begin
                        ShowDoctorPatients();
                    end;
                }

                action(Appointments)
                {
                    ApplicationArea = All;
                    Caption = 'Appointments';
                    Image = Calendar;
                    Promoted = true;
                    PromotedCategory = Process;
                    ToolTip = 'View doctor appointments.';

                    trigger OnAction()
                    begin
                        ShowDoctorAppointments();
                    end;
                }

                action(MedicalRecords)
                {
                    ApplicationArea = All;
                    Caption = 'Medical Records';
                    Image = Document;
                    Promoted = true;
                    PromotedCategory = Process;
                    ToolTip = 'View medical records for doctor''s patients.';

                    trigger OnAction()
                    begin
                        ShowDoctorMedicalRecords();
                    end;
                }
            }

            group(Reporting)
            {
                Caption = 'Reporting';
                Image = Report;

                action(DoctorPerformance)
                {
                    ApplicationArea = All;
                    Caption = 'Doctor Performance';
                    Image = Report;
                    Promoted = true;
                    PromotedCategory = Report;
                    ToolTip = 'Generate doctor performance report.';

                    trigger OnAction()
                    begin
                        GenerateDoctorPerformanceReport();
                    end;
                }

                action(PatientStatistics)
                {
                    ApplicationArea = All;
                    Caption = 'Patient Statistics';
                    Image = Report;
                    Promoted = true;
                    PromotedCategory = Report;
                    ToolTip = 'Generate patient statistics for doctor.';

                    trigger OnAction()
                    begin
                        GeneratePatientStatisticsReport();
                    end;
                }
            }
        }

        area(Navigation)
        {
            action(OpenCard)
            {
                ApplicationArea = All;
                Caption = 'Open Doctor Card';
                Image = Document;
                Promoted = true;
                PromotedCategory = Process;
                ShortCutKey = 'Return';
                ToolTip = 'Open the card for the selected doctor.';

                trigger OnAction()
                begin
                    Page.Run(Page::"Doctor Card", Rec);
                end;
            }

            action(Specializations)
            {
                ApplicationArea = All;
                Caption = 'Specializations';
                Image = Category;
                // RunObject = page "Doctor Specialization List";
                ToolTip = 'View and manage doctor specializations.';
            }
        }
    }

    views
    {
        view(ActiveDoctors)
        {
            Caption = 'Active Doctors';
            Filters = where(Status = const(Active));
        }
        view(BySpecialization)
        {
            Caption = 'By Specialization';
            OrderBy = ascending("Specialization Code");
        }
        view(ByDepartment)
        {
            Caption = 'By Department';
            OrderBy = ascending("Department Code");
        }
        view(AvailableForAppointments)
        {
            Caption = 'Available for Appointments';
            Filters = where("Available for Appointments" = const(true), Status = const(Active));
        }
        view(OnLeave)
        {
            Caption = 'On Leave';
            Filters = where(Status = const(OnLeave));
        }
    }

    trigger OnOpenPage()
    begin
        SetDefaultSorting();
    end;

    trigger OnAfterGetCurrRecord()
    begin
        SetStyleExpressions();
    end;

    local procedure SetDefaultSorting()
    begin
        Rec.SetCurrentKey("Department Code", "Specialization Code");
    end;

    local procedure SetStyleExpressions()
    begin
        StatusStyle := '';
        case Rec.Status of
            Rec.Status::Active:
                StatusStyle := 'Favorable';
            Rec.Status::Inactive:
                StatusStyle := 'Unfavorable';
            Rec.Status::OnLeave:
                StatusStyle := 'Attention';
            Rec.Status::Suspended:
                StatusStyle := 'StrongAccent';
        end;
    end;

    local procedure GetNextDoctorID(): Code[20]
    var
        NoSeriesManagement: Codeunit NoSeriesManagement;
    begin
        exit(NoSeriesManagement.GetNextNo('DOCTOR', Today, true));
    end;

    local procedure OpenDoctorSchedule()
    var
    begin

    end;



    local procedure ShowDoctorAvailability()
    var

    begin

    end;

    local procedure ShowDoctorPatients()
    var
    begin

    end;

    local procedure ShowDoctorAppointments()
    var

    begin

    end;

    local procedure ShowDoctorMedicalRecords()
    var

    begin

    end;

    local procedure GenerateDoctorPerformanceReport()
    var
    begin

    end;

    local procedure GeneratePatientStatisticsReport()

    begin

    end;

    var

        StatusStyle: Text;
}