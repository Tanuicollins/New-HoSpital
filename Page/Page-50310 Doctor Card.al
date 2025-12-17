page 50310 "Doctor Card"
{
    PageType = Card;
    ApplicationArea = All;
    UsageCategory = Administration;
    SourceTable = Doctor;
    Caption = 'Doctor Card';

    layout
    {
        area(Content)
        {
            group(General)
            {
                Caption = 'General Information';

                field("Doctor ID"; Rec."Doctor ID")
                {
                    ApplicationArea = All;
                    ToolTip = 'Unique identifier for the doctor.';
                    ShowMandatory = true;
                }
                field(Name; Rec.Name)
                {
                    ApplicationArea = All;
                    ToolTip = 'Name of the doctor.';
                    ShowMandatory = true;
                }
                field("Specialization Code"; Rec."Specialization Code")
                {
                    ApplicationArea = All;
                    ToolTip = 'Medical specialization of the doctor.';

                    trigger OnValidate()
                    begin
                        UpdateSpecializationInfo();
                    end;
                }
                field("Specialization Name"; Rec."Specialization Name")
                {
                    ApplicationArea = All;
                    ToolTip = 'Name of the medical specialization.';
                    Editable = false;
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
                //     Editable = false;
                // }
                field("Ward Code"; Rec."Ward Code")
                {
                    ApplicationArea = All;
                    ToolTip = 'Primary ward assigned to the doctor.';
                }
            }

            group(ProfessionalDetails)
            {
                Caption = 'Professional Details';

                field(Qualifications; Rec.Qualifications)
                {
                    ApplicationArea = All;
                    ToolTip = 'Professional qualifications and certifications.';
                    MultiLine = true;
                }
                field("License No."; Rec."License No.")
                {
                    ApplicationArea = All;
                    ToolTip = 'Medical license number.';
                }
                field("License Expiry Date"; Rec."License Expiry Date")
                {
                    ApplicationArea = All;
                    ToolTip = 'Expiry date of medical license.';
                }
                field("User ID"; Rec."User ID")
                {
                    ApplicationArea = All;
                    ToolTip = 'User account associated with this doctor.';
                }
            }

            group(ContactInformation)
            {
                Caption = 'Contact Information';

                field("Contact No."; Rec."Contact No.")
                {
                    ApplicationArea = All;
                    ToolTip = 'Contact number of the doctor.';
                }
                field(Email; Rec.Email)
                {
                    ApplicationArea = All;
                    ToolTip = 'Email address of the doctor.';
                }
            }

            group(Financial)
            {
                Caption = 'Fee Structure';

                field("Consultation Fee"; Rec."Consultation Fee")
                {
                    ApplicationArea = All;
                    ToolTip = 'Fee for regular consultations.';
                    DecimalPlaces = 2 : 2;
                }
                field("Visit Fee"; Rec."Visit Fee")
                {
                    ApplicationArea = All;
                    ToolTip = 'Fee for ward visits.';
                    DecimalPlaces = 2 : 2;
                }
                field("Emergency Fee"; Rec."Emergency Fee")
                {
                    ApplicationArea = All;
                    ToolTip = 'Fee for emergency consultations.';
                    DecimalPlaces = 2 : 2;
                }
            }

            group(Availability)
            {
                Caption = 'Availability & Capacity';

                field(Status; Rec.Status)
                {
                    ApplicationArea = All;
                    ToolTip = 'Current status of the doctor.';
                    Importance = Promoted;
                }
                field("Available for Appointments"; Rec."Available for Appointments")
                {
                    ApplicationArea = All;
                    ToolTip = 'Indicates if the doctor is available for new appointments.';
                    Importance = Promoted;
                }
                field("Max Patients Per Day"; Rec."Max Patients Per Day")
                {
                    ApplicationArea = All;
                    ToolTip = 'Maximum number of patients the doctor can see per day.';
                }
                // field("Current Patient Load"; Rec."Current Patient Load")
                // {
                //     ApplicationArea = All;
                //     ToolTip = 'Number of patients assigned to the doctor today.';
                //     Editable = false;
                //     StyleExpr = LoadStyle;
                // }
            }
        }
    }

    actions
    {
        area(Processing)
        {
            group(DoctorWorkflow)
            {
                Caption = 'Doctor Workflow';
                Image = User;

                action(Schedule)
                {
                    ApplicationArea = All;
                    Caption = 'View Schedule';
                    Image = Calendar;
                    Promoted = true;
                    PromotedCategory = Process;
                    // RunObject = page "Doctor Schedule";
                    // RunPageLink = "Doctor ID" = field("Doctor ID");
                    ToolTip = 'View and manage doctor schedule.';
                }

                action(Patients)
                {
                    ApplicationArea = All;
                    Caption = 'My Patients';
                    Image = Customer;
                    Promoted = true;
                    PromotedCategory = Process;
                    // RunObject = page "Patient Visit List";
                    // RunPageLink = "Attending Doctor" = field("Doctor ID");
                    // RunPageView = sorting("Visit Date") order(descending);
                    ToolTip = 'View patients assigned to this doctor.';
                }

                action(Appointments)
                {
                    ApplicationArea = All;
                    Caption = 'Appointments';
                    Image = Calendar;
                    Promoted = true;
                    PromotedCategory = Process;
                    // RunObject = page "Appointment List";
                    // RunPageLink = "Doctor ID" = field("Doctor ID");
                    // RunPageView = sorting("Appointment Date", "Appointment Time") order(descending);
                    ToolTip = 'View doctor appointments.';
                }
            }

            group(Medical)
            {
                Caption = 'Medical';
                Image = Medical;

                action(Prescriptions)
                {
                    ApplicationArea = All;
                    Caption = 'Prescriptions';
                    Image = Prescription;
                    Promoted = true;
                    PromotedCategory = Process;
                    // RunObject = page "Prescription List";
                    // RunPageLink = "Prescribing Doctor" = field("Doctor ID");
                    ToolTip = 'View prescriptions written by this doctor.';
                }

                action(MedicalOrders)
                {
                    ApplicationArea = All;
                    Caption = 'Medical Orders';
                    Image = Order;
                    Promoted = true;
                    PromotedCategory = Process;
                    // RunObject = page "Medical Order List";
                    // RunPageLink = "Ordering Doctor" = field("Doctor ID");
                    ToolTip = 'View medical orders by this doctor.';
                }
            }
        }
    }

    trigger OnAfterGetCurrRecord()
    begin
        // UpdateLoadStyle();
    end;

    local procedure UpdateSpecializationInfo()
    begin
        CurrPage.Update();
    end;



    var

        LoadStyle: Text;
}