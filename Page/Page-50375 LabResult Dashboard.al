page 50375 "Lab Results Dashboard"
{
    PageType = List;
    ApplicationArea = All;
    UsageCategory = Lists;
    Caption = 'Lab Results Dashboard';
    SourceTable = "Lab Result";
    CardPageId = "Lab Result Card";
    Editable = false;

    layout
    {
        area(Content)
        {
            repeater(Group)
            {
                field("Test No."; Rec."Test No.")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the unique identifier for the lab test.';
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
                field("Visit Date"; Rec."Visit Date")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the date of the patient visit.';
                }
                field("Test Date"; Rec."Test Date")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the date when the test was performed.';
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
                field("Result Status"; Rec."Result Status")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the status of the test result.';
                    Style = Strong;
                    StyleExpr = ResultStatusStyle;
                }
                field("Result Value"; Rec."Result Value")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the numerical result value.';
                }
                field("Result Text"; Rec."Result Text")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the textual result description.';
                }

                field("Normal Range"; Rec."Normal Range")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the normal reference range for this test.';
                }
                field("Abnormal Flag"; Rec."Abnormal Flag")
                {
                    ApplicationArea = All;
                    ToolTip = 'Indicates if the result is outside normal range.';
                    Style = Attention;

                }
                field("Approved By"; Rec."Approved By")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies who approved the test result.';
                }
                field("Approved Date"; Rec."Approved Date")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies when the test result was approved.';
                }

            }
        }
    }

    actions
    {
        area(Processing)
        {
            action(Refresh)
            {
                ApplicationArea = All;
                Caption = 'Refresh';
                Image = Refresh;
                Promoted = true;
                PromotedCategory = Process;
                ToolTip = 'Refresh the dashboard data.';

                trigger OnAction()
                begin
                    CurrPage.Update();
                end;
            }

            action(FilterPending)
            {
                ApplicationArea = All;
                Caption = 'Show Pending Results';
                Image = Filter;
                Promoted = true;
                PromotedCategory = Process;
                ToolTip = 'Show only pending test results.';

                trigger OnAction()
                begin
                    Rec.SetRange("Result Status", Rec."Result Status"::Pending);
                    CurrPage.Update();
                end;
            }

            action(FilterCompleted)
            {
                ApplicationArea = All;
                Caption = 'Show Completed Results';
                Image = Completed;
                Promoted = true;
                PromotedCategory = Process;
                ToolTip = 'Show only completed test results.';

                trigger OnAction()
                begin
                    Rec.SetRange("Result Status", Rec."Result Status"::Completed);
                    CurrPage.Update();
                end;
            }

            action(FilterAbnormal)
            {
                ApplicationArea = All;
                Caption = 'Show Abnormal Results';
                Image = Warning;
                Promoted = true;
                PromotedCategory = Process;
                ToolTip = 'Show only abnormal test results.';

                trigger OnAction()
                begin
                    Rec.SetRange("Abnormal Flag", Rec."Abnormal Flag"::Abnormal);
                    CurrPage.Update();
                end;
            }

            action(ClearFilters)
            {
                ApplicationArea = All;
                Caption = 'Clear Filters';
                Image = ClearFilter;
                Promoted = true;
                PromotedCategory = Process;
                ToolTip = 'Clear all filters and show all results.';

                trigger OnAction()
                begin
                    Rec.Reset();
                    CurrPage.Update();
                end;
            }
        }

        area(Reporting)
        {
            action(PrintResults)
            {
                ApplicationArea = All;
                Caption = 'Print Results';
                Image = Print;
                Promoted = true;
                PromotedCategory = Report;
                ToolTip = 'Print laboratory test results.';

                // trigger OnAction()
                // var
                //     LabReport: Report "Lab Test Results Report";
                // begin
                //     // LabReport.SetTableView(Rec);
                //     // LabReport.Run();
                //     Message('Lab Results Report would be printed here.');
                // end;
            }
        }

        area(Navigation)
        {
            action(OpenCard)
            {
                ApplicationArea = All;
                Caption = 'View Details';
                Image = ViewDetails;
                Promoted = true;
                PromotedCategory = Process;
                ToolTip = 'Open the detailed view of the selected lab result.';
                RunObject = Page "Lab Result Card";
                RunPageLink = "Test No." = field("Test No.");
            }
        }
    }

    views
    {
        view(AllResults)
        {
            Caption = 'All Results';
        }
        view(PendingResults)
        {
            Caption = 'Pending Results';
            Filters = where("Result Status" = const(Pending));
        }
        // view(CompletedToday)
        // {
        //     Caption = 'Completed Today';
        //     Filters = where("Result Status" = const(Completed), "Test Date" = const(Today));
        // }
        view(AbnormalResults)
        {
            Caption = 'Abnormal Results';
            Filters = where("Abnormal Flag" = const(Abnormal));
        }
        view(RecentResults)
        {
            Caption = 'Recent Results (Last 7 Days)';
            // Filters = where("Test Date" = filter(>= (Today - 7)));
        }
    }

    trigger OnOpenPage()
    begin
        // Show recent results by default (last 30 days)
        // Rec.SetRange("Test Date", Today - 30, Today);
        // Rec.SetRange("Result Status", Rec."Result Status"::);
    end;

    var
        ResultStatusStyle: Boolean;

    // trigger OnAfterGetRecord()
    // begin
    //     // Set style for result status
    //     ResultStatusStyle := "Result Status" = "Result Status"::Abnormal;
    // end;
}