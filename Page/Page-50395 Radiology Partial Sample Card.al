page 50395 "Radiology Partial Sample Card"
{
    ApplicationArea = All;
    Caption = 'Radiology Partial Sample';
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

            group(PartialSample)
            {
                Caption = 'Partial Sample Details';
                field("Partial Sample Date"; Rec."Request Date")
                {
                    ApplicationArea = All;
                    Caption = 'Partial Sample Date';
                    ToolTip = 'Specifies the date when partial sample was taken.';
                }
                field("Partial Sample Time"; Rec."Scheduled Time")
                {
                    ApplicationArea = All;
                    Caption = 'Partial Sample Time';
                    ToolTip = 'Specifies the time when partial sample was taken.';
                }
                field("Sample Type"; Rec."Procedure Code")
                {
                    ApplicationArea = All;
                    Caption = 'Sample Type';
                    ToolTip = 'Specifies the type of sample collected.';
                }
                field("Collection Method"; Rec."Procedure Description")
                {
                    ApplicationArea = All;
                    Caption = 'Collection Method';
                    ToolTip = 'Specifies the method used for sample collection.';
                }
                field("Collected By"; Rec."Requested By")
                {
                    ApplicationArea = All;
                    Caption = 'Collected By';
                    ToolTip = 'Specifies who collected the partial sample.';
                }
                field("Partial Sample Status"; Rec.Status)
                {
                    ApplicationArea = All;
                    Caption = 'Partial Sample Status';
                    ToolTip = 'Specifies the status of the partial sample.';
                }
            }

            group(Notes)
            {
                // Caption = 'Notes';
                // field("Partial Sample Notes"; Rec.Comments)
                // {
                //     ApplicationArea = All;
                //     Caption = 'Sample Notes';
                //     ToolTip = 'Specifies notes about the partial sample.';
                //     MultiLine = true;
                // }
            }
        }
    }

    actions
    {
        area(Processing)
        {
            action(ProcessPartial)
            {
                ApplicationArea = All;
                Caption = 'Process Partial Sample';
                Image = Complete;
                Promoted = true;
                PromotedCategory = Process;
                ToolTip = 'Process the partial sample collection.';

                trigger OnAction()
                begin
                    Message('Partial sample processed for request %1', Rec."Request No.");
                end;
            }

            action(MarkAsCollected)
            {
                ApplicationArea = All;
                Caption = 'Mark as Fully Collected';
                Image = Check;
                Promoted = true;
                PromotedCategory = Process;
                ToolTip = 'Mark the sample as fully collected.';

                trigger OnAction()
                begin
                    if Confirm('Mark sample as fully collected?', true) then
                        Message('Sample marked as fully collected.');
                end;
            }
        }

        area(Navigation)
        {
            action(GoToMainRequest)
            {
                ApplicationArea = All;
                Caption = 'View Main Request';
                Image = View;
                Promoted = true;
                PromotedCategory = Category4;
                ToolTip = 'View the main radiology request.';

                trigger OnAction()
                begin
                    Page.Run(Page::"Radiology Request Card", Rec);
                end;
            }
        }
    }
}