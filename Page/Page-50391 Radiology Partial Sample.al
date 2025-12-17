page 50391 "Radiology Partial Sample"
{
    ApplicationArea = All;
    Caption = 'Radiology Partial Samples';
    PageType = List;
    SourceTable = "Radiology Request";
    CardPageId = "Radiology Request Card";
    Editable = false;
    InsertAllowed = false;
    ModifyAllowed = false;
    DeleteAllowed = false;

    layout
    {
        area(content)
        {
            repeater(General)
            {
                field("Request No."; Rec."Request No.")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the number of the radiology request.';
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
                field("Procedure Code"; Rec."Procedure Code")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the radiology procedure code.';
                }
                field("Procedure Description"; Rec."Procedure Description")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the description of the radiology procedure.';
                }
                field("Request Date"; Rec."Request Date")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the date when the request was created.';
                }
                field(Status; Rec.Status)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the status of the radiology request.';
                }
                field("Scheduled Date"; Rec."Scheduled Date")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the scheduled date for the procedure.';
                }
            }
        }
    }

    actions
    {
        area(Processing)
        {
            action(ProcessPartialSample)
            {
                ApplicationArea = All;
                Caption = 'Process Partial Sample';
                Image = CalculateCost;
                Promoted = true;
                PromotedCategory = Process;
                ToolTip = 'Process partial sample for the selected radiology request.';

                trigger OnAction()
                begin
                    Message('Partial sample processing for request %1', Rec."Request No.");
                    // Add your partial sample processing logic here
                end;
            }

            action(ViewRequestDetails)
            {
                ApplicationArea = All;
                Caption = 'View Request Details';
                Image = ViewDetails;
                Promoted = true;
                PromotedCategory = Process;
                ToolTip = 'View detailed information about the radiology request.';

                trigger OnAction()
                begin
                    Page.Run(Page::"Radiology Request Card", Rec);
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
                Promoted = true;
                PromotedCategory = Category4;
                ToolTip = 'View the patient card for the selected request.';

                trigger OnAction()
                var
                    Patient: Record Patient;
                begin
                    if Patient.Get(Rec."Patient No.") then
                        Page.Run(Page::"Patient Card", Patient);
                end;
            }
        }
    }

    trigger OnOpenPage()
    begin
        // Filter to show only pending or in-progress requests for partial samples
        Rec.SetRange(Status, Rec.Status::Pending);
        // Rec.SetRange(Status, Rec.Status::InProgress); // Uncomment if you have InProgress status
    end;
}