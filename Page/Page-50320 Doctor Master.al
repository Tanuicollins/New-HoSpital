page 50320 "Doctor Master"
{
    PageType = List;
    ApplicationArea = All;
    UsageCategory = Lists;
    SourceTable = Doctor;

    layout
    {
        area(Content)
        {
            repeater(GroupName)
            {
                field("Doctor ID"; Rec."Doctor ID")
                {
                    Caption = 'Doctor ID';
                }
                field(Name; Rec.Name)
                {
                    Caption = 'Name';
                }
                field("Specialization Code"; Rec."Specialization Code")
                {
                    Caption = 'Specialization';
                }
                field("Specialization Name"; Rec."Specialization Name")
                {
                    Caption = 'Specialization Name';
                }
                field(Qualifications; Rec.Qualifications)
                {
                    Caption = 'Qualification';
                }
                field("License No."; Rec."License No.")
                {
                    Caption = 'License Number';
                }
                field("License Expiry Date"; Rec."License Expiry Date")
                {
                    Caption = 'Lincense Expiry Date';
                }
                field("Contact No."; Rec."Contact No.")
                {
                    Caption = 'Contact number';
                }
                field(Email; Rec.Email)
                {
                    Caption = 'Email';
                }
                field("Department Code"; Rec."Department Code")
                {
                    Caption = 'Department code';
                }
                // field("Department Name"; Rec."Department Name")
                // {
                //     Caption = 'Department Name';
                // }
                field("Ward Code"; Rec."Ward Code")
                {
                    Caption = 'Ward Code';
                }
                field(Status; Rec.Status)
                {
                    Caption = 'Status';
                }
                field("User ID"; Rec."User ID")
                {
                    Caption = 'User ID';
                }
                field("Consultation Fee"; Rec."Consultation Fee")
                {
                    Caption = 'Consultation fee';
                }
                field("Visit Fee"; Rec."Visit Fee")
                {
                    Caption = 'visit Fee';
                }
                field("Emergency Fee"; Rec."Emergency Fee")
                {
                    Caption = 'Emergency Fee';
                }
                field("Available for Appointments"; Rec."Available for Appointments")
                {
                    Caption = 'Availabe For Appointment';
                }
                field("Max Patients Per Day"; Rec."Max Patients Per Day")
                {
                    Caption = 'Max Patients per Day';
                }

                field("Signature Image"; Rec."Signature Image")
                {
                    Caption = 'Signature Image';
                }
                field("Created By"; Rec."Created By")
                {
                    Caption = 'Contact number';
                }
                field("Modified Date"; Rec."Modified Date")
                {
                    Caption = 'Contact number';
                }
                field("Modified By"; Rec."Modified By")
                {
                    Caption = 'Contact number';
                }


            }
        }
        area(Factboxes)
        {

        }
    }

    actions
    {
        area(Processing)
        {
            action(ActionName)
            {

                trigger OnAction()
                begin

                end;
            }
        }
    }
}