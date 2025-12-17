page 50366 "ED Triage List"
{
    PageType = List;
    ApplicationArea = All;
    UsageCategory = Lists;
    SourceTable = "ED Triage";
    CardPageId = "ED Triage Card";
    Caption = 'ED Triage List';
    Editable = false;

    layout
    {
        area(Content)
        {
            repeater(TriageList)
            {
                field("Triage No."; Rec."Triage No.")
                {
                    ApplicationArea = All;
                    ToolTip = 'Triage number';
                    Style = Strong;
                }
                field("Patient No."; Rec."Patient No.")
                {
                    ApplicationArea = All;
                    ToolTip = 'Patient number';
                }
                field("Patient Name"; Rec."Patient Name")
                {
                    ApplicationArea = All;
                    ToolTip = 'Patient name';
                }
                field("Chief Complaint"; Rec."Chief Complaint")
                {
                    ApplicationArea = All;
                    ToolTip = 'Chief complaint';
                }
                field("Triage Category"; Rec."Triage Category")
                {
                    ApplicationArea = All;
                    ToolTip = 'Triage category';
                    StyleExpr = TriageCategoryStyle;
                }
                field("Triage Score"; Rec."Triage Score")
                {
                    ApplicationArea = All;
                    ToolTip = 'Triage score (1-5)';
                }
                field("GCS Score"; Rec."GCS Score")
                {
                    ApplicationArea = All;
                    ToolTip = 'Glasgow Coma Scale';
                }
                field("Pain Score"; Rec."Pain Score")
                {
                    ApplicationArea = All;
                    ToolTip = 'Pain score (0-10)';
                }
                field("Wait Time"; Rec."Wait Time")
                {
                    ApplicationArea = All;
                    ToolTip = 'Wait time in minutes';
                    StyleExpr = WaitTimeStyle;
                }
                field("Assigned Area"; Rec."Assigned Area")
                {
                    ApplicationArea = All;
                    ToolTip = 'Assigned ED area';
                }
                field(Status; Rec.Status)
                {
                    ApplicationArea = All;
                    ToolTip = 'Triage status';
                }
            }
        }
    }

    actions
    {
        area(Processing)
        {
            action(NewTriage)
            {
                ApplicationArea = All;
                Caption = 'New Triage';
                Image = NewDocument;
                Promoted = true;
                PromotedCategory = New;
                PromotedIsBig = true;
                ToolTip = 'Create new ED triage assessment';

                trigger OnAction()
                var
                    EDTriage: Record "ED Triage";
                begin
                    EDTriage.Init();
                    EDTriage.Insert(true);
                    Page.Run(Page::"ED Triage Card", EDTriage);
                end;
            }

            action(FilterActive)
            {
                ApplicationArea = All;
                Caption = 'Active Triage';
                Image = Filter;
                Promoted = true;
                PromotedCategory = Process;
                ToolTip = 'Show active triage cases';

                trigger OnAction()
                begin
                    Rec.SetRange(Status, Rec.Status::Active);
                    CurrPage.Update(false);
                end;
            }

            action(FilterResuscitation)
            {
                ApplicationArea = All;
                Caption = 'Resuscitation Cases';
                Image = Filter;
                Promoted = true;
                PromotedCategory = Process;
                ToolTip = 'Show resuscitation level cases';

                trigger OnAction()
                begin
                    Rec.SetRange("Triage Category", Rec."Triage Category"::Resuscitation);
                    Rec.SetRange(Status, Rec.Status::Active);
                    CurrPage.Update(false);
                end;
            }

            action(FilterLongWait)
            {
                ApplicationArea = All;
                Caption = 'Long Wait Times';
                Image = Filter;
                Promoted = true;
                PromotedCategory = Process;
                ToolTip = 'Show cases with long wait times';

                trigger OnAction()
                begin
                    Rec.SetRange(Status, Rec.Status::Active);
                    Rec.SetFilter("Wait Time", '>%1', 120); // More than 2 hours
                    CurrPage.Update(false);
                end;
            }

            action(ClearFilters)
            {
                ApplicationArea = All;
                Caption = 'Clear Filters';
                Image = ClearFilter;
                Promoted = true;
                PromotedCategory = Process;
                ToolTip = 'Clear all filters';

                trigger OnAction()
                begin
                    Rec.Reset();
                    CurrPage.Update(false);
                end;
            }

            action(AssignArea)
            {
                ApplicationArea = All;
                Caption = 'Assign to Area';
                Image = Assign;
                Promoted = true;
                PromotedCategory = Process;
                ToolTip = 'Assign patient to ED area';

                trigger OnAction()
                var
                    AreaCode: Code[20];
                begin
                    // if InputBox('Assign to Area', 'Enter ED Area Code:', AreaCode) then begin
                    //     CurrPage.SetSelectionFilter(Rec);
                    //     if Rec.FindSet() then
                    //         repeat
                    //             Rec."Assigned Area" := AreaCode;
                    //             Rec.Modify();
                    //         until Rec.Next() = 0;
                    //     CurrPage.Update(false);
                    //     Message('%1 patient(s) assigned to area %2.', Rec.Count, AreaCode);
                    // end;
                end;
            }

            action(CompleteTriage)
            {
                ApplicationArea = All;
                Caption = 'Complete Triage';
                Image = Complete;
                Promoted = true;
                PromotedCategory = Process;
                ToolTip = 'Mark selected triage as completed';

                trigger OnAction()
                begin
                    CurrPage.SetSelectionFilter(Rec);
                    if Rec.FindSet() then
                        repeat
                            if Rec.Status = Rec.Status::Active then begin
                                Rec.Status := Rec.Status::Completed;
                                Rec.Modify();
                            end;
                        until Rec.Next() = 0;
                    CurrPage.Update(false);
                    Message('%1 triage case(s) completed.', Rec.Count);
                end;
            }
        }

        area(Reporting)
        {
            action(PrintTriageForm)
            {
                ApplicationArea = All;
                Caption = 'Print Triage Form';
                Image = Print;
                Promoted = true;
                PromotedCategory = Report;
                ToolTip = 'Print triage assessment form';

                trigger OnAction()
                begin
                    // Report.Run(Report::"ED Triage Form", true, false, Rec);
                    Message('Triage form would be printed for selected cases.');
                end;
            }

            action(EDDashboard)
            {
                ApplicationArea = All;
                Caption = 'ED Dashboard';
                Image = Dashboard;
                Promoted = true;
                PromotedCategory = Report;
                ToolTip = 'View ED dashboard with real-time statistics';

                trigger OnAction()
                begin
                    // Page.Run(Page::"ED Dashboard");
                    Message('ED Dashboard would open.');
                end;
            }
        }
    }

    trigger OnAfterGetRecord()
    begin
        SetStyle();
    end;

    local procedure SetStyle()
    begin
        // Set styles based on triage category and wait time
        case Rec."Triage Category" of
            Rec."Triage Category"::Resuscitation:
                TriageCategoryStyle := 'StrongAccent';
            Rec."Triage Category"::Emergency:
                TriageCategoryStyle := 'Unfavorable';
            Rec."Triage Category"::Urgent:
                TriageCategoryStyle := 'Attention';
            Rec."Triage Category"::"Semi-Urgent":
                TriageCategoryStyle := 'Ambiguous';
            else
                TriageCategoryStyle := 'Favorable';
        end;

        // Set wait time style
        if Rec."Wait Time" > 120 then // More than 2 hours
            WaitTimeStyle := 'Unfavorable'
        else if Rec."Wait Time" > 60 then // More than 1 hour
            WaitTimeStyle := 'Attention'
        else
            WaitTimeStyle := 'Favorable';
    end;

    var
        TriageCategoryStyle: Text;
        WaitTimeStyle: Text;
}