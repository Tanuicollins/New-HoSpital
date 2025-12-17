page 50369 "ED Patient List"
{
    PageType = List;
    ApplicationArea = All;
    UsageCategory = Lists;
    SourceTable = Visit;
    Caption = 'ED Patients';
    CardPageId = "Visit Card";
    Editable = false;
    InsertAllowed = false;
    DeleteAllowed = false;

    layout
    {
        area(Content)
        {
            repeater(EDPatients)
            {
                field("Visit No."; Rec."Visit No.")
                {
                    ApplicationArea = All;
                    Caption = 'Visit No.';
                    ToolTip = 'Unique visit identifier';
                    Style = Strong;
                }
                field("Patient No."; Rec."Patient No.")
                {
                    ApplicationArea = All;
                    Caption = 'Patient No.';
                    ToolTip = 'Patient number';
                }
                field("Patient Name"; Rec."Patient Name")
                {
                    ApplicationArea = All;
                    Caption = 'Patient Name';
                    ToolTip = 'Patient name';
                }
                field("Patient Age"; Rec."Patient Age")
                {
                    ApplicationArea = All;
                    Caption = 'Age';
                    ToolTip = 'Patient age';
                }
                field("Chief Complaint"; Rec."Chief Complaint")
                {
                    ApplicationArea = All;
                    Caption = 'Chief Complaint';
                    ToolTip = 'Presenting problem';
                }
                field("Visit Date/Time"; Rec."Visit Date/Time")
                {
                    ApplicationArea = All;
                    Caption = 'Arrival Time';
                    ToolTip = 'When patient arrived at ED';
                }
                field("ED Arrival Time"; Rec."ED Arrival Time")
                {
                    ApplicationArea = All;
                    Caption = 'ED Arrival';
                    ToolTip = 'Time patient arrived in ED';
                }
                field("Triage Category"; Rec."Triage Category")
                {
                    ApplicationArea = All;
                    Caption = 'Triage Level';
                    ToolTip = 'ED triage category';
                    StyleExpr = TriageStyle;
                }
                field("ED Location"; Rec."ED Location")
                {
                    ApplicationArea = All;
                    Caption = 'ED Location';
                    ToolTip = 'Current location in ED';
                }
                field("ED Bed"; Rec."ED Bed")
                {
                    ApplicationArea = All;
                    Caption = 'ED Bed';
                    ToolTip = 'Assigned ED bed';
                }
                field("ED Physician"; Rec."ED Physician")
                {
                    ApplicationArea = All;
                    Caption = 'ED Physician';
                    ToolTip = 'Assigned ED physician';
                }
                field("ED Nurse"; Rec."ED Nurse")
                {
                    ApplicationArea = All;
                    Caption = 'ED Nurse';
                    ToolTip = 'Primary ED nurse';
                }
                field("ED Status"; Rec."ED Status")
                {
                    ApplicationArea = All;
                    Caption = 'ED Status';
                    ToolTip = 'Current ED status';
                    StyleExpr = StatusStyle;
                }
                field("ED LOS"; Rec."ED LOS")
                {
                    ApplicationArea = All;
                    Caption = 'ED LOS (min)';
                    ToolTip = 'Length of stay in ED (minutes)';
                    StyleExpr = LOSStyle;
                }
                field("Disposition"; Rec."Disposition")
                {
                    ApplicationArea = All;
                    Caption = 'Disposition';
                    ToolTip = 'Planned disposition';
                }
                field("Disposition Time"; Rec."Disposition Time")
                {
                    ApplicationArea = All;
                    Caption = 'Disposition Time';
                    ToolTip = 'When disposition was decided';
                }
            }
        }

        area(FactBoxes)
        {
            // part(EDStats; "ED Statistics FactBox")
            // {
            //     ApplicationArea = All;
            //     Caption = 'ED Statistics';
            // }
            // part(PatientInfo; "ED Patient Info FactBox")
            // {
            //     ApplicationArea = All;
            //     Caption = 'Patient Info';
            //     SubPageLink = "No." = field("Patient No.");
            // }
        }
    }

    actions
    {
        area(Processing)
        {
            action(RefreshList)
            {
                ApplicationArea = All;
                Caption = 'Refresh';
                Image = Refresh;
                Promoted = true;
                PromotedCategory = Process;
                PromotedIsBig = true;
                ToolTip = 'Refresh ED patient list';

                trigger OnAction()
                begin
                    CurrPage.Update();
                end;
            }

            group(FilterGroup)
            {
                Caption = 'Filters';
                action(FilterActiveED)
                {
                    ApplicationArea = All;
                    Caption = 'Active ED Patients';
                    Image = Filter;
                    Promoted = true;
                    PromotedCategory = Process;
                    ToolTip = 'Show active ED patients';

                    trigger OnAction()
                    begin
                        Rec.SetRange("Visit Type", Rec."Visit Type"::Emergency);
                        Rec.SetRange("ED Status", Rec."ED Status"::"In ED");
                        CurrPage.Update(false);
                        Message('Showing active ED patients.');
                    end;
                }

                action(FilterTriageLevel)
                {
                    ApplicationArea = All;
                    Caption = 'By Triage Level';
                    Image = Filter;
                    Promoted = true;
                    PromotedCategory = Process;
                    ToolTip = 'Filter by triage level';

                    // trigger OnAction()
                    // var
                    //     TriageLevel: Option;
                    // begin
                    //     if Dialog.StrMenu('Resuscitation,Emergency,Urgent,Semi-Urgent,Non-Urgent', 1, 'Select triage level') > 0 then begin
                    //         case Dialog.StrMenuChoice of
                    //             1:
                    //                 TriageLevel := Rec."Triage Category"::Resuscitation;
                    //             2:
                    //                 TriageLevel := Rec."Triage Category"::Emergency;
                    //             3:
                    //                 TriageLevel := Rec."Triage Category"::Urgent;
                    //             4:
                    //                 TriageLevel := Rec."Triage Category"::"Semi-Urgent";
                    //             5:
                    //                 TriageLevel := Rec."Triage Category"::"Non-Urgent";
                    //         end;
                    //         Rec.SetRange("Triage Category", TriageLevel);
                    //         CurrPage.Update(false);
                    //         Message('Filtered by triage level.');
                    //     end;
                    // end;
                }

                action(FilterLongLOS)
                {
                    ApplicationArea = All;
                    Caption = 'Long LOS (>4 hours)';
                    Image = Filter;
                    Promoted = true;
                    PromotedCategory = Process;
                    ToolTip = 'Show patients with long ED stay';

                    trigger OnAction()
                    begin
                        Rec.SetRange("Visit Type", Rec."Visit Type"::Emergency);
                        Rec.SetFilter("ED LOS", '>%1', 240); // More than 4 hours
                        CurrPage.Update(false);
                        Message('Showing patients with ED LOS > 4 hours.');
                    end;
                }

                action(FilterAwaitingDisposition)
                {
                    ApplicationArea = All;
                    Caption = 'Awaiting Disposition';
                    Image = Filter;
                    Promoted = true;
                    PromotedCategory = Process;
                    ToolTip = 'Show patients awaiting disposition';

                    trigger OnAction()
                    begin
                        Rec.SetRange("Visit Type", Rec."Visit Type"::Emergency);
                        Rec.SetRange("Disposition", Rec."Disposition"::" ");
                        CurrPage.Update(false);
                        Message('Showing patients awaiting disposition.');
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
                        Rec.SetRange("Visit Type", Rec."Visit Type"::Emergency);
                        CurrPage.Update(false);
                        Message('All filters cleared.');
                    end;
                }
            }

            group(EDActions)
            {
                Caption = 'ED Actions';
                action(AssignBed)
                {
                    ApplicationArea = All;
                    Caption = 'Assign ED Bed';
                    Image = Assign;
                    Promoted = true;
                    PromotedCategory = Process;
                    ToolTip = 'Assign ED bed to selected patients';

                    // trigger OnAction()
                    // var
                    //     BedNo: Code[20];
                    // begin
                    //     if InputBox('Assign ED Bed', 'Enter ED Bed Number:', BedNo) then begin
                    //         CurrPage.SetSelectionFilter(Rec);
                    //         if Rec.FindSet() then
                    //             repeat
                    //                 Rec."ED Bed" := BedNo;
                    //                 Rec.Modify();
                    //             until Rec.Next() = 0;
                    //         CurrPage.Update(false);
                    //         Message('%1 patient(s) assigned to bed %2.', Rec.Count, BedNo);
                    //     end;
                    // end;
                }

                action(UpdateDisposition)
                {
                    ApplicationArea = All;
                    Caption = 'Update Disposition';
                    Image = Change;
                    Promoted = true;
                    PromotedCategory = Process;
                    ToolTip = 'Update disposition for selected patients';

                    // trigger OnAction()
                    // var
                    //     NewDisposition: Option;
                    // begin
                    //     if Dialog.StrMenu('Admit,Discharge,Transfer,Observation,OR', 1, 'Select disposition') > 0 then begin
                    //         case Dialog.StrMenuChoice of
                    //             1:
                    //                 NewDisposition := Rec."Disposition"::Admit;
                    //             2:
                    //                 NewDisposition := Rec."Disposition"::Discharge;
                    //             3:
                    //                 NewDisposition := Rec."Disposition"::Transfer;
                    //             4:
                    //                 NewDisposition := Rec."Disposition"::Observation;
                    //             5:
                    //                 NewDisposition := Rec."Disposition"::OR;
                    //         end;

                    //         CurrPage.SetSelectionFilter(Rec);
                    //         if Rec.FindSet() then
                    //             repeat
                    //                 Rec."Disposition" := NewDisposition;
                    //                 Rec."Disposition Time" := CurrentDateTime;
                    //                 Rec.Modify();
                    //             until Rec.Next() = 0;
                    //         CurrPage.Update(false);
                    //         Message('Disposition updated for %1 patient(s).', Rec.Count);
                    //     end;
                    // end;
                }

                action(MarkAsDischarged)
                {
                    ApplicationArea = All;
                    Caption = 'Mark as Discharged';
                    Image = Complete;
                    Promoted = true;
                    PromotedCategory = Process;
                    ToolTip = 'Mark selected patients as discharged from ED';

                    trigger OnAction()
                    begin
                        CurrPage.SetSelectionFilter(Rec);
                        if Rec.FindSet() then
                            repeat
                                if Rec."ED Status" = Rec."ED Status"::"In ED" then begin
                                    Rec."ED Status" := Rec."ED Status"::Discharged;
                                    Rec."ED Discharge Time" := CurrentDateTime;
                                    Rec.Modify();
                                end;
                            until Rec.Next() = 0;
                        CurrPage.Update(false);
                        Message('%1 patient(s) marked as discharged.', Rec.Count);
                    end;
                }

                action(StartTriage)
                {
                    ApplicationArea = All;
                    Caption = 'Start Triage';
                    Image = Start;
                    Promoted = true;
                    PromotedCategory = Process;
                    ToolTip = 'Start triage assessment for selected patients';

                    trigger OnAction()
                    var
                        EDTriage: Record "ED Triage";
                    begin
                        CurrPage.SetSelectionFilter(Rec);
                        if Rec.FindSet() then
                            repeat
                                // Check if triage already exists
                                EDTriage.Reset();
                                EDTriage.SetRange("Visit No.", Rec."Visit No.");
                                EDTriage.SetRange(Status, EDTriage.Status::Active);
                                if not EDTriage.FindFirst() then begin
                                    EDTriage.Init();
                                    EDTriage."Visit No." := Rec."Visit No.";
                                    EDTriage."Patient No." := Rec."Patient No.";
                                    EDTriage."Patient Name" := Rec."Patient Name";
                                    EDTriage."Chief Complaint" := Rec."Chief Complaint";
                                    EDTriage.Insert(true);
                                end;
                            until Rec.Next() = 0;
                        CurrPage.Update(false);
                        Message('Triage initiated for %1 patient(s).', Rec.Count);
                    end;
                }
            }
        }

        area(Navigation)
        {
            action(OpenTriage)
            {
                ApplicationArea = All;
                Caption = 'Open Triage';
                Image = Checklist;
                Promoted = true;
                PromotedCategory = Process;
                ToolTip = 'Open triage assessment for this patient';
                RunObject = page "ED Triage List";
                RunPageLink = "Visit No." = field("Visit No.");
            }

            action(OpenVisitCard)
            {
                ApplicationArea = All;
                Caption = 'Open Visit Card';
                Image = Document;
                Promoted = true;
                PromotedCategory = Process;
                ToolTip = 'Open detailed visit card';
                RunObject = page "Visit Card";
                RunPageLink = "Visit No." = field("Visit No.");
            }

            action(OpenPatientCard)
            {
                ApplicationArea = All;
                Caption = 'Patient Details';
                Image = ContactPerson;
                Promoted = true;
                PromotedCategory = Process;
                ToolTip = 'Open patient medical record';
                RunObject = page "Patient Card";
                RunPageLink = "No." = field("Patient No.");
            }

            action(ViewEDBoard)
            {
                ApplicationArea = All;
                Caption = 'ED Status Board';
                Image = Dashboard;
                Promoted = true;
                PromotedCategory = Process;
                ToolTip = 'View ED status board';

                trigger OnAction()
                begin
                    // Page.Run(Page::"ED Status Board");
                    Message('ED Status Board would open.');
                end;
            }
        }

        area(Reporting)
        {
            action(PrintEDCensus)
            {
                ApplicationArea = All;
                Caption = 'Print ED Census';
                Image = PrintReport;
                Promoted = true;
                PromotedCategory = Report;
                ToolTip = 'Print current ED census report';

                trigger OnAction()
                begin
                    // Report.Run(Report::"ED Census Report", true, false, Rec);
                    Message('ED census report would be generated.');
                end;
            }

            action(EDDashboard)
            {
                ApplicationArea = All;
                Caption = 'ED Dashboard';
                Image = Dashboard;
                Promoted = true;
                PromotedCategory = Report;
                ToolTip = 'View ED performance dashboard';

                trigger OnAction()
                begin
                    // Page.Run(Page::"ED Dashboard");
                    Message('ED Dashboard would open.');
                end;
            }
        }
    }

    trigger OnOpenPage()
    begin
        // Filter for ED patients only
        Rec.SetRange("Visit Type", Rec."Visit Type"::Emergency);
        Rec.SetCurrentKey("ED Arrival Time");
        Rec.Ascending(true); // Oldest arrivals first
    end;

    trigger OnAfterGetRecord()
    begin
        CalculateEDLOS();
        SetStyle();
    end;

    trigger OnAfterGetCurrRecord()
    begin
        CalculateEDLOS();
        SetStyle();
    end;

    local procedure CalculateEDLOS()
    begin
        if Rec."ED Arrival Time" <> 0DT then
            Rec."ED LOS" := Round((CurrentDateTime - Rec."ED Arrival Time") / 60000, 1) // Minutes
        else if Rec."Visit Date/Time" <> 0DT then
            Rec."ED LOS" := Round((CurrentDateTime - Rec."Visit Date/Time") / 60000, 1)
        else
            Rec."ED LOS" := 0;
    end;

    local procedure SetStyle()
    begin
        // Set triage category style
        case Rec."Triage Category" of
            Rec."Triage Category"::Resuscitation:
                TriageStyle := 'StrongAccent';
            Rec."Triage Category"::Emergency:
                TriageStyle := 'Unfavorable';
            Rec."Triage Category"::Urgent:
                TriageStyle := 'Attention';
            Rec."Triage Category"::"Semi-Urgent":
                TriageStyle := 'Ambiguous';
            else
                TriageStyle := 'Favorable';
        end;

        // Set status style
        case Rec."ED Status" of
            Rec."ED Status"::"In ED":
                StatusStyle := 'AttentionAccent';
            Rec."ED Status"::Discharged:
                StatusStyle := 'Favorable';
            Rec."ED Status"::Admitted:
                StatusStyle := 'Standard';
            Rec."ED Status"::Transferred:
                StatusStyle := 'Subordinate';
            else
                StatusStyle := 'Standard';
        end;

        // Set LOS style
        if Rec."ED LOS" > 240 then // More than 4 hours
            LOSStyle := 'Unfavorable'
        else if Rec."ED LOS" > 120 then // More than 2 hours
            LOSStyle := 'Attention'
        else
            LOSStyle := 'Favorable';
    end;

    var
        TriageStyle: Text;
        StatusStyle: Text;
        LOSStyle: Text;
}