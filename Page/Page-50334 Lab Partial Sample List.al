page 50334 "Lab Partial Sample List"
{
    PageType = List;
    ApplicationArea = All;
    UsageCategory = Lists;
    SourceTable = "Lab Test Request";
    Caption = 'Partial Samples';
    CardPageId = "Lab Test Request Card";
    Editable = false;

    layout
    {
        area(Content)
        {
            repeater(General)
            {
                field("Request No."; Rec."Request No.")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the unique identifier for the lab test request.';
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
                field("Test Code"; Rec."Test Code")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the code for the laboratory test.';
                }
                field("Test Description"; Rec."Test Description")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the description of the laboratory test.';
                }
                field("Collection Status"; Rec."Collection Status")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies if sample is ready to be dispatched to lab.';
                }
                field("Collection Date"; Rec."Collection Date")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the date when partial sample was collected.';
                }
                field("Collection Time"; Rec."Collection Time")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the time when partial sample was collected.';
                }
                field("Collected By"; Rec."Collected By")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies who collected the partial sample.';
                }
                field("Sample Condition"; Rec."Sample Condition")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the condition of the partial sample.';
                }
                field("Remaining Sample Needed"; Rec."Remaining Sample Needed")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies if additional sample is required.';
                }
                // field(Comments; Rec.Comments)
                // {
                //     ApplicationArea = All;
                //     ToolTip = 'Specifies any comments about the partial sample.';
                // }
            }
        }
    }

    actions
    {
        area(Processing)
        {
            action("Mark Full Sample Collected")
            {
                ApplicationArea = All;
                Caption = 'Mark Full Sample Collected';
                Image = Complete;
                Promoted = true;
                PromotedCategory = Process;
                PromotedIsBig = true;
                ToolTip = 'Mark that full sample has been collected.';

                trigger OnAction()
                begin
                    if Confirm('Mark request %1 as full sample collected?', true, Rec."Request No.") then begin
                        Rec."Collection Status" := Rec."Collection Status"::"Sample Collected";
                        Rec."Collection Date" := Today();
                        Rec."Collection Time" := Time();
                        Rec.Modify(true);
                        Message('Request %1 marked as full sample collected.', Rec."Request No.");
                    end;
                end;
            }

            action("Request Additional Sample")
            {
                ApplicationArea = All;
                Caption = 'Request Additional Sample';
                Image = Reminder;
                Promoted = true;
                PromotedCategory = Process;
                ToolTip = 'Send request for additional sample collection.';

                trigger OnAction()
                begin
                    Message('Additional sample request sent for patient %1.', Rec."Patient Name");
                end;
            }
        }

        area(Navigation)
        {
            action(OpenRequestCard)
            {
                ApplicationArea = All;
                Caption = 'Open Request Card';
                Image = Edit;
                Promoted = true;
                PromotedCategory = Process;
                ToolTip = 'Open the detailed lab test request card.';
                RunObject = Page "Lab Test Request Card";
                RunPageLink = "Request No." = field("Request No.");
            }

            action(ShowAllPartialSamples)
            {
                ApplicationArea = All;
                Caption = 'Show All Partial Samples';
                Image = Filter;
                Promoted = true;
                PromotedCategory = Process;
                ToolTip = 'Show all partial samples.';

                trigger OnAction()
                begin
                    Rec.SetRange("Collection Status", Rec."Collection Status"::Partial);
                    CurrPage.Update(false);
                end;
            }
        }
    }

    trigger OnOpenPage()
    begin
        Rec.SetRange("Collection Status", Rec."Collection Status"::Partial);
        Rec.SetCurrentKey("Collection Date", "Collection Time");
        Rec.Ascending(false);
    end;
}