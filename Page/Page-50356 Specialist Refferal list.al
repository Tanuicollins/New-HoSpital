page 50356 "Specialist Referral List"
{
    PageType = List;
    ApplicationArea = All;
    UsageCategory = Lists;
    SourceTable = "Specialist Referral";
    CardPageId = "Specialist Referral Card";
    Caption = 'Specialist Referrals';
    Editable = false;

    layout
    {
        area(Content)
        {
            repeater(Referrals)
            {
                field("Referral No."; Rec."Referral No.")
                {
                    ApplicationArea = All;
                    ToolTip = 'Referral number';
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
                field("Specialty Description"; Rec."Specialty Description")
                {
                    ApplicationArea = All;
                    ToolTip = 'Medical specialty';
                }
                field("Referred Doctor Name"; Rec."Referred Doctor Name")
                {
                    ApplicationArea = All;
                    ToolTip = 'Referred doctor';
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
            action(CreateNewReferral)
            {
                ApplicationArea = All;
                Caption = 'New Referral';
                Image = NewDocument;
                Promoted = true;
                PromotedCategory = New;
                PromotedIsBig = true;
                ToolTip = 'Create a new specialist referral';

                trigger OnAction()
                var
                    SpecialistReferral: Record "Specialist Referral";
                begin
                    SpecialistReferral.Init();
                    SpecialistReferral.Insert(true);
                    Page.Run(Page::"Specialist Referral Card", SpecialistReferral);
                end;
            }

            action(FilterMyReferrals)
            {
                ApplicationArea = All;
                Caption = 'My Referrals';
                Image = Filter;
                Promoted = true;
                PromotedCategory = Process;
                ToolTip = 'Show referrals I created';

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
                ToolTip = 'Show pending referrals';

                trigger OnAction()
                begin
                    Rec.SetRange(Status, Rec.Status::Pending);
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
            action(PrintReferralForm)
            {
                ApplicationArea = All;
                Caption = 'Print Referral Form';
                Image = Print;
                Promoted = true;
                PromotedCategory = Report;
                ToolTip = 'Print referral form';

                trigger OnAction()
                begin
                    // Report.Run(Report::"Specialist Referral Form", true, false, Rec);
                    Message('Referral form would be printed for %1.', Rec."Referral No.");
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
            Filters = where(Status = const(Pending));
        }
        view(TodayReferrals)
        {
            Caption = 'Today''s Referrals';
            // Filters = where("Referral Date" = const(Today));
        }
        view(UrgentReferrals)
        {
            Caption = 'Urgent Referrals';
            Filters = where(Urgency = const(Urgent));
        }
    }
}