page 50389 "Phlebotomy Collected List"
{

    PageType = List;
    ApplicationArea = All;
    UsageCategory = Lists;
    SourceTable = "Phlebotomy Request";
    Caption = 'Phlebotomy Samples Collected';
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
                field("Collection Date"; Rec."Collection Date")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies when collection was completed.';
                }
                field("Collection Time"; Rec."Collection Time")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the time of collection.';
                }
                field("Collected By"; Rec."Collected By")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies who performed the collection.';
                }
                field("Collected Volume"; Rec."Collected Volume")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the total volume collected.';
                }
                field("Tube Types Collected"; Rec."Tube Types Collected")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies all tube types collected.';
                }

            }
        }
    }

    actions
    {
        area(Processing)
        {
            action("Mark Ready for Dispatch")
            {
                ApplicationArea = All;
                Caption = 'Mark Ready for Dispatch';
                Image = Ship;
                Promoted = true;
                PromotedCategory = Process;
                PromotedIsBig = true;
                ToolTip = 'Mark sample as ready for dispatch to laboratory.';

                trigger OnAction()
                begin
                    if Confirm('Mark sample for request %1 as ready for dispatch?', true, Rec."Lab No.") then begin
                        // Rec."Ready for Dispatch" := true;
                        Rec.Modify(true);
                        Message('Sample for request %1 marked as ready for dispatch.', Rec."Lab No.");
                    end;
                end;
            }

            action("Dispatch to Lab")
            {
                ApplicationArea = All;
                Caption = 'Dispatch to Lab';
                Image = Shipment;
                Promoted = true;
                PromotedCategory = Process;
                ToolTip = 'Dispatch the collected sample to laboratory.';

                // trigger OnAction()
                // begin
                //     if Confirm('Dispatch sample for request %1 to lab?', true, Rec."Lab No.") then begin
                //         Rec."Dispatch Status" := Rec."Dispatch Status"::Dispatched;
                //         Rec."Dispatched Date" := Today();
                //         Rec."Dispatched Time" := Time();
                //         Rec."Dispatched By" := UserId;
                //         Rec.Modify(true);
                //         Message('Sample for request %1 dispatched to lab.', Rec."Lab No.");
                //     end;
                // end;
            }

            action("Update Sample Quality")
            {
                ApplicationArea = All;
                Caption = 'Update Sample Quality';
                Image = Status;
                Promoted = true;
                PromotedCategory = Process;
                ToolTip = 'Update the quality assessment of collected sample.';

                trigger OnAction()
                var
                    QualityOptions: Option "Good","Hemolyzed","Clotted","Insufficient","Lipemic";
                    Quality: Integer;
                begin
                    QualityOptions := QualityOptions::Good;
                    if Dialog.Confirm('Select sample quality:%1. Good%2. Hemolyzed%3. Clotted%4. Insufficient%5. Lipemic', true, Quality) then begin
                        // Rec."Sample Quality" := Format(Quality);
                        Rec.Modify(true);
                        Message('Sample quality updated for request %1.', Rec."Lab No.");
                    end;
                end;
            }

            action("Batch Dispatch")
            {
                ApplicationArea = All;
                Caption = 'Batch Dispatch';
                Image = Batch;
                Promoted = true;
                PromotedCategory = Process;
                ToolTip = 'Dispatch multiple samples to lab at once.';

                //     trigger OnAction()
                //     var
                //         PhlebotomyRequest: Record "Phlebotomy Request";
                //         Count: Integer;
                //     begin
                //         CurrPage.SetSelectionFilter(PhlebotomyRequest);
                //         Count := PhlebotomyRequest.Count;

                //         if Count = 0 then
                //             Error('Please select samples to dispatch.');

                //         if Confirm('Dispatch %1 selected samples to lab?', true, Count) then begin
                //             PhlebotomyRequest.ModifyAll("Dispatch Status", PhlebotomyRequest."Dispatch Status"::Dispatched);
                //             PhlebotomyRequest.ModifyAll("Dispatched Date", Today());
                //             PhlebotomyRequest.ModifyAll("Dispatched Time", Time());
                //             PhlebotomyRequest.ModifyAll("Dispatched By", UserId);
                //             Message('%1 samples dispatched to lab.', Count);
                //         end;
                //     end;
                // }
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
        Rec.SetRange("Collection Status", Rec."Collection Status"::"Fully Collected");
        Rec.SetCurrentKey("Collection Date", "Collection Time");
        Rec.Ascending(false);
    end;

    trigger OnAfterGetRecord()
    begin
        SetStyleExpressions();
    end;

    local procedure SetStyleExpressions()
    begin
        CollectionStatusStyle := 'Favorable';

        // if Rec."Sample Quality" in ['Hemolyzed', 'Clotted', 'Insufficient', 'Lipemic'] then
        // //     SampleQualityStyle := 'Unfavorable'
        // else
        //     SampleQualityStyle := 'Favorable';
    end;

    var
        CollectionStatusStyle: Text;
        SampleQualityStyle: Text;
}