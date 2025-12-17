page 50342 "Discharge List"
{
    PageType = List;
    ApplicationArea = All;
    UsageCategory = Lists;
    SourceTable = "Admission Header";
    Caption = 'Patient Discharges';
    CardPageId = "Discharge Card";
    Editable = false;

    layout
    {
        area(Content)
        {
            repeater(General)
            {
                field("Admission No."; Rec."Admission No.")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the unique admission number.';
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
                field("Admission Date"; Rec."Admission Date")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the date of admission.';
                }
                field("Admission Time"; Rec."Admission Time")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the time of admission.';
                }
                field("Ward Code"; Rec."Ward Code")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the ward code.';
                }
                field("Bed No."; Rec."Bed No.")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the bed number.';
                }
                field("Admitting Doctor"; Rec."Admitting Doctor")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the admitting doctor.';
                }
                field("Admitting Doctor Name"; Rec."Admitting Doctor Name")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the admitting doctor name.';
                }

                field("Actual Discharge Date"; Rec."Actual Discharge Date")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the actual discharge date.';
                }
                field("Discharge Time"; Rec."Discharge Time")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the discharge time.';
                }
                field("Length of Stay"; Rec."Length of Stay")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the length of stay in days.';
                }
                field("Discharge Type"; Rec."Discharge Type")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the type of discharge.';
                }
                field("Discharge Condition"; Rec."Discharge Condition")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the patient condition at discharge.';
                }
                field("Discharge Status"; Rec."Discharge Status")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the discharge processing status.';
                    StyleExpr = DischargeStatusStyle;
                }
                field("Bill Prepared"; Rec."Bill Prepared")
                {
                    ApplicationArea = All;
                    ToolTip = 'Indicates if the final bill has been prepared.';
                }
                field("Bill Amount"; Rec."Bill Amount")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the total bill amount.';
                }
                field("Amount Paid"; Rec."Amount Paid")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the amount paid by patient.';
                }
                field("Balance Due"; Rec."Balance Due")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the balance due amount.';
                    StyleExpr = BalanceDueStyle;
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
            action("Initiate Discharge")
            {
                ApplicationArea = All;
                Caption = 'Initiate Discharge';
                Image = Exit;
                Promoted = true;
                PromotedCategory = Process;
                PromotedIsBig = true;
                ToolTip = 'Initiate discharge process for selected patient.';

            }

            action("Process Discharge")
            {
                ApplicationArea = All;
                Caption = 'Process Discharge';
                Image = Complete;
                Promoted = true;
                PromotedCategory = Process;
                ToolTip = 'Complete the discharge process.';
                Enabled = Rec."Discharge Status" = Rec."Discharge Status"::"Pending Discharge";

                trigger OnAction()
                begin
                    if Confirm('Process discharge for patient %1?', true, Rec."Patient Name") then begin
                        // ProcessDischarge();
                    end;
                end;
            }

            action("Prepare Final Bill")
            {
                ApplicationArea = All;
                Caption = 'Prepare Final Bill';
                Image = Calculate;
                Promoted = true;
                PromotedCategory = Process;
                ToolTip = 'Prepare final bill for discharged patient.';
                Enabled = Rec."Discharge Status" = Rec."Discharge Status"::Discharged;


            }

            action("Generate Discharge Summary")
            {
                ApplicationArea = All;
                Caption = 'Generate Discharge Summary';
                Image = Report;
                Promoted = true;
                PromotedCategory = Report;
                ToolTip = 'Generate discharge summary report.';

                // trigger OnAction()
                // begin
                //     Report.Run(Report::"Discharge Summary", true, false, Rec);
                // end;
            }

            action("Print Discharge Form")
            {
                ApplicationArea = All;
                Caption = 'Print Discharge Form';
                Image = Print;
                Promoted = true;
                PromotedCategory = Report;
                ToolTip = 'Print discharge form and documents.';

            }

            action("Print Final Bill")
            {
                ApplicationArea = All;
                Caption = 'Print Final Bill';
                Image = Print;
                Promoted = true;
                PromotedCategory = Report;
                ToolTip = 'Print final bill for patient.';
                Enabled = Rec."Bill Prepared";


            }
        }

        area(Navigation)
        {
            action("Patient Chart")
            {
                ApplicationArea = All;
                Caption = 'Patient Chart';
                Image = Customer;
                Promoted = true;
                PromotedCategory = Process;
                ToolTip = 'Open patient medical record.';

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

            action("Discharge Details")
            {
                ApplicationArea = All;
                Caption = 'Discharge Details';
                Image = Document;
                Promoted = true;
                PromotedCategory = Process;
                ToolTip = 'View detailed discharge information.';
                RunObject = page "Discharge Card";
                RunPageLink = "Admission No." = field("Admission No.");
            }

            action("Admission Details")
            {
                ApplicationArea = All;
                Caption = 'Admission Details';
                Image = Document;
                Promoted = true;
                PromotedCategory = Process;
                ToolTip = 'View original admission details.';
                RunObject = page "Admission Card";
                RunPageLink = "Admission No." = field("Admission No.");
            }

            action("Pending Discharges")
            {
                ApplicationArea = All;
                Caption = 'Pending Discharges';
                Image = Filter;
                Promoted = true;
                PromotedCategory = Process;
                ToolTip = 'Show patients pending discharge.';

                trigger OnAction()
                begin
                    Rec.SetRange("Discharge Status", Rec."Discharge Status"::"Pending Discharge");
                    CurrPage.Update(false);
                end;
            }

            action("Discharged Today")
            {
                ApplicationArea = All;
                Caption = 'Discharged Today';
                Image = Filter;
                Promoted = true;
                PromotedCategory = Process;
                ToolTip = 'Show patients discharged today.';

                trigger OnAction()
                begin
                    Rec.SetRange("Actual Discharge Date", Today());
                    CurrPage.Update(false);
                end;
            }

            action("Ready for Discharge")
            {
                ApplicationArea = All;
                Caption = 'Ready for Discharge';
                Image = Filter;
                Promoted = true;
                PromotedCategory = Process;
                ToolTip = 'Show patients ready for discharge.';

            }

            action("Show All")
            {
                ApplicationArea = All;
                Caption = 'Show All';
                Image = ClearFilter;
                Promoted = true;
                PromotedCategory = Process;
                ToolTip = 'Show all discharge records.';

                trigger OnAction()
                begin
                    Rec.Reset();
                    CurrPage.Update(false);
                end;
            }
        }

        area(Reporting)
        {
            action("Discharge Register")
            {
                ApplicationArea = All;
                Caption = 'Discharge Register';
                Image = Report;
                Promoted = true;
                PromotedCategory = Report;
                ToolTip = 'View discharge register report.';

            }

            action("Bed Turnover Report")
            {
                ApplicationArea = All;
                Caption = 'Bed Turnover Report';
                Image = Report;
                Promoted = true;
                PromotedCategory = Report;
                ToolTip = 'View bed turnover and utilization report.';


            }
        }
    }


    trigger OnAfterGetRecord()
    begin
        CalculateFinancialFields();
        // SetStyleExpressions();
    end;

    trigger OnAfterGetCurrRecord()
    begin
        CalculateFinancialFields();
        // SetStyleExpressions();
    end;

    local procedure CalculateFinancialFields()
    begin
        Rec."Balance Due" := Rec."Bill Amount" - Rec."Amount Paid";
    end;



    var
        ExpectedDischargeStyle: Text;
        DischargeStatusStyle: Text;
        BalanceDueStyle: Text;
}