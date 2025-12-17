page 50394 "Radiology Dispatched Samples"
{
    ApplicationArea = All;
    Caption = 'Dispatched Radiology Samples';
    PageType = List;
    SourceTable = "Radiology Request";
    CardPageId = "Radiology Request Card";
    ;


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
                field("Dispatch Date"; Rec."Request Date") // You might want to add a specific Dispatch Date field
                {
                    ApplicationArea = All;
                    Caption = 'Dispatch Date';
                    ToolTip = 'Specifies the date when the sample was dispatched.';
                }
                field("Dispatched To"; Rec."Requested By") // You might want to add a specific Dispatched To field
                {
                    ApplicationArea = All;
                    Caption = 'Dispatched To';
                    ToolTip = 'Specifies where the sample was dispatched to.';
                }
                field("Tracking Number"; Rec."Request No.") // You might want to add a specific Tracking Number field
                {
                    ApplicationArea = All;
                    Caption = 'Tracking Number';
                    ToolTip = 'Specifies the tracking number for the dispatched sample.';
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
            action(MarkAsReceived)
            {
                ApplicationArea = All;
                Caption = 'Mark as Received by Lab';
                Image = Receipt;
                Promoted = true;
                PromotedCategory = Process;
                ToolTip = 'Mark the selected dispatched sample as received by the laboratory.';

                trigger OnAction()
                begin
                    if Confirm('Mark sample %1 as received by lab?', true, Rec."Request No.") then begin
                        Message('Sample %1 marked as received by lab', Rec."Request No.");
                        // Add receive logic here
                    end;
                end;
            }

            action(TrackShipment)
            {
                ApplicationArea = All;
                Caption = 'Track Shipment';
                Image = Track;
                Promoted = true;
                PromotedCategory = Process;
                ToolTip = 'Track the shipment of the dispatched sample.';

                trigger OnAction()
                begin
                    Message('Tracking shipment for request %1', Rec."Request No.");
                    // Add tracking logic here
                end;
            }
        }

        area(Reporting)
        {
            action(DispatchReport)
            {
                ApplicationArea = All;
                Caption = 'Dispatch Report';
                Image = Report;
                Promoted = true;
                PromotedCategory = Report;
                ToolTip = 'Generate dispatch report for selected samples.';

                trigger OnAction()
                begin
                    Message('Generating dispatch report...');
                    // Add report generation logic here
                end;
            }
        }

        area(Navigation)
        {
            action(ViewRequest)
            {
                ApplicationArea = All;
                Caption = 'View Original Request';
                Image = View;
                Promoted = true;
                PromotedCategory = Category4;
                ToolTip = 'View the original radiology request.';

                trigger OnAction()
                begin
                    Page.Run(Page::"Radiology Request Card", Rec);
                end;
            }
        }
    }

    trigger OnOpenPage()
    begin
        // Filter to show only dispatched samples
        // You might need to add a specific field to track dispatch status
        Rec.SetRange(Status, Rec.Status::Completed); // Adjust based on your status logic
    end;
}