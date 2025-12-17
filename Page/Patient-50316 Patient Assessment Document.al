// page 50316 MyPage
// {
//     PageType = HeadlinePart;
//     ApplicationArea = All;
//     Caption = 'Hospital Finance Headlines';


//     layout
//     {
//         area(Content)
//         {
//             group(Headline)
//             {
//                 field(Headline4; Headline4)
//                 {
//                     ApplicationArea = All;

//                 }
//                 field(Headline5; Headline5)
//                 {
//                     ApplicationArea = All;

//                 }
//                 field(Headline6; Headline6)
//                 {
//                     ApplicationArea = All;

//                 }
//             }
//         }
//     }

//     actions
//     {
//         area(Processing)
//         {
//             action(ActionName)
//             {

//                 trigger OnAction()
//                 begin

//                 end;
//             }
//         }
//     }

//     var
//         Headline4: Text[250];
//         Headline5: Text[250];
//         Headline6: Text[250];
//         TotalFeesPaid: Decimal;
//         TotalReceivables: Decimal;
//         PendingCount: Integer;
//         Customer: Record Customer;
//         CustomerLedgerEntry: Record "Cust. Ledger Entry";
//         CompanyInfo: Record "Company information";

//     trigger OnOpenPage()

//     begin

//     end;


//     local procedure CalculateFinance()

//     begin
//         TotalFeesPaid := 0;
//         CustomerLedgerEntry.Reset();
//         CustomerLedgerEntry.SetRange("Document Type", CustomerLedgerEntry."Document Type"::Payment);
//         CustomerLedgerEntry.SetFilter("Customer No.", 'C00');
//         if CustomerLedgerEntry.FindSet() then
//             repeat
//                 CustomerLedgerEntry.CalcFields("Amount (LCY)");
//                 TotalFeesPaid := Abs(CustomerLedgerEntry."Amount (LCY)");
//             until CustomerLedgerEntry.Next() = 0;

//         TotalReceivables := 0;
//         PendingCount := 0;
//         Customer.SetRange("Is Patient", true);
//         if Customer.FindSet() then
//             repeat
//                 Customer.CalcFields("Balance (LCY)");
//                 if Customer."Balance (LCY)" > 0 then
//                     TotalReceivables += Customer."Balance (LCY)";
//                 PendingCount += 1

//         until Customer.Next() = 0;


//     end;

//     local procedure  UpdateHeadline()

//     begin
//         Headline4:='Finance Management Portal'+ Format(Today,0,'<Day,2>,<Month Text,3> <Year4>');
//          Headline5:=StrSubstNo('Total fees collected so far :%1')

//     end;

// }
// page 50316 MyPage
// {
//     PageType = CardPart;
//     ApplicationArea = All;



//     layout
//     {
//         area(Content)
//         {
//             cuegroup(General)
//             {
//                 Caption = 'Activities';
//                 field("Total Fees Paid"; TotalFeesPaid)
//                 {
//                     ApplicationArea = All;
//                     Caption = 'Total Fees paid';
//                     ToolTip = 'Total  Amount of Fees';
//                     AutoFormatType = 1;
//                     AutoFormatExpression = 'KES';
//                     Style = Favorable;
//                     StyleExpr = true;
//                     trigger OnDrillDown()
//                     var
//                         CustLedgerEntry: Record "Cust. Ledger Entry";
//                     begin
//                         CustLedgerEntry.SetFilter("Customer No.", 'C00');
//                         CustLedgerEntry.SetRange("Document Type", CustLedgerEntry."Document Type"::Payment);
//                         CustLedgerEntry.SetRange(Open, false);
//                         Page.Run(Page::"Customer Ledger Entries", CustLedgerEntry);

//                     end;

//                 }
//                 field("Total Student Receivable"; TotalStudentReceivable)
//                 {
//                     ApplicationArea = All;
//                     Caption = 'Total Patient Receivables';
//                     ToolTip = 'Total outstanding Patient fees';
//                     Style = Attention;
//                     StyleExpr = true;
//                     AutoFormatExpression = 'KES';
//                     trigger OnDrillDown()
//                     var
//                         customer: Record Customer;
//                     begin

//                         customer.SetRange("Is Patient", true);
//                         customer.SetFilter("Balance (LCY)", '<>0');

//                     end;

//                 }

//             }
//         }
//     }

//     actions
//     {
//         area(Processing)
//         {
//             action(ActionName)
//             {

//                 trigger OnAction()
//                 begin

//                 end;
//             }
//         }
//     }

//     var
//         TotalFeesPaid: Decimal;
//         TotalStudentReceivable: Decimal;
//         StudentWithBalance: Integer;
//         trigger OnAfterGetCurrRecord()
//         begin
//             calculateFinance()
//         end;

//         local procedure calculateFinance()
//         var
//         SalesHeader:Record "Sales Header";
//         CustLedgerEntry: Record "Cust. Ledger Entry";
//         customer:Record "Customer";
//         begin
//             customer.SetRange("Is Patient",true);
//             TotalStudentReceivable:=0;
//             StudentWithBalance:=0;
//             if customer.FindSet() then
//             repeat
//             customer.CalcFields("Balance (LCY)");
//             if customer."Balance (LCY)"<> 0 then
//             begin 
//                 TotalStudentReceivable += customer."Balance (LCY)";
//                 StudentWithBalance +=1;
//             end;
//             until customer.Next()=0;
//             CustLedgerEntry.Reset();
//             CustLedgerEntry.SetRange("Document Type",CustLedgerEntry."Document Type"::Payment);
//             CustLedgerEntry.SetFilter("Customer No.",'C00');
//             TotalFeesPaid:=0;
//             if CustLedgerEntry.FindSet() then
//             repeat
//             CustLedgerEntry.CalcFields("Amount (LCY)");
//             TotalFeesPaid +=Abs(CustLedgerEntry."Amount (LCY)");
//             until CustLedgerEntry.Next()=0;

//         end;

// }

page 50316 "Finance Activiti"
{
    PageType = CardPart;
    ApplicationArea = All;
    Caption = 'Finance Activities';


    layout
    {
        area(Content)
        {
            cuegroup(GroupName)
            {
                field("Pending Fee Invoices"; PendingFeeInvoicesCount)
                {
                    ApplicationArea = All;
                    Caption = 'Pending Fee Invoices';
                    ToolTip = 'Fee invoices not yet paid';

                    trigger OnDrillDown()
                    var
                        SalesHeader: Record "Sales Header";
                    begin
                        SalesHeader.SetRange("Document Type", SalesHeader."Document Type"::Invoice);
                        SalesHeader.SetFilter("Sell-to Customer No.", 'C00');
                        Page.Run(Page::"Sales Invoice List", SalesHeader);

                    end;

                }
                field("Fully Paid Invoices"; FullyPaidInvoicesCount)
                {
                    ApplicationArea = All;
                    Caption = 'Fully Paid Invoices';
                    ToolTip = 'Invoices fully paid by students';
                    trigger OnDrillDown()
                    var
                        custLedgerEntry: Record "Cust. Ledger Entry";
                    begin
                        custLedgerEntry.SetFilter("Customer No.", 'C00');
                        custLedgerEntry.SetRange(Open, true);
                        custLedgerEntry.SetRange("Document Type", custLedgerEntry."Document Type"::Invoice);
                        Page.Run(Page::"Customer Ledger Entries", custLedgerEntry);

                    end;

                }
                field("Overdue  Payment"; OverduePaymentsCount)
                {
                    ApplicationArea = All;
                    Caption = 'Overdue Payments';
                    ToolTip = 'Student payments past due date';
                    Style = Unfavorable;
                    StyleExpr = true;
                    trigger OnDrillDown()
                    var
                        custledgerEntry: Record "Cust. Ledger Entry";
                    begin
                        custledgerEntry.SetFilter("Customer No.", 'C00');
                        custledgerEntry.SetRange("Due Date", Today - 1);
                        custledgerEntry.SetRange(Open, true);
                        Page.Run(Page::"Customer Ledger Entries", custledgerEntry);



                    end;

                }
                field("Posted Unpaid invoices"; PostedUnpaidInvoicesCount)
                {
                    ApplicationArea = All;
                    Caption = 'Posted but Unpaid Invoices';
                    ToolTip = 'Invoices that have been posted but not fully paid';
                    Style = Unfavorable;
                    StyleExpr = true;
                    trigger OnDrillDown()
                    var
                        custledgerEntry: Record "Cust. Ledger Entry";
                    begin
                        custledgerEntry.SetFilter("Customer No.", 'C00');
                        custledgerEntry.SetRange(Open, true);
                        custledgerEntry.SetRange("Document Type", custledgerEntry."Document Type"::Invoice);
                        Page.Run(Page::"Customer Ledger Entries", custledgerEntry);

                    end;

                }
            }
        }
    }

    actions
    {
        area(Processing)
        {
            action(ActionName)
            {

                trigger OnAction()
                begin

                end;
            }
        }
    }

    var
        PendingFeeInvoicesCount: Integer;

        OverduePaymentsCount: Integer;
        StudentsWithBalance: Integer;
        UninvoicedEnrollments: Integer;
        PostedUnpaidInvoicesCount: Integer;
        FullyPaidInvoicesCount: Integer;
}