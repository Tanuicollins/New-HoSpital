page 50398 "Radiology Dispatched  Card"
{
    ApplicationArea = All;
    Caption = 'Dispatched Radiology Sample';
    PageType = Card;
    SourceTable = "Radiology Request";
    DelayedInsert = true;

    layout
    {
        area(content)
        {
            group(General)
            {
                Caption = 'General';
                field("Request No."; Rec."Request No.")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the number of the radiology request.';
                    Editable = false;
                }
                field("Patient No."; Rec."Patient No.")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the patient number.';
                    Editable = false;
                }
                field("Patient Name"; Rec."Patient Name")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the name of the patient.';
                    Editable = false;
                }
            }

            group(DispatchDetails)
            {
                Caption = 'Dispatch Details';
                field("Dispatch Date"; Rec."Request Date")
                {
                    ApplicationArea = All;
                    Caption = 'Dispatch Date';
                    ToolTip = 'Specifies the date when sample was dispatched.';
                }
                field("Dispatch Time"; Rec."Scheduled Time")
                {
                    ApplicationArea = All;
                    Caption = 'Dispatch Time';
                    ToolTip = 'Specifies the time when sample was dispatched.';
                }
                field("Dispatched To"; Rec."Requested By")
                {
                    ApplicationArea = All;
                    Caption = 'Dispatched To';
                    ToolTip = 'Specifies where the sample was dispatched to.';
                }
                field("Tracking Number"; Rec."Procedure Code")
                {
                    ApplicationArea = All;
                    Caption = 'Tracking Number';
                    ToolTip = 'Specifies the tracking number for the dispatched sample.';
                }
                field("Carrier"; Rec."Procedure Description")
                {
                    ApplicationArea = All;
                    Caption = 'Carrier';
                    ToolTip = 'Specifies the carrier used for dispatch.';
                }
                field("Estimated Delivery"; Rec."Scheduled Date")
                {
                    ApplicationArea = All;
                    Caption = 'Estimated Delivery';
                    ToolTip = 'Specifies the estimated delivery date.';
                }
            }

            group(DispatchNotes)
            {
                // Caption = 'Dispatch Notes';
                // field("Dispatch Instructions"; Rec.Comments)
                // {
                //     ApplicationArea = All;
                //     Caption = 'Dispatch Instructions';
                //     ToolTip = 'Specifies special dispatch instructions.';
                //     MultiLine = true;
                // }
            }
        }
    }

    actions
    {
        area(Processing)
        {
            action(MarkAsDelivered)
            {
                ApplicationArea = All;
                Caption = 'Mark as Delivered';
                Image = Receipt;
                Promoted = true;
                PromotedCategory = Process;
                ToolTip = 'Mark the dispatched sample as delivered.';

                trigger OnAction()
                begin
                    if Confirm('Mark sample as delivered?', true) then
                        Message('Sample marked as delivered.');
                end;
            }

            action(TrackShipment)
            {
                ApplicationArea = All;
                Caption = 'Track Shipment';
                Image = Track;
                Promoted = true;
                PromotedCategory = Process;
                ToolTip = 'Track the shipment of the sample.';

                trigger OnAction()
                begin
                    Message('Tracking shipment for request %1', Rec."Request No.");
                end;
            }
        }
    }
}