page 50302 "Patient Card"
{
    PageType = Card;
    ApplicationArea = All;
    UsageCategory = Administration;
    SourceTable = Patient;
    Caption = 'Patient Card';

    layout
    {
        area(Content)
        {
            group("Personal Details")
            {
                Caption = 'Patient Details';
                Editable = IsEditable;


                // Patient Identification

                field("No."; Rec."No.")
                {
                    ApplicationArea = All;
                    Caption = 'Patient No.';
                    Importance = Promoted;
                }
                field(Name; Rec.Name)
                {
                    ApplicationArea = All;
                    Caption = 'Full Name';
                    Importance = Promoted;
                }
                field("Date of Birth"; Rec."Date of Birth")
                {
                    ApplicationArea = All;
                    Caption = 'DOB';
                    Importance = Promoted;
                }
                field("National ID"; Rec."National ID")
                {
                    ApplicationArea = All;
                    Importance = Promoted;
                }
                field(Gender; Rec.Gender)
                {
                    ApplicationArea = All;
                    Importance = Promoted;
                }
            }

            // Patient Demographics
            group(PatientDemographics)
            {
                Caption = 'Patient Demographics';
                Editable = IsEditable;

                field("Marital Status"; Rec."Marital Status")
                {
                    ApplicationArea = All;
                }
                field("Blood Group"; Rec."Blood Group")
                {
                    ApplicationArea = All;
                }
                field(Occupation; Rec.Occupation)
                {
                    ApplicationArea = All;
                }
            }

            // Contact Information
            group(ContactInformation)
            {
                Caption = 'Contact Information';
                Editable = IsEditable;

                field(Address1; Rec.Address)
                {
                    ApplicationArea = All;
                    Caption = 'Patient Address';
                    Importance = Promoted;
                    // MultiLine = true;
                }
                field("Phone No."; Rec."Phone No.")
                {
                    ApplicationArea = All;
                    Caption = 'Telephone';
                    Importance = Promoted;
                }
            }

            // Insurance & Payment
            group(InsurancePayment)
            {
                Caption = 'Insurance & Payment';
                Editable = IsEditable;

                field("NHIF No."; Rec."SHA No.")
                {
                    ApplicationArea = All;
                }
                field("Payment Type"; Rec."Payment Type")
                {
                    ApplicationArea = All;
                }
            }

            // Emergency Contact
            group(EmergencyContact)
            {
                Caption = 'Emergency Contact';
                Editable = IsEditable;

                field("Emergency Contact Name"; Rec."Emergency Contact Name")
                {
                    ApplicationArea = All;
                    Caption = 'Relative Name';
                    Importance = Promoted;
                }
                field("Emergency Contact Address"; Rec."Emergency Contact Address")
                {
                    ApplicationArea = All;
                    Caption = 'Relative Address';
                    Importance = Promoted;
                    // MultiLine = true;
                }
                field("Emergency Contact Relationship"; Rec."Emergency Contact Relationship")
                {
                    ApplicationArea = All;
                    Caption = 'Relationship';
                    Importance = Promoted;
                }
                field("Emergency Contact Phone"; Rec."Emergency Contact Phone")
                {
                    ApplicationArea = All;
                    Caption = 'Relative Phone';
                    Importance = Promoted;
                }
            }

            // Medical & System


            // Registration Details
            group(RegistrationDetails)
            {
                Caption = 'Registration Details';
                Editable = IsEditable;

                field("Registration Date"; Rec."Registration Date")
                {
                    ApplicationArea = All;
                    Editable = false;
                }
                field("Created By"; Rec."Created By")
                {
                    ApplicationArea = All;
                    Editable = false;
                }
                field("Creation DateTime"; Rec."Creation DateTime")
                {
                    ApplicationArea = All;
                    Editable = false;
                }
                field(Status; Rec.Status)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the current status of the application.';
                    Style = Strong;

                }
            }



        }
        // part(VisitHistory; "Patient Visit History")
        // {
        //     ApplicationArea = All;
        //     Caption = 'Visit History';
        //     SubPageLink = "Patient No." = field("No.");
        // }

    }

    actions
    {
        area(Processing)
        {
            action("Register as Customer")
            {
                ApplicationArea = All;
                Caption = 'Register ';
                Image = Customer;
                Promoted = true;
                PromotedCategory = Process;
                PromotedIsBig = true;
                ToolTip = 'Create a customer record for this patient for billing purposes';
                Enabled = Rec."Customer No." = '';

                trigger OnAction()
                var
                    PatientRegistrationMngt: Codeunit "Patient Registration Mngt";
                begin
                    if Confirm('Register patient %1 ? This will create a Patient record in the system.', true, Rec.Name) then
                        if PatientRegistrationMngt.RegisterPatient(Rec) then begin
                            Message('Patient %1 successfully registered as customer. Customer No.: %2', Rec.Name, Rec."Customer No.");
                            Rec.Status := Rec.Status::Summited;
                        end

                        else
                            Error('Patient registration failed. Please check the patient details.');
                end;
            }

            action("Open Customer Card")
            {
                ApplicationArea = All;
                Caption = 'Open Customer Card';
                Image = Customer;
                Promoted = true;
                PromotedCategory = Process;

            }

            action("Edit Photo")
            {
                ApplicationArea = All;
                Caption = 'Edit Photo';
                Image = Picture;
                ToolTip = 'Add or change the patient photo';

                trigger OnAction()
                var
                    InStr: InStream;
                    FileName: Text;
                begin
                    if UploadIntoStream('Select Patient Photo', '', 'Image Files (*.bmp;*.jpg;*.jpeg;*.png)|*.bmp;*.jpg;*.jpeg;*.png', FileName, InStr) then begin
                        // Rec.Photo.ImportStream(InStr, FileName);
                        Rec.Modify(true);
                    end;
                end;
            }
        }
    }
    var
        IsEditable: Boolean;
        StatusStyleExpr: Text;

    trigger OnOpenPage()
    begin
        IsEditable := (Rec.Status = Rec.Status::Draft);
        // No changes needed here
    end;

    trigger OnAfterGetCurrRecord()
    begin
        IsEditable := (Rec.Status = Rec.Status::Draft);

    end;

    local procedure SetStatusStyle()
    begin
        case Rec.Status of
            Rec.Status::Draft:
                StatusStyleExpr := 'Standard';
            Rec.Status::Summited:
                StatusStyleExpr := 'Favorable';
            Rec.Status::"In Triage":
                StatusStyleExpr := 'Ambiguous';
            Rec.Status::"Seen Doctor":
                StatusStyleExpr := 'Strong';
            Rec.Status::"Completed ":
                StatusStyleExpr := 'Unfavorable';
        end;
    end;

}