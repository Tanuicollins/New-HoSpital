page 50396 "Radiology Collected  Card"
{
    ApplicationArea = All;
    Caption = 'Collected Radiology Sample';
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

            group(CollectionDetails)
            {
                Caption = 'Collection Details';
                field("Collection Date"; Rec."Request Date")
                {
                    ApplicationArea = All;
                    Caption = 'Collection Date';
                    ToolTip = 'Specifies the date when sample was collected.';
                }
                field("Collection Time"; Rec."Scheduled Time")
                {
                    ApplicationArea = All;
                    Caption = 'Collection Time';
                    ToolTip = 'Specifies the time when sample was collected.';
                }
                field("Collected By"; Rec."Requested By")
                {
                    ApplicationArea = All;
                    Caption = 'Collected By';
                    ToolTip = 'Specifies who collected the sample.';
                }
                field("Sample Condition"; Rec.Status)
                {
                    ApplicationArea = All;
                    Caption = 'Sample Condition';
                    ToolTip = 'Specifies the condition of the collected sample.';
                }
                field("Collection Method"; Rec."Procedure Description")
                {
                    ApplicationArea = All;
                    Caption = 'Collection Method';
                    ToolTip = 'Specifies the method used for sample collection.';
                }
            }

            group(QualityCheck)
            {
                Caption = 'Quality Check';
                field("Quality Check Passed"; Rec."Contrast Used")
                {
                    ApplicationArea = All;
                    Caption = 'Quality Check Passed';
                    ToolTip = 'Specifies if the sample passed quality check.';
                }
                // field("Quality Notes"; Rec.Comments)
                // {
                //     ApplicationArea = All;
                //     Caption = 'Quality Notes';
                //     ToolTip = 'Specifies quality check notes.';
                //     MultiLine = true;
                // }
            }
        }
    }

    actions
    {
        area(Processing)
        {
            action(MarkForDispatch)
            {
                ApplicationArea = All;
                Caption = 'Mark for Dispatch';
                Image = Shipment;
                Promoted = true;
                PromotedCategory = Process;
                ToolTip = 'Mark the collected sample for dispatch.';

                trigger OnAction()
                begin
                    if Confirm('Mark sample for dispatch?', true) then
                        Message('Sample marked for dispatch.');
                end;
            }

            action(PrintCollectionLabel)
            {
                ApplicationArea = All;
                Caption = 'Print Collection Label';
                Image = Print;
                Promoted = true;
                PromotedCategory = Process;
                ToolTip = 'Print collection label for the sample.';

                trigger OnAction()
                begin
                    Message('Printing collection label for request %1', Rec."Request No.");
                end;
            }
        }
    }
}