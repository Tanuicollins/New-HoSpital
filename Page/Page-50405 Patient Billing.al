page 50405 "Patient Billing"
{
    PageType = Card;
    ApplicationArea = All;
    UsageCategory = Documents;
    SourceTable = "Patient Billing";
    Caption = 'Billing Card';

    layout
    {
        area(Content)
        {
            group(General)
            {
                Caption = 'General';

                field("No."; Rec."No.")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the number of the prescription.';
                    ShowMandatory = true;
                }
                field("Patient No."; Rec."Patient No.")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the patient number.';
                    ShowMandatory = true;

                    trigger OnValidate()
                    begin
                        CurrPage.Update(true);
                    end;
                }
                field("Patient Name"; Rec."Patient Name")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the name of the patient.';
                }
                // field("Physician No."; Rec."Physician No.")
                // {
                //     ApplicationArea = All;
                //     ToolTip = 'Specifies the physician number.';
                //     ShowMandatory = true;

                //     trigger OnValidate()
                //     begin
                //         CurrPage.Update(true);
                //     end;
                // }
                // field("Physician Name"; Rec."Physician Name")
                // {
                //     ApplicationArea = All;
                //     ToolTip = 'Specifies the name of the physician.';
                // }
                field("Prescription Date"; Rec."Prescription Date")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the date when the prescription was created.';
                }
                field(Status; Rec.Status)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the status of the prescription.';
                }
                field("Total Amount"; Rec."Total Amount")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the total amount of the prescription.';
                    Editable = false;
                }

                field("Created Date"; Rec."SystemCreatedAt")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies when the prescription was created.';
                    Editable = false;
                }
                field("Created By"; Rec."Created By")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies who created the prescription.';
                    Editable = false;
                }
                field("Last Modified Date"; Rec."Last Modified DateTime")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies when the prescription was last modified.';
                    Editable = false;
                }
                field("Modified By"; Rec."Modified By")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies when the prescription was last modified.';
                    Editable = false;
                }

            }


            part(PrescriptionLines; "Billing Lines")
            {
                ApplicationArea = All;
                SubPageLink = "Prescription No." = field("No.");
                Caption = 'Prescription Lines';
            }
        }
    }
    actions
    {
        area(Processing)
        {


        }

        area(Navigation)
        {
            action(PatientCard)
            {
                ApplicationArea = All;
                Caption = 'Patient Card';
                Image = Customer;
                RunObject = page "Patient Card";
                RunPageLink = "No." = field("Patient No.");
                ToolTip = 'View the patient details.';
            }

            action(PhysicianCard)
            {
                ApplicationArea = All;
                Caption = 'Physician Card';
                Image = Contact;
                // RunObject = page "Physician Card";
                // RunPageLink = "No." = field("Physician No.");
                ToolTip = 'View the physician details.';
            }
        }

        area(Reporting)
        {
            action(PrescriptionDetails)
            {
                ApplicationArea = All;
                Caption = 'Prescription Details Report';
                Image = Report;
                ToolTip = 'View detailed prescription report.';

                trigger OnAction()
                begin
                    // Report.Run(Report::"Prescription Details", true, false, Rec);
                    Message('Prescription details report would be generated.');
                end;
            }
        }
    }

    trigger OnAfterGetCurrRecord()
    begin
        // UpdateControls();
    end;

    trigger OnAfterGetRecord()
    begin
        // UpdateControls();
    end;

    trigger OnNewRecord(BelowxRec: Boolean)
    begin
        Rec."Prescription Date" := WorkDate();
        Rec.Status := Rec.Status::Open;
    end;

    trigger OnOpenPage()
    begin
        UpdateControls();
    end;

    local procedure UpdateControls()
    begin
        IsReleased := Rec.Status = Rec.Status::Released;
        IsOpen := Rec.Status = Rec.Status::Open;
    end;

    var

        IsReleased: Boolean;

        IsOpen: Boolean;
}