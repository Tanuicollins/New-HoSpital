page 50659 "Finance Activities"
{
    PageType = CardPart;
    Caption = 'Finance Activities';
    ApplicationArea = All;

    layout
    {
        area(Content)
        {
            Cuegroup(PatientFinancials)
            {
                Caption = 'Patient Financials';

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
                        // use SetFilter for wildcard search
                        SalesHeader.SetFilter("Sell-to Customer No.", 'C00*');
                        SalesHeader.SetRange(Status, SalesHeader.Status::Open);
                        Page.Run(Page::"Sales Invoice List", SalesHeader);
                    end;
                }

                field("Uninvoiced Enrollments"; UninvoicedEnrollments)
                {
                    ApplicationArea = All;
                    Caption = 'Uninvoiced Enrollments';
                    ToolTip = 'Enrollments without fee invoices';

                    // trigger OnDrillDown()
                    // var
                    //     Enrollment: Record Enrollment;
                    // begin
                    //     Enrollment.SetRange("Fee Clearance Status", Enrollment."Fee Clearance Status"::"Pending Clearance");
                    //     Page.Run(Page::"Enrollment List", Enrollment);
                    // end;
                }


                field("Fully Paid Invoices"; FullyPaidInvoicesCount)
                {
                    ApplicationArea = All;
                    Caption = 'Fully Paid Invoices';
                    ToolTip = 'Invoices fully paid by students';

                    trigger OnDrillDown()
                    var
                        CustLedgerEntry: Record "Cust. Ledger Entry";
                    begin
                        CustLedgerEntry.SetFilter("Customer No.", 'C00*');
                        CustLedgerEntry.SetRange(Open, false);
                        CustLedgerEntry.SetRange("Document Type", CustLedgerEntry."Document Type"::Invoice);
                        Page.Run(Page::"Customer Ledger Entries", CustLedgerEntry);
                    end;
                }

                field("Overdue Payments"; OverduePaymentsCount)
                {
                    ApplicationArea = All;
                    Caption = 'Overdue Payments';
                    ToolTip = 'Student payments past due date';
                    Style = Unfavorable;
                    StyleExpr = true;
                    trigger OnDrillDown()
                    var
                        CustLedgerEntry: Record "Cust. Ledger Entry";
                    begin
                        CustLedgerEntry.SetFilter("Customer No.", 'C00*');
                        CustLedgerEntry.SetRange("Due Date", 0D, Today - 1);
                        CustLedgerEntry.SetRange(Open, true);
                        Page.Run(Page::"Customer Ledger Entries", CustLedgerEntry);
                    end;
                }

                field("Posted but Unpaid Invoices"; PostedUnpaidInvoicesCount)
                {
                    ApplicationArea = All;
                    Caption = 'Posted but Unpaid Invoices';
                    ToolTip = 'Invoices that have been posted but not fully paid';
                    Style = Unfavorable;
                    StyleExpr = true;

                    trigger OnDrillDown()
                    var
                        CustLedgerEntry: Record "Cust. Ledger Entry";
                    begin
                        CustLedgerEntry.SetFilter("Customer No.", 'C00*');
                        CustLedgerEntry.SetRange(Open, true); // Unpaid entries
                        CustLedgerEntry.SetRange("Document Type", CustLedgerEntry."Document Type"::Invoice);
                        Page.Run(Page::"Customer Ledger Entries", CustLedgerEntry);
                    end;
                }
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




    trigger OnAfterGetCurrRecord()
    begin
        CalculateFinanceActivities();
    end;

    local procedure CalculateFinanceActivities()
    var
        SalesHeader: Record "Sales Header";
        CustLedgerEntry: Record "Cust. Ledger Entry";
        Customer: Record Customer;
    // Enrollment: Record Enrollment;
    begin
        // Pending Fee Invoices
        SalesHeader.SetRange("Document Type", SalesHeader."Document Type"::Invoice);
        SalesHeader.SetFilter("Sell-to Customer No.", 'C00*');
        SalesHeader.SetRange(Status, SalesHeader.Status::Open);
        PendingFeeInvoicesCount := SalesHeader.Count();

        // Overdue Payments
        CustLedgerEntry.SetFilter("Customer No.", 'C00*');
        CustLedgerEntry.SetRange("Due Date", 0D, Today - 1);
        CustLedgerEntry.SetRange(Open, true);
        OverduePaymentsCount := CustLedgerEntry.Count();

        // Uninvoiced Enrollments (approximated by pending fee clearance)
        // Enrollment.SetRange("Fee Clearance Status", Enrollment."Fee Clearance Status"::"Pending Clearance");
        // UninvoicedEnrollments := Enrollment.Count();

        //Fully Paid invoices
        CustLedgerEntry.Reset();
        CustLedgerEntry.SetFilter("Customer No.", 'C00*');
        CustLedgerEntry.SetRange(Open, false);
        CustLedgerEntry.SetRange("Document Type", CustLedgerEntry."Document Type"::Invoice);
        FullyPaidInvoicesCount := CustLedgerEntry.Count();




        // Posted but Unpaid Invoices
        CustLedgerEntry.Reset();
        CustLedgerEntry.SetFilter("Customer No.", 'C00*');
        CustLedgerEntry.SetRange(Open, true);
        CustLedgerEntry.SetRange("Document Type", CustLedgerEntry."Document Type"::Invoice);
        PostedUnpaidInvoicesCount := CustLedgerEntry.Count();


    end;
}