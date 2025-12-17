page 50658 "Finance Role Center"
{
    PageType = RoleCenter;
    Caption = 'Finance Department';

    layout
    {
        area(RoleCenter)
        {
            part(HeadlineRCFinance; "Headline RC Finance")
            {
                ApplicationArea = All;
            }

            part(TotalFinancialactivities; "Total Financial activities")
            {
                ApplicationArea = All;
            }
            part(FinanceActivitiesPart; "Finance Activities")
            {
                ApplicationArea = All;
            }
        }
    }

    actions
    {
        area(Sections)
        {
            group("Patient Financials")
            {
                Caption = 'Patient Financials';

                action("Patient Accounts")
                {
                    Caption = 'Patient Accounts';
                    Image = Customer;
                    RunObject = page "Customer List";
                    RunPageView = where("Is Patient" = Const(true));
                    ApplicationArea = All;
                }

                action("Fee Templates")
                {
                    Caption = 'Fee Templates';
                    Image = Template;
                    // RunObject = page "Fee Template List";
                    ApplicationArea = All;
                }

                action("Pending Fee Invoices")
                {
                    Caption = 'Pending Fee Invoices';
                    Image = Invoice;
                    RunObject = page "Sales Invoice List";
                    RunPageView = where("Document Type" = const(Invoice),
                                      Status = const(Open),
                                      "Sell-to Customer No." = filter('C00*'));
                    ApplicationArea = All;
                }
            }

            group("Financial Operations")
            {
                Caption = 'Financial Operations';

                action("Create Fee Invoices")
                {
                    Caption = 'Create Fee Invoices';
                    Image = CreateDocument;
                    //RunObject = page "Fee Invoice Batch";
                    ApplicationArea = All;
                }

                action("Payment Processing")
                {
                    Caption = 'Payment Processing';
                    Image = Payment;
                    RunObject = page "Cash Receipt Journal";
                    ApplicationArea = All;
                }

                action("Customer Ledger")
                {
                    Caption = 'Customer Ledger';
                    Image = CustomerLedger;
                    RunObject = page "Customer Ledger Entries";
                    RunPageView = where("Customer No." = filter('C00*'));
                    ApplicationArea = All;
                }
            }

            group("Student Financial Reports")
            {
                Caption = 'Patient Financial Reports';

                action("Aged Student Receivables")
                {
                    Caption = 'Aged Patient Receivables';
                    RunObject = report "Aged Accounts Receivable";
                    ApplicationArea = All;
                }

                action("Patient Balances")
                {
                    Caption = 'Patient Balances';
                    RunObject = report "Customer - Balance to Date";
                    ApplicationArea = All;
                }

                action("Student Transaction History")
                {
                    Caption = 'Patient Transaction History';
                    Image = List;
                    RunObject = report "Customer - Detail Trial Bal.";
                    ApplicationArea = All;
                }

                action("Student Statements")
                {
                    Caption = 'Patient Statements';
                    Image = SendTo;
                    RunObject = report "Customer Statement";
                    ApplicationArea = All;
                }


            }
        }
    }
}