page 50353 "Admission Referral List"
{
    PageType = List;
    ApplicationArea = All;
    UsageCategory = Lists;
    SourceTable = "Admission Referral";
    CardPageId = "Admission Referral Card";
    Caption = 'Admission Referrals';
    Editable = false;

    layout
    {
        area(Content)
        {
            repeater(Referrals)
            {
                field("Admission Referral No."; Rec."Admission Referral No.")
                {
                    ApplicationArea = All;
                    ToolTip = 'Admission referral number';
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
                field("Admission Type"; Rec."Admission Type")
                {
                    ApplicationArea = All;
                    ToolTip = 'Type of admission';
                }
                field("Admission Priority"; Rec."Admission Priority")
                {
                    ApplicationArea = All;
                    ToolTip = 'Admission priority';
                }
                field("Requested Ward"; Rec."Requested Ward")
                {
                    ApplicationArea = All;
                    ToolTip = 'Requested ward';
                }
                field("Referral Date"; Rec."Referral Date")
                {
                    ApplicationArea = All;
                    ToolTip = 'Referral date';
                }
                field(Status; Rec.Status)
                {
                    ApplicationArea = All;
                    ToolTip = 'Referral status';
                }
                field("Assigned Ward"; Rec."Assigned Ward")
                {
                    ApplicationArea = All;
                    ToolTip = 'Assigned ward';
                }
                field("Assigned Bed"; Rec."Assigned Bed")
                {
                    ApplicationArea = All;
                    ToolTip = 'Assigned bed';
                }
            }
        }
    }

    actions
    {
        area(Processing)
        {
            action(CreateNewAdmissionReferral)
            {
                ApplicationArea = All;
                Caption = 'New Admission Referral';
                Image = NewDocument;
                Promoted = true;
                PromotedCategory = New;
                PromotedIsBig = true;
                ToolTip = 'Create a new admission referral';

                trigger OnAction()
                var
                    AdmissionReferral: Record "Admission Referral";
                begin
                    AdmissionReferral.Init();
                    AdmissionReferral.Insert(true);
                    Page.Run(Page::"Admission Referral Card", AdmissionReferral);
                end;
            }

            action(FilterMyReferrals)
            {
                ApplicationArea = All;
                Caption = 'My Referrals';
                Image = Filter;
                Promoted = true;
                PromotedCategory = Process;
                ToolTip = 'Show admission referrals I created';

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
                ToolTip = 'Show pending admission referrals';

                trigger OnAction()
                begin
                    Rec.SetRange(Status, Rec.Status::Pending);
                    CurrPage.Update(false);
                end;
            }

            action(FilterApproved)
            {
                ApplicationArea = All;
                Caption = 'Approved Referrals';
                Image = Filter;
                Promoted = true;
                PromotedCategory = Process;
                ToolTip = 'Show approved admission referrals';

                trigger OnAction()
                begin
                    Rec.SetRange(Status, Rec.Status::Approved);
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
            action(PrintAdmissionForm)
            {
                ApplicationArea = All;
                Caption = 'Print Admission Form';
                Image = Print;
                Promoted = true;
                PromotedCategory = Report;
                ToolTip = 'Print admission referral form';

                trigger OnAction()
                begin
                    // Report.Run(Report::"Admission Referral Form", true, false, Rec);
                    Message('Admission referral form would be printed for %1.', Rec."Admission Referral No.");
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
        view(ApprovedReferrals)
        {
            Caption = 'Approved';
            Filters = where(Status = const(Approved));
        }
        view(TodayReferrals)
        {
            Caption = 'Today''s Referrals';
            // Filters = where("Referral Date" = const(Today));
        }
        view(EmergencyReferrals)
        {
            Caption = 'Emergency Admissions';
            Filters = where("Admission Type" = const(Emergency));
        }
    }
}