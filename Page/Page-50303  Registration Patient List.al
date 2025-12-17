page 50303 "Registration Patient List"
{
    PageType = List;
    ApplicationArea = All;
    UsageCategory = Lists;
    SourceTable = Patient;
    CardPageId = "Patient Card";
    Caption = 'Patients';
    Editable = false;

    layout
    {
        area(Content)
        {
            repeater(General)
            {

                field("No."; Rec."No.")
                {
                    ApplicationArea = All;
                    Caption = 'Patient No.';
                    ToolTip = 'Specifies the patient number.';
                }
                field(Name; Rec.Name)
                {
                    ApplicationArea = All;
                    Caption = 'Full Name';
                    ToolTip = 'Specifies the full name of the patient.';
                }
                field("Date of Birth"; Rec."Date of Birth")
                {
                    ApplicationArea = All;
                    Caption = 'DOB';
                    ToolTip = 'Specifies the date of birth of the patient.';
                    trigger OnDrillDown()
                    var
                        customer: page "Customer Card";

                    begin

                    end;
                    // var
                    //     myInt: Integer;
                    // begin

                    // end;
                }
                field("National ID"; Rec."National ID")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the national identification number.';
                }
                field(Gender; Rec.Gender)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the gender of the patient.';
                }
                field(Email; Rec.Email)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the email address of the patient.';
                }
                field("Marital Status"; Rec."Marital Status")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the marital status of the patient.';
                }
                field("Blood Group"; Rec."Blood Group")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the blood group of the patient.';
                }
                field(Address; Rec.Address)
                {
                    ApplicationArea = All;
                    Caption = 'Patient Address';
                    ToolTip = 'Specifies the address of the patient.';
                }
                field("Phone No."; Rec."Phone No.")
                {
                    ApplicationArea = All;
                    Caption = 'Telephone';
                    ToolTip = 'Specifies the telephone number of the patient.';
                }
                field("Emergency Contact Name"; Rec."Emergency Contact Name")
                {
                    ApplicationArea = All;
                    Caption = 'Contact Name';
                    ToolTip = 'Specifies the emergency contact name.';
                }
                field("Emergency Contact Phone"; Rec."Emergency Contact Phone")
                {
                    ApplicationArea = All;
                    Caption = 'Contact Phone';
                    ToolTip = 'Specifies the emergency contact phone number.';
                }
                field("Primary Doctor ID"; Rec."Primary Doctor ID")
                {
                    ApplicationArea = All;
                    Caption = 'Primary Doctor';
                    ToolTip = 'Specifies the primary doctor assigned to the patient.';
                }
                field(Occupation; Rec.Occupation)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the occupation of the patient.';
                }
                field("NHIF No."; Rec."SHA No.")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the NHIF insurance number.';
                }
                field("Patient Status"; Rec."Patient Status")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the current status of the patient.';
                }
                field("Payment Type"; Rec."Payment Type")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the current status of the patient.';
                }
                field(Status; Rec.Status)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the current status of the application.';
                    Style = Strong;

                }
            }
        }
    }

    actions
    {
        area(Processing)
        {
            action(OpenCard)
            {
                ApplicationArea = All;
                Caption = 'Open Patient Card';
                Image = Document;
                Promoted = true;
                PromotedCategory = Process;
                PromotedIsBig = true;
                ShortCutKey = 'Return';
                ToolTip = 'Open the card for the selected patient.';


            }

            action(NewPatient)
            {
                ApplicationArea = All;
                Caption = 'New Patient';
                Image = NewCustomer;
                Promoted = true;
                PromotedCategory = New;
                PromotedIsBig = true;
                ToolTip = 'Create a new patient record.';

                trigger OnAction()
                var
                    Patient: Record Patient;
                begin
                    Patient.Init();
                    Page.Run(Page::"Patient Card", Patient);
                end;
            }
        }

        area(Navigation)
        {
            action(MedicalHistory)
            {
                ApplicationArea = All;
                Caption = 'Medical History';
                Image = History;
                Promoted = true;
                PromotedCategory = Process;
                ToolTip = 'View the medical history of the patient.';

                trigger OnAction()
                begin

                end;
            }

            action(Appointments)
            {
                ApplicationArea = All;
                Caption = 'Appointments';
                Image = Calendar;
                Promoted = true;
                PromotedCategory = Process;
                ToolTip = 'View patient appointments.';


                trigger OnAction()
                var
                    customer: Page "Customer Card";
                begin

                end;
            }
        }

        area(Reporting)
        {
            action(PatientReport)
            {
                ApplicationArea = All;
                Caption = 'Patient Report';
                Image = Report;
                Promoted = true;
                PromotedCategory = Report;
                ToolTip = 'Generate patient reports.';

                trigger OnAction()
                begin

                end;
            }
        }
    }

    views
    {
        view(ActivePatients)
        {
            Caption = 'Active Patients';
            Filters = where("Patient Status" = const(Active));
        }
        view(InactivePatients)
        {
            Caption = 'Inactive Patients';
            Filters = where("Patient Status" = const(Inactive));
        }
        view(AllPatients)
        {
            Caption = 'All Patients';
        }
        view(ByDoctor)
        {
            Caption = 'By Primary Doctor';
            OrderBy = ascending("Primary Doctor ID");
        }
        view(ByGender)
        {
            Caption = 'By Gender';
            OrderBy = ascending(Gender);


        }
    }



}


