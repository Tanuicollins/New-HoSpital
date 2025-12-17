page 50347 "Prescription List"
{
    PageType = List;
    ApplicationArea = All;
    UsageCategory = Lists;
    SourceTable = "Prescription Header";
    CardPageId = "Prescription Card";
    Caption = 'Prescriptions';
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
                    ToolTip = 'Specifies the number of the prescription.';
                }
                field("Patient No."; Rec."Patient No.")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the patient number.';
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
                }
            }
        }
    }

    actions
    {
        area(Processing)
        {
            // action(NewPrescription)
            // {
            //     ApplicationArea = All;
            //     Caption = 'New Prescription';
            //     Image = NewDocument;
            //     Promoted = true;
            //     PromotedCategory = Process;
            //     PromotedIsBig = true;
            //     ToolTip = 'Create a new prescription.';

            //     trigger OnAction()
            //     begin
            //         Rec.Init();
            //         Rec.Insert(true);
            //         Page.Run(Page::"Prescription Card", Rec);
            //     end;
            // }

            // action(ReleasePrescription)
            // {
            //     ApplicationArea = All;
            //     Caption = 'Release';
            //     Image = ReleaseDoc;
            //     Promoted = true;
            //     PromotedCategory = Process;
            //     ToolTip = 'Release the prescription.';

            //     trigger OnAction()
            //     begin
            //         Rec.TestField(Status, Rec.Status::Open);
            //         Rec.Status := Rec.Status::Released;
            //         Rec.Modify();
            //         Message('Prescription %1 has been released.', Rec."No.");
            //     end;
            // }

            // action(PrintPrescription)
            // {
            //     ApplicationArea = All;
            //     Caption = 'Print';
            //     Image = Print;
            //     Promoted = true;
            //     PromotedCategory = Report;
            //     ToolTip = 'Print the prescription.';

            //     trigger OnAction()
            //     begin
            //         // Code to print prescription report
            //         Message('Print functionality would be implemented here.');
            //     end;
            // }
        }

        area(Navigation)
        {
            // action(PrescriptionLines)
            // {
            //     ApplicationArea = All;
            //     Caption = 'Prescription Lines';
            //     Image = Lines;
            //     RunObject = page "Prescription Lines";
            //     RunPageLink = "Prescription No." = field("No.");
            //     ToolTip = 'View the prescription lines.';
            // }

            action(PatientCard)
            {
                ApplicationArea = All;
                Caption = 'Patient Card';
                Image = Customer;
                RunObject = page "Patient Card";
                RunPageLink = "No." = field("Patient No.");
                ToolTip = 'View the patient card.';
            }
        }

        area(Reporting)
        {
            action(PrescriptionReport)
            {
                ApplicationArea = All;
                Caption = 'Prescription Report';
                Image = Report;
                ToolTip = 'View prescription reports.';

                trigger OnAction()
                begin
                    // Code to run prescription report
                    Message('Prescription report would be generated here.');
                end;
            }
        }
    }

    var

        IsVisible: Boolean;
}