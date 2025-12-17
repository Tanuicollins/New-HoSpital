namespace StudentMP.StudentMP;
using Microsoft.Sales.Customer;
using Microsoft.Finance.GeneralLedger.Journal;
using Microsoft.Sales.Receivables;
using Microsoft.Foundation.Company;

page 50661 "Headline RC Finance"
{
    PageType = HeadlinePart;
    Caption = 'Hospital Finance Headlines';
    ApplicationArea = All;

    layout
    {
        area(Content)
        {
            group(Headlines)
            {
                field(Headline0; HeadlineText0)
                {
                    ApplicationArea = All;
                    Caption = '';
                }
                field(Headline1; HeadlineText1)
                {
                    ApplicationArea = All;
                    Caption = '';
                }
                field(Headline2; HeadlineText2)
                {
                    ApplicationArea = All;
                    Caption = '';
                }
                field(Headline3; HeadlineText3)
                {
                    ApplicationArea = All;
                    Caption = '';
                }
            }
        }
    }

    var
        HeadlineText0: Text[250];
        HeadlineText1: Text[250];
        HeadlineText2: Text[250];
        HeadlineText3: Text[250];
        TotalFeesPaid: Decimal;
        TotalReceivables: Decimal;
        PendingCount: Integer;
        Customer: Record Customer;
        CustLedgerEntry: Record "Cust. Ledger Entry";
        CompanyInfo: Record "Company Information";

    trigger OnOpenPage()
    begin
        CompanyInfo.Get();
        CalcFinanceSummaries();
        UpdateHeadlineTexts();
    end;

    local procedure CalcFinanceSummaries()
    begin
        // --- Total Fees Paid ---

        TotalFeesPaid := 0;
        CustLedgerEntry.Reset();
        CustLedgerEntry.SetRange("Document Type", CustLedgerEntry."Document Type"::Payment);
        CustLedgerEntry.SetFilter("Customer No.", 'C00*');
        if CustLedgerEntry.FindSet() then
            repeat
                CustLedgerEntry.CalcFields("Amount (LCY)");
                TotalFeesPaid += Abs(CustLedgerEntry."Amount (LCY)");

            until CustLedgerEntry.Next() = 0;

        // --- Total Receivables ---
        TotalReceivables := 0;
        PendingCount := 0;
        Customer.SetRange("Is Patient", true);
        if Customer.FindSet() then
            repeat
                Customer.CalcFields("Balance (LCY)");
                if Customer."Balance (LCY)" > 0 then begin
                    TotalReceivables += Customer."Balance (LCY)";
                    PendingCount += 1;
                end;
            until Customer.Next() = 0;
    end;

    local procedure UpdateHeadlineTexts()
    begin

        HeadlineText0 := 'Finance Management Portal ' + Format(Today, 0, '<Day,2> <Month Text,3> <Year4>');

        HeadlineText1 := StrSubstNo('Total fees collected so far: %1',

            Format(TotalFeesPaid, 0, '<Precision,2:2><Standard Format,0>'));

        HeadlineText2 := StrSubstNo('Outstanding Patient balances: %1',

            Format(TotalReceivables, 0, '<Precision,2:2><Standard Format,0>'));

        HeadlineText3 := StrSubstNo(' %1 Patient have pending payments.', PendingCount);
    end;
}

