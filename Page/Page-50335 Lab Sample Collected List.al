page 50335 "Lab Sample Collected List"
{
    PageType = List;
    ApplicationArea = All;
    UsageCategory = Lists;
    SourceTable = "Lab Test Request";
    Caption = 'Samples Collected';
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
                // field("Patient No."; Rec."Patient No.")
                // {
                //     ApplicationArea = All;
                //     ToolTip = 'Specifies the patient number.';
                // }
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
                field("Collection Date"; Rec."Collection Date")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the date when sample was collected.';
                }
                field("Collection Time"; Rec."Collection Time")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the time when sample was collected.';
                }
                field("Collected By"; Rec."Collected By")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies who collected the sample.';
                }
                field("Sample Type"; Rec."Sample Type")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the type of sample collected.';
                }
                field("Sample Quantity"; Rec."Sample Quantity")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the quantity of sample collected.';
                }
                field("Sample Condition"; Rec."Sample Condition")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the condition of the sample.';
                    StyleExpr = SampleConditionStyle;
                }
                field("Ready for Dispatch"; Rec."Ready for Dispatch")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies if sample is ready to be dispatched to lab.';
                }
                field("Collection Status"; Rec."Collection Status")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies if sample is ready to be dispatched to lab.';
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
                    if Confirm('Mark sample for request %1 as ready for dispatch?', true, Rec."Request No.") then begin
                        Rec."Ready for Dispatch" := true;
                        Rec.Modify(true);
                        Message('Sample for request %1 marked as ready for dispatch.', Rec."Request No.");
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
                ToolTip = 'Dispatch the sample to laboratory.';

                trigger OnAction()
                begin
                    if Confirm('Dispatch sample for request %1 to lab?', true, Rec."Request No.") then begin
                        Rec."Dispatch Status" := Rec."Dispatch Status"::Dispatched;
                        Rec."Dispatched Date" := Today();
                        Rec."Dispatched Time" := Time();
                        Rec."Dispatched By" := UserId;
                        Rec.Modify(true);
                        Message('Sample for request %1 dispatched to lab.', Rec."Request No.");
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

                trigger OnAction()
                var
                    LabTestRequest: Record "Lab Test Request";
                    Count: Integer;
                begin
                    CurrPage.SetSelectionFilter(LabTestRequest);
                    Count := LabTestRequest.Count;

                    if Count = 0 then
                        Error('Please select samples to dispatch.');

                    if Confirm('Dispatch %1 selected samples to lab?', true, Count) then begin
                        LabTestRequest.ModifyAll("Dispatch Status", LabTestRequest."Dispatch Status"::Dispatched);
                        LabTestRequest.ModifyAll("Dispatched Date", Today());
                        LabTestRequest.ModifyAll("Dispatched Time", Time());
                        LabTestRequest.ModifyAll("Dispatched By", UserId);
                        Message('%1 samples dispatched to lab.', Count);
                    end;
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
        }
    }

    trigger OnOpenPage()
    begin
        Rec.SetRange("Collection Status", Rec."Collection Status"::"Sample Collected");
        // Rec.SetRange("Dispatch Status", Rec."Dispatch Status"::" ");
        Rec.SetCurrentKey("Collection Date", "Collection Time");
        Rec.Ascending(false);
    end;

    trigger OnAfterGetRecord()
    begin
        SetStyleExpressions();
    end;

    local procedure SetStyleExpressions()
    begin
        if Rec."Sample Condition" in ['Hemolyzed', 'Clotted', 'Insufficient', 'Damaged'] then
            SampleConditionStyle := 'Unfavorable'
        else
            SampleConditionStyle := 'Standard';
    end;

    var
        SampleConditionStyle: Text;
}