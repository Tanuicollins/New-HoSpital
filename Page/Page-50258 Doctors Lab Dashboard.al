page 50258 "Doctors Lab Dashboard"
{
    PageType = Card;
    ApplicationArea = All;
    Caption = 'Lab Results Dashboard';
    UsageCategory = Lists;

    layout
    {
        area(Content)
        {
            group(Overview)
            {
                Caption = 'Overview';

                field(PendingResults; PendingResultsCount)
                {
                    ApplicationArea = All;
                    Caption = 'Pending Results';
                    ToolTip = 'Number of tests awaiting results';
                    Editable = false;
                    Style = Unfavorable;
                }
                field(NewResults; NewResultsCount)
                {
                    ApplicationArea = All;
                    Caption = 'New Results Available';
                    ToolTip = 'Number of new results received';
                    Editable = false;
                    Style = Favorable;
                }
                field(CompletedToday; CompletedTodayCount)
                {
                    ApplicationArea = All;
                    Caption = 'Completed Today';
                    ToolTip = 'Tests completed today';
                    Editable = false;
                    Style = Standard;
                }
                field(CriticalResults; CriticalResultsCount)
                {
                    ApplicationArea = All;
                    Caption = 'Critical Results';
                    ToolTip = 'Tests with critical values';
                    Editable = false;
                    Style = Strong;
                }
            }

            group(QuickActions)
            {
                Caption = 'Quick Actions';

                group(ResultsManagement)
                {
                    Caption = 'Results Management';
                    field(ViewNewResults; 'View New Results')
                    {
                        ApplicationArea = All;
                        Caption = 'View New Results';
                        ToolTip = 'Open list of new lab results';
                        Editable = false;

                        trigger OnDrillDown()
                        begin
                            Page.Run(Page::"New Lab Results List");
                        end;
                    }
                    field(ViewCritical; 'View Critical Results')
                    {
                        ApplicationArea = All;
                        Caption = 'View Critical Results';
                        ToolTip = 'Open critical results list';
                        Editable = false;

                        trigger OnDrillDown()
                        begin
                            Page.Run(Page::"Critical Lab Results List");
                        end;
                    }
                    field(ViewAllResults; 'View All Results')
                    {
                        ApplicationArea = All;
                        Caption = 'View All Results';
                        ToolTip = 'Open all lab results';
                        Editable = false;

                        trigger OnDrillDown()
                        begin
                            // Page.Run(Page::"Lab Results List");
                        end;
                    }
                }
            }

            part(RecentResults; "Recent Lab Results Part")
            {
                ApplicationArea = All;
                Caption = 'Recent Lab Results';
            }

            part(PendingTests; "Pending Lab Tests Part")
            {
                ApplicationArea = All;
                Caption = 'Pending Tests';
            }

            group(Statistics)
            {
                Caption = 'Statistics';
                Visible = false;

                field(AvgTurnaround; AvgTurnaroundTime)
                {
                    ApplicationArea = All;
                    Caption = 'Average Turnaround Time (Hours)';
                    ToolTip = 'Average time from request to result';
                    DecimalPlaces = 1 : 1;
                    Editable = false;
                }
                field(TotalTestsMonth; TotalTestsThisMonth)
                {
                    ApplicationArea = All;
                    Caption = 'Tests This Month';
                    ToolTip = 'Total tests requested this month';
                    Editable = false;
                }
            }
        }
    }

    actions
    {
        area(Processing)
        {
            action(RefreshDashboard)
            {
                ApplicationArea = All;
                Caption = 'Refresh';
                Image = Refresh;
                Promoted = true;
                PromotedCategory = Process;
                ToolTip = 'Refresh dashboard data';

                trigger OnAction()
                begin
                    CalculateStatistics();
                    CurrPage.Update(false);
                end;
            }

            action(RequestNewTest)
            {
                ApplicationArea = All;
                Caption = 'Request New Test';
                Image = NewDocument;
                Promoted = true;
                PromotedCategory = New;
                ToolTip = 'Create a new lab test request';

                trigger OnAction()
                var
                    LabTestRequest: Record "Lab Test Request";
                begin
                    LabTestRequest.Init();
                    LabTestRequest.Insert(true);
                    Page.Run(Page::"Lab Test Request Card", LabTestRequest);
                end;
            }
        }

        area(Navigation)
        {
            action(OpenResultsList)
            {
                ApplicationArea = All;
                Caption = 'Lab Results List';
                Image = List;
                Promoted = true;
                PromotedCategory = Process;
                // RunObject = page "Lab Results List";
                ToolTip = 'Open complete lab results list';
            }

            action(OpenTestRequests)
            {
                ApplicationArea = All;
                Caption = 'Test Requests';
                Image = CheckList;
                Promoted = true;
                PromotedCategory = Process;
                RunObject = page "Lab Test Request List";
                ToolTip = 'View all lab test requests';
            }
        }

        area(Reporting)
        {
            action(PrintResultsSummary)
            {
                ApplicationArea = All;
                Caption = 'Print Results Summary';
                Image = PrintReport;
                Promoted = true;
                PromotedCategory = Report;
                ToolTip = 'Print summary of recent lab results';

                trigger OnAction()
                begin
                    // Report.Run(Report::"Lab Results Summary", true, false);
                    Message('Lab results summary report would be generated.');
                end;
            }

            action(ExportToExcel)
            {
                ApplicationArea = All;
                Caption = 'Export to Excel';
                Image = Excel;
                Promoted = true;
                PromotedCategory = Report;
                ToolTip = 'Export lab results to Excel';

                trigger OnAction()
                begin
                    ExportResultsToExcel();
                end;
            }
        }
    }

    trigger OnOpenPage()
    begin
        CalculateStatistics();
    end;

    local procedure CalculateStatistics()
    var
        LabTestRequest: Record "Lab Test Request";
    begin
        // Calculate pending results
        LabTestRequest.Reset();
        // LabTestRequest.SetRange(Status, LabTestRequest.Status::"In Progress");
        PendingResultsCount := LabTestRequest.Count;

        // Calculate new results (completed but not viewed)
        LabTestRequest.Reset();
        // LabTestRequest.SetRange(Status, LabTestRequest.Status::Completed);
        // LabTestRequest.SetRange("Results Viewed", false);
        NewResultsCount := LabTestRequest.Count;

        // Calculate completed today
        LabTestRequest.Reset();
        // LabTestRequest.SetRange(Status, LabTestRequest.Status::Completed);
        // LabTestRequest.SetRange("Completed Date", Today);
        CompletedTodayCount := LabTestRequest.Count;

        // Calculate critical results
        LabTestRequest.Reset();
        // LabTestRequest.SetRange("Is Critical", true);
        CriticalResultsCount := LabTestRequest.Count;

        // Calculate average turnaround time
        CalculateAverageTurnaround();

        // Calculate monthly total
        CalculateMonthlyTotal();
    end;

    local procedure CalculateAverageTurnaround()
    var
        LabTestRequest: Record "Lab Test Request";
        TotalHours: Decimal;
        Count: Integer;
    begin
        LabTestRequest.Reset();
        // LabTestRequest.SetRange(Status, LabTestRequest.Status::Completed);
        // LabTestRequest.SetFilter("Completed Date", '>=%1', CalcDate('<-30D>', Today));

        if LabTestRequest.FindSet() then
            repeat
                // TotalHours += LabTestRequest.CalculateTurnaroundHours();
                Count += 1;
            until LabTestRequest.Next() = 0;

        if Count > 0 then
            AvgTurnaroundTime := TotalHours / Count
        else
            AvgTurnaroundTime := 0;
    end;

    local procedure CalculateMonthlyTotal()
    var
        LabTestRequest: Record "Lab Test Request";
    begin
        LabTestRequest.Reset();
        // LabTestRequest.SetRange("Request Date", CalcDate('<-CM>', Today), Today);
        TotalTestsThisMonth := LabTestRequest.Count;
    end;

    local procedure ExportResultsToExcel()
    var
        LabTestRequest: Record "Lab Test Request";
    begin
        LabTestRequest.Reset();
        // LabTestRequest.SetRange(Status, LabTestRequest.Status::Completed);
        // LabTestRequest.SetFilter("Completed Date", '>=%1', CalcDate('<-7D>', Today));

        // Code to export to Excel would go here
        Message('Lab results from the last 7 days would be exported to Excel.');
    end;

    var
        PendingResultsCount: Integer;
        NewResultsCount: Integer;
        CompletedTodayCount: Integer;
        CriticalResultsCount: Integer;
        AvgTurnaroundTime: Decimal;
        TotalTestsThisMonth: Integer;
}