page 50346 "Patient Customer Card"
{
    PageType = Card;
    ApplicationArea = All;
    UsageCategory = Administration;
    SourceTable = Customer;
    Caption = 'Patient Customer Card';
    DelayedInsert = true;
    PromotedActionCategories = 'New,Process,Reports,NewDocument,Payment ';


    layout
    {
        area(Content)
        {
            group(General)
            {
                Caption = 'General';

                field("No."; Rec."No.")
                {
                    ApplicationArea = All;
                    ToolTip = 'Customer Number for Patient';
                    ShowMandatory = true;
                }
                field(Name; Rec.Name)
                {
                    ApplicationArea = All;
                    ShowMandatory = true;
                    ToolTip = 'Name of the patient customer';
                }
                field("Patient No."; Rec."Patient No.")
                {
                    ApplicationArea = All;
                    ToolTip = 'The original patient record linked to this customer';
                    Editable = false;
                }
                field("Search Name"; Rec."Search Name")
                {
                    ApplicationArea = All;
                    ToolTip = 'Search name for quick lookup';
                }
            }

            group(ContactInformation)
            {
                Caption = 'Contact Information';

                field(Address; Rec.Address)
                {
                    ApplicationArea = All;
                }
                field("Address 2"; Rec."Address 2")
                {
                    ApplicationArea = All;
                }
                field(City; Rec.City)
                {
                    ApplicationArea = All;
                }
                field("Post Code"; Rec."Post Code")
                {
                    ApplicationArea = All;
                }
                field("Country/Region Code"; Rec."Country/Region Code")
                {
                    ApplicationArea = All;
                }
                field("Phone No."; Rec."Phone No.")
                {
                    ApplicationArea = All;
                }
                field("E-Mail"; Rec."E-Mail")
                {
                    ApplicationArea = All;
                }
                field("Mobile Phone No."; Rec."Mobile Phone No.")
                {
                    ApplicationArea = All;
                    ToolTip = 'Mobile phone number for urgent communications';
                }
            }

            group(PatientDetails)
            {
                Caption = 'Patient Details';

                field("National ID No."; Rec."National ID No.")
                {
                    ApplicationArea = All;
                    ToolTip = 'National Identification Number';
                }
                field("Date of Birth"; Rec."Date of Birth")
                {
                    ApplicationArea = All;
                    ToolTip = 'Patient date of birth';
                }
                field(Gender; Rec.Gender)
                {
                    ApplicationArea = All;
                }

            }

            group(Financial)
            {
                Caption = 'Financial Information';

                field("Balance (LCY)"; Rec."Balance (LCY)")
                {
                    ApplicationArea = All;
                    ToolTip = 'Outstanding medical bills amount';
                    Style = Attention;
                    StyleExpr = BalanceStyleExpr;
                    Editable = false;
                }
                field("Credit Limit (LCY)"; Rec."Credit Limit (LCY)")
                {
                    ApplicationArea = All;
                    ToolTip = 'Maximum credit limit for medical services';
                }
                field("Payment Terms Code"; Rec."Payment Terms Code")
                {
                    ApplicationArea = All;
                    ToolTip = 'Payment terms for medical bills';
                }
                field("Fin. Charge Terms Code"; Rec."Fin. Charge Terms Code")
                {
                    ApplicationArea = All;
                    ToolTip = 'Finance charge terms for overdue payments';
                }
                field("Blocked"; Rec."Blocked")
                {
                    ApplicationArea = All;
                    ToolTip = 'Whether the patient customer is blocked from transactions';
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
            action(ViewPatientRecord)
            {
                ApplicationArea = All;
                Caption = 'View Patient Record';
                Image = ContactPerson;
                Promoted = true;
                PromotedCategory = Process;
                PromotedIsBig = true;
                ToolTip = 'Open the original patient record';

                trigger OnAction()
                var
                    Patient: Record Patient;
                begin
                    if Patient.Get(Rec."Patient No.") then
                        Page.Run(Page::"Patient Card", Patient)
                    else
                        Error('Patient record not found for customer %1', Rec."No.");
                end;
            }

            action(CreateServiceInvoice)
            {
                ApplicationArea = All;
                Caption = 'Create Service Invoice';
                Image = CreateDocument;
                Promoted = true;
                PromotedCategory = Process;
                ToolTip = 'Create sales invoice for medical services';

                trigger OnAction()
                var
                    SalesHeader: Record "Sales Header";
                begin
                    SalesHeader.Init();
                    SalesHeader."Document Type" := SalesHeader."Document Type"::Invoice;
                    SalesHeader."No." := '';
                    SalesHeader.Insert(true);

                    SalesHeader.Validate("Sell-to Customer No.", Rec."No.");
                    SalesHeader.Modify(true);

                    Page.Run(Page::"Sales Invoice", SalesHeader);
                end;
            }

            action(NewAppointment)
            {
                ApplicationArea = All;
                Caption = 'Schedule Appointment';
                Image = Calendar;
                Promoted = true;
                PromotedCategory = Process;
                ToolTip = 'Schedule a new medical appointment';

                trigger OnAction()
                begin
                    Message('Appointment scheduling would open for patient %1', Rec.Name);
                end;
            }
        }

        area(Navigation)
        {
            action(LedgerEntries)
            {
                ApplicationArea = All;
                Caption = 'Ledger Entries';
                Image = CustomerLedger;
                Promoted = true;
                PromotedCategory = Category4;
                RunObject = page "Customer Ledger Entries";
                RunPageLink = "Customer No." = field("No.");
                ToolTip = 'View all ledger entries for this patient customer';
            }

            action(SalesInvoices)
            {
                ApplicationArea = All;
                Caption = 'Medical Invoices';
                Image = SalesInvoice;
                Promoted = true;
                PromotedCategory = Category4;
                RunObject = page "Sales Invoice List";
                RunPageLink = "Sell-to Customer No." = field("No.");
                ToolTip = 'View all sales invoices for this patient';
            }

            action(SalesQuotes)
            {
                ApplicationArea = All;
                Caption = 'Service Quotes';
                Image = Quote;
                Promoted = true;
                PromotedCategory = Category4;
                RunObject = page "Sales Quotes";
                RunPageLink = "Sell-to Customer No." = field("No.");
                ToolTip = 'View service quotes for this patient';
            }

            action(Contacts)
            {
                ApplicationArea = All;
                Caption = 'Related Contacts';
                Image = ContactPerson;
                Promoted = true;
                PromotedCategory = Category4;
                RunObject = page "Contact List";
                RunPageLink = "No." = field("Primary Contact No.");
                ToolTip = 'View related contacts for this patient';
            }
        }

        area(Reporting)
        {
            action(PatientStatement)
            {
                ApplicationArea = All;
                Caption = 'Patient Statement';
                Image = Print;
                Promoted = true;
                PromotedCategory = Report;
                ToolTip = 'Print patient statement with outstanding balances';

                trigger OnAction()
                var
                    Customer: Record Customer;
                begin
                    Customer.SetRange("No.", Rec."No.");
                    Report.Run(Report::"Customer Statement", true, false, Customer);
                end;
            }

            action(MedicalHistoryReport)
            {
                ApplicationArea = All;
                Caption = 'Medical History Report';
                Image = Report;
                Promoted = true;
                PromotedCategory = Report;
                ToolTip = 'Generate comprehensive medical history report';

                trigger OnAction()
                begin
                    Message('Medical history report would be generated for patient %1', Rec.Name);
                end;
            }
        }
    }

    var
        BalanceStyleExpr: Boolean;

    trigger OnAfterGetRecord()
    begin
        BalanceStyleExpr := Rec."Balance (LCY)" > 0;
    end;

    trigger OnNewRecord(BelowxRec: Boolean)
    begin
        // Set default values for new patient customers
        Rec."Is Patient" := true;
    end;

    trigger OnInsertRecord(BelowxRec: Boolean): Boolean
    begin
        // Additional validation for patient customers
        if Rec."Patient No." = '' then
            Error('Patient No. must be specified for patient customers.');
    end;
}