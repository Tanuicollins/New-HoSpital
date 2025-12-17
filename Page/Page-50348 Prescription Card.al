page 50348 "Prescription Card"
{
    PageType = Card;
    ApplicationArea = All;
    UsageCategory = Documents;
    SourceTable = "Prescription Header";
    Caption = 'Prescription Card';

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
                field("Physician No."; Rec."Physician No.")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the physician number.';
                    ShowMandatory = true;

                    trigger OnValidate()
                    begin
                        CurrPage.Update(true);
                    end;
                }
                field("Physician Name"; Rec."Physician Name")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the name of the physician.';
                }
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
                field("Created By"; Rec."SystemCreatedBy")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies who created the prescription.';
                    Editable = false;
                }
                field("Last Modified Date"; Rec."SystemModifiedAt")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies when the prescription was last modified.';
                    Editable = false;
                }

            }


            part(PrescriptionLines; "Prescription Lines")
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
            action(ViewSalesOrder)
            {
                ApplicationArea = All;
                Caption = 'View Sales Order';
                Image = Order;
                Promoted = true;
                PromotedCategory = Process;
                ToolTip = 'View the sales order created for this prescription';
                // Enabled = Rec."Sales Order No." <> '';

                trigger OnAction()
                var
                    SalesHeader: Record "Sales Header";
                begin
                    // if not SalesHeader.Get(SalesHeader."Document Type"::Order, Rec."Sales Order No.") then
                    //     Error('Sales order %1 not found.', Rec."Sales Order No.");

                    // Page.Run(Page::"Sales Order", SalesHeader);
                end;
            }
            action(PostInvoiceSales)
            {
                Caption = 'Post Prescription (Sales Invoice)';
                Image = Post;
                ApplicationArea = All;
                Promoted = true;
                PromotedCategory = Process;
                PromotedIsBig = true;

                trigger OnAction()
                var
                    PrescriptionBilling: Codeunit "patient Billing";
                begin
                    if Rec.Status = Rec.Status::Posted then
                        Error('This prescription has already been posted.');

                    if not Confirm('Do you want to post prescription %1 as a sales invoice?', true, Rec."No.") then
                        exit;

                    PrescriptionBilling.ProcessPrescription_Sales(Rec);
                    CurrPage.Update();
                end;
            }
            action(Release)
            {
                ApplicationArea = All;
                Caption = 'Release';
                Image = ReleaseDoc;
                Promoted = true;
                PromotedCategory = Process;
                PromotedIsBig = true;
                ToolTip = 'Release the prescription to indicate it is active.';
                Enabled = Rec.Status = Rec.Status::Open;

                trigger OnAction()
                begin
                    if Confirm('Are you sure you want to release prescription %1?', true, Rec."No.") then begin
                        Rec.Status := Rec.Status::Released;
                        Rec.Modify();
                        Message('Prescription %1 has been released.', Rec."No.");
                        CurrPage.Update();
                    end;
                end;
            }

            action(Reopen)
            {
                ApplicationArea = All;
                Caption = 'Reopen';
                Image = ReOpen;
                Promoted = true;
                PromotedCategory = Process;
                ToolTip = 'Reopen the prescription to make changes.';
                Enabled = Rec.Status = Rec.Status::Released;

                trigger OnAction()
                begin
                    if Confirm('Are you sure you want to reopen prescription %1?', true, Rec."No.") then begin
                        Rec.Status := Rec.Status::Open;
                        Rec.Modify();
                        Message('Prescription %1 has been reopened.', Rec."No.");
                        CurrPage.Update();
                    end;
                end;
            }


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