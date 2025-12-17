page 50325 "Doctor Patient List"
{
    PageType = List;
    ApplicationArea = All;
    UsageCategory = Lists;
    SourceTable = Visit;
    Caption = 'New Patients - Doctor View';
    CardPageId = "Visit Card";
    // Editable = false;
    InsertAllowed = false;
    // DeleteAllowed = false;

    // ModifyAllowed = false;


    layout
    {
        area(Content)
        {
            repeater(PatientList)
            {
                field("Visit No."; Rec."Visit No.")
                {
                    ApplicationArea = All;
                    Caption = 'Visit No.';
                    ToolTip = 'Unique visit identifier';
                }
                field("Visit Date/Time"; Rec."Visit Date/Time")
                {
                    ApplicationArea = All;
                    Caption = 'Visit Date/Time';
                    ToolTip = 'Date and time of visit registration';
                }
                field(Department; Rec.Department)
                {
                    ApplicationArea = All;
                    Caption = 'Clinic/Department';
                    ToolTip = 'Assigned department or clinic';
                }
                field("Patient Name"; Rec."Patient Name")
                {
                    ApplicationArea = All;
                    Caption = 'Patient Name';
                    ToolTip = 'Full name of patient';
                }
                field("Patient Age"; Rec."Patient Age")
                {
                    ApplicationArea = All;
                    Caption = 'Age';
                    ToolTip = 'Patient age calculated from date of birth';

                }
                field("Assigned User"; Rec."Assigned User")
                {
                    ApplicationArea = All;
                    Caption = 'Assigned User';
                    ToolTip = 'User assigned to handle this visit';
                }
                field("Billing Status"; Rec."Billing Status")
                {
                    ApplicationArea = All;
                    Caption = 'Billing Status';
                    ToolTip = 'Current status of billing process';
                    StyleExpr = BillingStatusStyle;
                }
                field("Visit Complete DateTime"; Rec."Visit Complete DateTime")
                {
                    ApplicationArea = All;
                    Caption = 'Visit Complete Date/Time';
                    ToolTip = 'When the visit was marked as completed';
                }
                field(Status; Rec.Status)
                {
                    ApplicationArea = All;
                    Caption = 'Visit Status';
                    ToolTip = 'Current status of the visit';
                    StyleExpr = StatusStyle;
                }
            }
        }
    }

    actions
    {
        area(Processing)
        {
            action("Acknowledge Patient")
            {
                ApplicationArea = All;
                Caption = 'Acknowledge Reception';
                Image = Accept;
                Promoted = true;
                PromotedCategory = Process;
                PromotedIsBig = true;
                PromotedOnly = true;
                ToolTip = 'Confirm that you have received and are attending to this patient';

                trigger OnAction()
                var
                    UserSetup: Record "User Setup";
                begin
                    if Rec.Status = Rec.Status::Cancelled then
                        Error('Cannot acknowledge a cancelled visit.');

                    if Confirm('Acknowledge that you have received patient %1?', true, Rec."Patient Name") then begin
                        // Set assigned user to current user
                        Rec."Assigned User" := UserId;

                        // Update status to In Progress if it's still Open
                        if Rec.Status = Rec.Status::Open then
                            Rec.Status := Rec.Status::"In Progress";

                        // Set acknowledgement timestamp
                        Rec."Doctor Acknowledgement DateTime" := CurrentDateTime;

                        Rec.Modify(true);
                        Message('Patient %1 has been acknowledged and assigned to you.', Rec."Patient Name");
                    end;
                end;
            }

            action("Complete Visit")
            {
                ApplicationArea = All;
                Caption = 'Complete Visit';
                Image = Complete;
                Promoted = true;
                PromotedCategory = Process;
                ToolTip = 'Mark this visit as completed';

                trigger OnAction()
                begin
                    if Rec.Status = Rec.Status::Cancelled then
                        Error('Cannot complete a cancelled visit.');

                    if Confirm('Mark visit for patient %1 as completed?', true, Rec."Patient Name") then begin
                        Rec.Status := Rec.Status::Completed;
                        Rec."Visit Complete DateTime" := CurrentDateTime;
                        Rec.Modify(true);
                        Message('Visit for patient %1 has been completed.', Rec."Patient Name");
                    end;
                end;
            }

            action("Open Patient Card")
            {
                ApplicationArea = All;
                Caption = 'Open Patient Card';
                Image = ContactPerson;
                Promoted = true;
                PromotedCategory = Process;
                ToolTip = 'View complete patient details';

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

            action("Quick Diagnosis")
            {
                ApplicationArea = All;
                Caption = 'Quick Diagnosis';
                Image = Diagnosis;
                Promoted = true;
                PromotedCategory = Process;
                ToolTip = 'Quickly add diagnosis and treatment summary';

                trigger OnAction()
                var
                    DiagnosisText: Text[250];
                    TreatmentText: Text[250];
                begin
                    DiagnosisText := Rec.Diagnosis;
                    TreatmentText := Rec."Treatment Summary";



                    if (DiagnosisText <> '') or (TreatmentText <> '') then
                        Rec.Modify(true);
                end;
            }
        }

        area(Reporting)
        {
            action("Print Visit Summary")
            {
                ApplicationArea = All;
                Caption = 'Print Visit Summary';
                Image = Print;
                Promoted = true;
                PromotedCategory = Report;
                ToolTip = 'Print visit summary for this patient';


            }
        }

        area(Navigation)
        {
            action("Filter My Patients")
            {
                ApplicationArea = All;
                Caption = 'Show Only My Patients';
                Image = Filter;
                Promoted = true;
                PromotedCategory = Process;
                ToolTip = 'Filter to show only patients assigned to you';

                trigger OnAction()
                begin
                    Rec.SetRange("Assigned User", UserId);
                    CurrPage.Update(false);
                end;
            }

            action("Show All New Patients")
            {
                ApplicationArea = All;
                Caption = 'Show All New Patients';
                Image = ClearFilter;
                Promoted = true;
                PromotedCategory = Process;
                ToolTip = 'Show all new patients in your department';

                trigger OnAction()
                begin
                    Rec.SetRange("Assigned User");
                    CurrPage.Update(false);
                end;
            }
        }
    }



    trigger OnAfterGetRecord()
    begin
        SetStyle();
    end;

    trigger OnAfterGetCurrRecord()
    begin
        SetStyle();
    end;

    local procedure SetStyle()
    begin
        // Set status style
        case Rec.Status of
            Rec.Status::Completed:
                StatusStyle := 'Favorable';
            Rec.Status::Cancelled:
                StatusStyle := 'Unfavorable';
            Rec.Status::"In Progress":
                StatusStyle := 'AttentionAccent';
            else
                StatusStyle := 'Standard';
        end;

        // Set billing status style
        case Rec."Billing Status" of
            Rec."Billing Status"::Paid:
                BillingStatusStyle := 'Favorable';
            Rec."Billing Status"::"Partially Paid":
                BillingStatusStyle := 'Attention';
            // Rec."Billing Status"::Unpaid:
            //     BillingStatusStyle := 'Unfavorable';
            else
                BillingStatusStyle := 'Standard';
        end;
    end;


    var
        StatusStyle: Text;
        BillingStatusStyle: Text;
}