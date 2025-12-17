page 50363 "Surgery Request List"
{
    PageType = List;
    ApplicationArea = All;
    UsageCategory = Lists;
    SourceTable = "Surgery Request";
    CardPageId = "Surgery Request Card";
    Caption = 'Surgery Requests';
    Editable = false;

    layout
    {
        area(Content)
        {
            repeater(Requests)
            {
                field("Surgery Request No."; Rec."Surgery Request No.")
                {
                    ApplicationArea = All;
                    ToolTip = 'Surgery request number';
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
                field("Procedure Description"; Rec."Procedure Description")
                {
                    ApplicationArea = All;
                    ToolTip = 'Surgical procedure';
                }
                field("Surgery Type"; Rec."Surgery Type")
                {
                    ApplicationArea = All;
                    ToolTip = 'Type of surgery';
                }
                field("Surgery Priority"; Rec."Surgery Priority")
                {
                    ApplicationArea = All;
                    ToolTip = 'Surgery priority';
                }
                field("Requested Date"; Rec."Requested Date")
                {
                    ApplicationArea = All;
                    ToolTip = 'Requested date';
                }
                field("Scheduled Date"; Rec."Scheduled Date")
                {
                    ApplicationArea = All;
                    ToolTip = 'Scheduled date';
                }
                field(Status; Rec.Status)
                {
                    ApplicationArea = All;
                    ToolTip = 'Request status';
                }
                field("Assigned Surgeon Name"; Rec."Assigned Surgeon Name")
                {
                    ApplicationArea = All;
                    ToolTip = 'Assigned surgeon';
                }
            }
        }
    }

    actions
    {
        area(Processing)
        {
            action(CreateNewSurgeryRequest)
            {
                ApplicationArea = All;
                Caption = 'New Surgery Request';
                Image = NewDocument;
                Promoted = true;
                PromotedCategory = New;
                PromotedIsBig = true;
                ToolTip = 'Create a new surgery request';

                trigger OnAction()
                var
                    SurgeryRequest: Record "Surgery Request";
                begin
                    SurgeryRequest.Init();
                    SurgeryRequest.Insert(true);
                    Page.Run(Page::"Surgery Request Card", SurgeryRequest);
                end;
            }

            action(FilterMyRequests)
            {
                ApplicationArea = All;
                Caption = 'My Requests';
                Image = Filter;
                Promoted = true;
                PromotedCategory = Process;
                ToolTip = 'Show surgery requests I created';

                trigger OnAction()
                var
                    UserSetup: Record "User Setup";
                    DoctorID: Code[20];
                begin
                    if UserSetup.Get(UserId) then
                        // DoctorID := UserSetup."Doctor ID";

                        if DoctorID <> '' then
                            Rec.SetRange("Requesting Doctor ID", DoctorID)
                        else
                            Rec.SetRange("Created By", UserId);

                    CurrPage.Update(false);
                end;
            }

            action(FilterPending)
            {
                ApplicationArea = All;
                Caption = 'Pending Requests';
                Image = Filter;
                Promoted = true;
                PromotedCategory = Process;
                ToolTip = 'Show pending surgery requests';

                trigger OnAction()
                begin
                    Rec.SetRange(Status, Rec.Status::Pending);
                    CurrPage.Update(false);
                end;
            }

            action(FilterScheduled)
            {
                ApplicationArea = All;
                Caption = 'Scheduled Surgeries';
                Image = Filter;
                Promoted = true;
                PromotedCategory = Process;
                ToolTip = 'Show scheduled surgeries';

                trigger OnAction()
                begin
                    Rec.SetRange(Status, Rec.Status::Scheduled);
                    CurrPage.Update(false);
                end;
            }

            action(FilterToday)
            {
                ApplicationArea = All;
                Caption = 'Today''s Surgeries';
                Image = Filter;
                Promoted = true;
                PromotedCategory = Process;
                ToolTip = 'Show today''s surgeries';

                trigger OnAction()
                begin
                    Rec.SetRange("Scheduled Date", Today);
                    Rec.SetRange(Status, Rec.Status::Scheduled);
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
        }

        area(Reporting)
        {
            action(PrintSurgeryRequest)
            {
                ApplicationArea = All;
                Caption = 'Print Surgery Request';
                Image = Print;
                Promoted = true;
                PromotedCategory = Report;
                ToolTip = 'Print surgery request form';

                trigger OnAction()
                begin
                    // Report.Run(Report::"Surgery Request Form", true, false, Rec);
                    Message('Surgery request form would be printed for %1.', Rec."Surgery Request No.");
                end;
            }

            action(PrintSurgerySchedule)
            {
                ApplicationArea = All;
                Caption = 'Print Surgery Schedule';
                Image = PrintReport;
                Promoted = true;
                PromotedCategory = Report;
                ToolTip = 'Print surgery schedule';

                trigger OnAction()
                begin
                    // Report.Run(Report::"Surgery Schedule", true, false);
                    Message('Surgery schedule would be printed.');
                end;
            }
        }
    }

    views
    {
        view(AllRequests)
        {
            Caption = 'All Requests';
        }
        view(PendingRequests)
        {
            Caption = 'Pending';
            Filters = where(Status = const(Pending));
        }
        view(ScheduledSurgeries)
        {
            Caption = 'Scheduled';
            Filters = where(Status = const(Scheduled));
        }
        view(TodaySurgeries)
        {
            Caption = 'Today''s Surgeries';
            // Filters = where("Scheduled Date" = const(Today), Status = const(Scheduled));
        }
        view(EmergencySurgeries)
        {
            Caption = 'Emergency Surgeries';
            Filters = where("Surgery Type" = const(Emergency));
        }
    }
}