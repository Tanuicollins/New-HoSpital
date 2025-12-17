page 50387 "Phlebotomy Partial List"
{
    PageType = List;
    ApplicationArea = All;
    UsageCategory = Lists;
    SourceTable = "Phlebotomy Request";
    Caption = 'Phlebotomy Partial Samples';
    CardPageId = "Phlebotomy Request Card";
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
                    ToolTip = 'Specifies the unique identifier for the phlebotomy request.';
                }
                field("Lab No."; Rec."Lab No.")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the laboratory number for tracking.';
                }
                field("Patient Name"; Rec."Patient Name")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the name of the patient.';
                }
                field("Patient Type"; Rec."Patient Type")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the type of patient.';
                }
                field("Collection Status"; Rec."Collection Status")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the collection status.';
                    StyleExpr = CollectionStatusStyle;
                }
                field("Partial Collection Date"; Rec."Partial Collection Date")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies when partial collection was done.';
                }
                field("Partial Collection Time"; Rec."Partial Collection Time")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the time of partial collection.';
                }
                field("Collected Volume"; Rec."Collected Volume")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the volume collected so far.';
                }
                field("Remaining Volume"; Rec."Remaining Volume")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the remaining volume needed.';
                }
                field("Tube Types Collected"; Rec."Tube Types Collected")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies which tube types were collected.';
                }
                // field("Remaining Tubes"; Rec."Remaining Tubes")
                // {
                //     ApplicationArea = All;
                //     ToolTip = 'Specifies tubes still needed.';
                // }
                // field("Next Collection Schedule"; Rec."Next Collection Schedule")
                // {
                //     ApplicationArea = All;
                //     ToolTip = 'Specifies when to collect remaining sample.';
                // }
                field("Collected By"; Rec."Collected By")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies who performed the partial collection.';
                }
                // field(Comments; Rec.Comments)
                // {
                //     ApplicationArea = All;
                //     ToolTip = 'Specifies comments about partial collection.';
                // }
            }
        }
    }

    actions
    {
        area(Processing)
        {
            action("Complete Collection")
            {
                ApplicationArea = All;
                Caption = 'Complete Collection';
                Image = Complete;
                Promoted = true;
                PromotedCategory = Process;
                PromotedIsBig = true;
                ToolTip = 'Mark the remaining sample as collected.';

                trigger OnAction()
                begin
                    if Confirm('Mark remaining collection as completed for request %1?', true, Rec."Lab No.") then begin
                        // Rec."Collection Status" := Rec."Collection Status"::"Fully Collected";
                        Rec."Collection Date" := Today();
                        Rec."Collection Time" := Time();

                        Rec.Modify(true);
                        Message('Collection completed for request %1.', Rec."Lab No.");
                    end;
                end;
            }

            action("Schedule Follow-up")
            {
                ApplicationArea = All;
                Caption = 'Schedule Follow-up';
                Image = Calendar;
                Promoted = true;
                PromotedCategory = Process;
                ToolTip = 'Schedule follow-up for remaining collection.';

                trigger OnAction()
                var
                    FollowupDate: Date;
                    FollowupTime: Time;
                begin
                    FollowupDate := Today + 1;
                    FollowupTime := 080000T; // 8:00 AM

                    if Confirm('Schedule follow-up collection for tomorrow at 8:00 AM?') then begin
                        // Rec."Next Collection Schedule" := CreateDateTime(FollowupDate, FollowupTime);
                        Rec.Modify(true);
                        Message('Follow-up scheduled for %1 at %2.', FollowupDate, FollowupTime);
                    end;
                end;
            }

            action("Update Partial Collection")
            {
                ApplicationArea = All;
                Caption = 'Update Partial Collection';
                Image = UpdateDescription;
                Promoted = true;
                PromotedCategory = Process;
                ToolTip = 'Update partial collection details.';

                // trigger OnAction()
                // var
                //     Volume: Decimal;
                //     TubeTypes: Text;
                // begin
                //     Volume := Rec."Collected Volume";
                //     TubeTypes := Rec."Tube Types Collected";

                //     if InputBox('Enter collected volume (ml):', 'Volume Collected', Format(Volume)) and
                //        InputBox('Enter tube types collected:', 'Tube Types', TubeTypes)
                //     then begin
                //         Evaluate(Volume, Volume);
                //         Rec."Collected Volume" := Volume;
                //         Rec."Tube Types Collected" := CopyStr(TubeTypes, 1, 50);
                //         Rec."Remaining Volume" := Rec."Volume Required" - Volume;
                //         Rec.Modify(true);
                //         Message('Partial collection updated for request %1.', Rec."Lab No.");
                //     end;
                // end;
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
                ToolTip = 'Open the detailed phlebotomy request card.';
                // RunObject = Page "Phlebotomy Request Card";
                // RunPageLink = "Request No." = field("Request No.");
            }
        }
    }

    trigger OnOpenPage()
    begin
        Rec.SetRange("Collection Status", Rec."Collection Status"::Partial);
        Rec.SetCurrentKey("Partial Collection Date", "Partial Collection Time");
        Rec.Ascending(false);
    end;

    trigger OnAfterGetRecord()
    begin
        SetStyleExpressions();
    end;

    local procedure SetStyleExpressions()
    begin
        CollectionStatusStyle := 'Attention';
    end;

    var
        CollectionStatusStyle: Text;
}