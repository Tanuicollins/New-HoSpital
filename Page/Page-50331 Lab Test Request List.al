page 50331 "Lab Test Request List"
{
    PageType = List;
    ApplicationArea = All;
    UsageCategory = Lists;
    SourceTable = "Lab Test Request";
    Caption = 'Lab Test Requests';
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
                field("Visit No."; Rec."Visit No.")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the visit number associated with this request.';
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
                field("Request Date"; Rec."Request Date")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the date when the test was requested.';
                }
                field("Request Time"; Rec."Request Time")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the time when the test was requested.';
                }
                field("Requested By"; Rec."Requested By")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the healthcare professional who requested the test.';
                }
                field("Collection Date"; Rec."Collection Date")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the date when the specimen was collected.';
                }
                field("Collection Time"; Rec."Collection Time")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the time when the specimen was collected.';
                }
                field("Received Date"; Rec."Received Date")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the date when the specimen was received in the lab.';
                }
                field("Received Time"; Rec."Received Time")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the time when the specimen was received in the lab.';
                }
                field("Completed Date"; Rec."Completed Date")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the date when the test was completed.';
                }
                field("Completed Time"; Rec."Completed Time")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the time when the test was completed.';
                }
            }
        }
        area(FactBoxes)
        {

        }
    }

    actions
    {
        area(Processing)
        {
            action("New Lab Request")
            {
                ApplicationArea = All;
                Caption = 'New Lab Request';
                Image = New;
                Promoted = true;
                PromotedCategory = New;
                PromotedIsBig = true;
                ToolTip = 'Create a new laboratory test request.';


            }

            action("Receive Specimen")
            {
                ApplicationArea = All;
                Caption = 'Receive Specimen';
                Image = Receive;
                Promoted = true;
                PromotedCategory = Process;
                ToolTip = 'Mark the specimen as received in the laboratory.';

            }

            action("Start Test")
            {
                ApplicationArea = All;
                Caption = 'Start Test';
                Image = Start;
                Promoted = true;
                PromotedCategory = Process;
                ToolTip = 'Mark the test as in progress.';

            }

            action("Enter Results")
            {
                ApplicationArea = All;
                Caption = 'Enter Results';
                Image = Check;
                Promoted = true;
                PromotedCategory = Process;
                ToolTip = 'Enter test results for the laboratory test.';

            }

            action("Complete Test")
            {
                ApplicationArea = All;
                Caption = 'Complete Test';
                Image = Complete;
                Promoted = true;
                PromotedCategory = Process;
                ToolTip = 'Mark the test as completed.';

            }

            action("Print Requisition")
            {
                ApplicationArea = All;
                Caption = 'Print Requisition';
                Image = Print;
                Promoted = true;
                PromotedCategory = Report;
                ToolTip = 'Print the laboratory test requisition form.';


            }

            action("View Results")
            {
                ApplicationArea = All;
                Caption = 'View Results';
                Image = View;
                Promoted = true;
                PromotedCategory = Process;
                ToolTip = 'View detailed test results.';

            }
        }

        area(Navigation)
        {
            action("Patient Card")
            {
                ApplicationArea = All;
                Caption = 'Patient Card';
                Image = Customer;
                Promoted = true;
                PromotedCategory = Process;
                ToolTip = 'Open the patient medical record.';

                trigger OnAction()
                var
                    Patient: Record Patient;
                begin
                    if Patient.Get(Rec."Patient No.") then
                        Page.Run(Page::"Patient Card", Patient)
                    else
                        Error('Patient record not found.');
                end;
            }

            action("Test Catalog")
            {
                ApplicationArea = All;
                Caption = 'Test Catalog';
                Image = Item;
                Promoted = true;
                PromotedCategory = Process;
                ToolTip = 'View laboratory test catalog.';
                // RunObject = page "Lab Test Catalog";
            }

            action("Pending Requests")
            {
                ApplicationArea = All;
                Caption = 'Pending Requests';
                Image = Filter;
                Promoted = true;
                PromotedCategory = Process;
                ToolTip = 'Show only pending lab test requests.';


            }

            action("Show All")
            {
                ApplicationArea = All;
                Caption = 'Show All';
                Image = ClearFilter;
                Promoted = true;
                PromotedCategory = Process;
                ToolTip = 'Show all lab test requests.';

                trigger OnAction()
                begin
                    Rec.Reset();
                    CurrPage.Update(false);
                end;
            }
        }
    }

    trigger OnOpenPage()
    begin
        // Set default sorting - newest requests first
        // Rec.SetCurrentKey("Request Date", "Request Time");
        // Rec.Ascending(false);
    end;

    trigger OnAfterGetRecord()
    begin
        // SetStyleExpressions();
    end;

    trigger OnAfterGetCurrRecord()
    begin
        // SetStyleExpressions();
    end;


    var
        PriorityStyle: Text;
        StatusStyle: Text;
}