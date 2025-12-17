page 50392 "Radiology Collected Samples"
{
    ApplicationArea = All;
    Caption = 'Collected Radiology Samples';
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
                field("Collection Date"; Rec."Request Date") // You might want to add a specific Collection Date field
                {
                    ApplicationArea = All;
                    Caption = 'Collection Date';
                    ToolTip = 'Specifies the date when the sample was collected.';
                }
                field("Collected By"; Rec."Requested By") // You might want to add a specific Collected By field
                {
                    ApplicationArea = All;
                    Caption = 'Collected By';
                    ToolTip = 'Specifies who collected the sample.';
                }
                field(Status; Rec.Status)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the status of the radiology request.';
                }
            }
        }
    }

    actions
    {
        area(Processing)
        {
            action(MarkAsDispatched)
            {
                ApplicationArea = All;
                Caption = 'Mark as Dispatched';
                Image = Shipment;
                Promoted = true;
                PromotedCategory = Process;
                ToolTip = 'Mark the selected collected sample as dispatched to the lab.';

                trigger OnAction()
                begin
                    if Confirm('Mark sample %1 as dispatched?', true, Rec."Request No.") then begin
                        Message('Sample %1 marked as dispatched', Rec."Request No.");
                        // Add dispatch logic here
                    end;
                end;
            }

            action(ViewCollectionDetails)
            {
                ApplicationArea = All;
                Caption = 'View Collection Details';
                Image = ViewDetails;
                Promoted = true;
                PromotedCategory = Process;
                ToolTip = 'View detailed collection information.';

                trigger OnAction()
                begin
                    Message('Collection details for request %1', Rec."Request No.");
                    // Add collection details logic here
                end;
            }
        }

        area(Reporting)
        {
            action(CollectionReport)
            {
                ApplicationArea = All;
                Caption = 'Collection Report';
                Image = Report;
                Promoted = true;
                PromotedCategory = Report;
                ToolTip = 'Generate collection report for selected samples.';

                trigger OnAction()
                begin
                    Message('Generating collection report...');
                    // Add report generation logic here
                end;
            }
        }
    }

    trigger OnOpenPage()
    begin
        // Filter to show only collected samples
        // You might need to add a specific field to track collection status
        Rec.SetRange(Status, Rec.Status::Completed); // Adjust based on your status logic
    end;
}