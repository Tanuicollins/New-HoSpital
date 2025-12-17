namespace StudentMP.StudentMP;
using Microsoft.Sales.Customer;
using Microsoft.Sales.Receivables;
using Microsoft.Sales.Document;

page 50660 "Total Financial activities"
{
    ApplicationArea = All;
    Caption = 'Total Financial avtivities';
    PageType = CardPart;

    layout
    {
        area(Content)
        {
            Cuegroup(General)
            {
                Caption = 'Activities';
                CuegroupLayout = Wide;

                field("Total Fees Paid"; TotalFeesPaid)
                {
                    ApplicationArea = All;
                    Caption = 'Total Fees Paid';
                    ToolTip = 'Total amount of fees received from Patient.';
                    AutoFormatType = 1;
                    AutoFormatExpression = 'KES';
                    Style = Favorable;
                    StyleExpr = true;

                    trigger OnDrillDown()
                    var
                        CustLedgerEntry: Record "Cust. Ledger Entry";
                    begin
                        CustLedgerEntry.SetFilter("Customer No.", 'C00*');
                        CustLedgerEntry.SetRange("Document Type", CustLedgerEntry."Document Type"::Payment);
                        CustLedgerEntry.SetRange(Open, false);
                        Page.Run(Page::"Customer Ledger Entries", CustLedgerEntry);
                    end;
                }

                field("Total Student Receivables"; TotalStudentReceivables)
                {
                    ApplicationArea = All;
                    Caption = 'Total Patient Receivables';
                    ToolTip = 'Total outstanding Patient fees';
                    Style = Attention;
                    StyleExpr = true;
                    AutoFormatExpression = 'KES';


                    trigger OnDrillDown()
                    var
                        Customer: Record Customer;
                    begin
                        Customer.SetRange("Is Patient", true);
                        Customer.SetFilter("Balance (LCY)", '<>0');
                        Page.Run(Page::"Customer List", Customer);
                    end;
                }

            }
        }
    }
    var
        TotalStudentReceivables: Decimal;
        TotalFeesPaid: Decimal;
        StudentsWithBalance: Integer;

    trigger OnAfterGetCurrRecord()
    begin
        CalculateFinancialActivities();
    end;

    local procedure CalculateFinancialActivities()
    var
        SalesHeader: Record "Sales Header";
        CustLedgerEntry: Record "Cust. Ledger Entry";
        Customer: Record Customer;
    // Enrollment: Record Enrollment;
    begin



        // Total Student Receivables
        Customer.SetRange("Is Patient", true);
        TotalStudentReceivables := 0;
        StudentsWithBalance := 0;
        if Customer.FindSet() then begin
            repeat
                Customer.CalcFields("Balance (LCY)");
                if Customer."Balance (LCY)" <> 0 then begin
                    TotalStudentReceivables += Customer."Balance (LCY)";
                    StudentsWithBalance += 1;
                end;
            until Customer.Next() = 0;
        end;


        CustLedgerEntry.Reset();
        CustLedgerEntry.SetRange("Document Type", CustLedgerEntry."Document Type"::Payment);
        CustLedgerEntry.SetFilter("Customer No.", 'C00*');

        TotalFeesPaid := 0;

        if CustLedgerEntry.FindSet() then
            repeat
                // You must calculate FlowFields before using them
                CustLedgerEntry.CalcFields("Amount (LCY)", "Original Amount", "Remaining Amt. (LCY)");
                TotalFeesPaid += Abs(CustLedgerEntry."Amount (LCY)");
            until CustLedgerEntry.Next() = 0;

    end;
}


