page 50362 "External Referral List"
{
    PageType = List;
    ApplicationArea = All;
    UsageCategory = Lists;
    SourceTable = "External Referral";
    CardPageId = "External Referral Card";
    Caption = 'External Referrals';
    Editable = false;

    layout
    {
        area(Content)
        {
            repeater(Referrals)
            {
                field("External Referral No."; Rec."External Referral No.")
                {
                    ApplicationArea = All;
                    ToolTip = 'External referral number';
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
                field("External Facility Name"; Rec."External Facility Name")
                {
                    ApplicationArea = All;
                    ToolTip = 'External facility';
                }
                field("Referral Specialty Description"; Rec."Referral Specialty Description")
                {
                    ApplicationArea = All;
                    ToolTip = 'Referral specialty';
                }
                field("Referral Reason"; Rec."Referral Reason")
                {
                    ApplicationArea = All;
                    ToolTip = 'Reason for referral';
                }
                field("Referral Date"; Rec."Referral Date")
                {
                    ApplicationArea = All;
                    ToolTip = 'Referral date';
                }
                field(Urgency; Rec.Urgency)
                {
                    ApplicationArea = All;
                    ToolTip = 'Urgency level';
                }
                field(Status; Rec.Status)
                {
                    ApplicationArea = All;
                    ToolTip = 'Referral status';
                }
                field("Appointment Date"; Rec."Appointment Date")
                {
                    ApplicationArea = All;
                    ToolTip = 'Appointment date';
                }
            }
        }
    }

    actions
    {
        area(Processing)
        {
            action(CreateNewExternalReferral)
            {
                ApplicationArea = All;
                Caption = 'New External Referral';
                Image = NewDocument;
                Promoted = true;
                PromotedCategory = New;
                PromotedIsBig = true;
                ToolTip = 'Create a new external referral';

                trigger OnAction()
                var
                    ExternalReferral: Record "External Referral";
                begin
                    ExternalReferral.Init();
                    ExternalReferral.Insert(true);
                    Page.Run(Page::"External Referral Card", ExternalReferral);
                end;
            }

            action(FilterMyReferrals)
            {
                ApplicationArea = All;
                Caption = 'My Referrals';
                Image = Filter;
                Promoted = true;
                PromotedCategory = Process;
                ToolTip = 'Show external referrals I created';

                trigger OnAction()
                var
                    UserSetup: Record "User Setup";
                    DoctorID: Code[20];
                begin
                    if UserSetup.Get(UserId) then
                        // DoctorID := UserSetup."Doctor ID";

                        if DoctorID <> '' then
                            Rec.SetRange("Referring Doctor ID", DoctorID)
                        else
                            Rec.SetRange("Created By", UserId);

                    CurrPage.Update(false);
                end;
            }

            action(FilterPending)
            {
                ApplicationArea = All;
                Caption = 'Pending Referrals';
                Image = Filter;
                Promoted = true;
                PromotedCategory = Process;
                ToolTip = 'Show pending external referrals';

                trigger OnAction()
                begin
                    Rec.SetRange(Status, Rec.Status::Submitted);
                    CurrPage.Update(false);
                end;
            }

            action(FilterAccepted)
            {
                ApplicationArea = All;
                Caption = 'Accepted Referrals';
                Image = Filter;
                Promoted = true;
                PromotedCategory = Process;
                ToolTip = 'Show accepted external referrals';

                trigger OnAction()
                begin
                    Rec.SetRange(Status, Rec.Status::Accepted);
                    CurrPage.Update(false);
                end;
            }

            action(FilterCompleted)
            {
                ApplicationArea = All;
                Caption = 'Completed Referrals';
                Image = Filter;
                Promoted = true;
                PromotedCategory = Process;
                ToolTip = 'Show completed external referrals';

                trigger OnAction()
                begin
                    Rec.SetRange(Status, Rec.Status::Completed);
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
            action(PrintReferralLetter)
            {
                ApplicationArea = All;
                Caption = 'Print Referral Letter';
                Image = Print;
                Promoted = true;
                PromotedCategory = Report;
                ToolTip = 'Print external referral letter';

                trigger OnAction()
                begin
                    // Report.Run(Report::"External Referral Letter", true, false, Rec);
                    Message('External referral letter would be printed for %1.', Rec."External Referral No.");
                end;
            }

            action(PrintMedicalSummary)
            {
                ApplicationArea = All;
                Caption = 'Print Medical Summary';
                Image = PrintReport;
                Promoted = true;
                PromotedCategory = Report;
                ToolTip = 'Print medical summary for referral';

                trigger OnAction()
                begin
                    // Report.Run(Report::"Medical Summary for Referral", true, false, Rec);
                    Message('Medical summary would be printed for referral %1.', Rec."External Referral No.");
                end;
            }
        }
    }

    views
    {
        view(AllReferrals)
        {
            Caption = 'All Referrals';
        }
        view(PendingReferrals)
        {
            Caption = 'Pending';
            Filters = where(Status = const(Submitted));
        }
        view(AcceptedReferrals)
        {
            Caption = 'Accepted';
            Filters = where(Status = const(Accepted));
        }
        // view(TodayReferrals)
        // {
        //     Caption = 'Today''s Referrals';
        //     Filters = where("Referral Date" = const(Today));
        // }
        view(EmergencyReferrals)
        {
            Caption = 'Emergency Referrals';
            Filters = where(Urgency = const(Emergency));
        }
    }
}