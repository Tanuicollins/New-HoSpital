page 50319 "Patient Customer List"
{
    PageType = List;
    ApplicationArea = All;
    InsertAllowed = false;
    ModifyAllowed = false;
    DeleteAllowed = false;
    UsageCategory = Lists;
    SourceTable = Customer;
    SourceTableView = where("Is Patient" = const(true));
    Caption = 'Patient Customers';
    CardPageId = "Patient Customer Card";
    // Editable = false;

    layout
    {
        area(Content)
        {
            repeater(Patients)
            {
                field("No."; Rec."No.")
                {
                    ApplicationArea = All;
                    ToolTip = 'Customer Number for Patient';
                }
                field(Name; Rec.Name)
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
                field("Patient No."; Rec."Patient No.")
                {
                    ApplicationArea = All;
                    ToolTip = 'The original patient record linked to this customer';
                }
                field("National ID No."; Rec."National ID No.")
                {
                    ApplicationArea = All;
                    ToolTip = 'National Identification Number';
                }
                field("Date of Birth"; Rec."Date of Birth")
                {
                    ApplicationArea = All;
                }
                field(Gender; Rec.Gender)
                {
                    ApplicationArea = All;
                }
                field("Payment Type"; Rec."Payment Type")
                {
                    ApplicationArea = All;
                    ToolTip = 'Preferred payment method for medical services';
                    Importance = Additional;
                }
                field("Balance (LCY)"; Rec."Balance (LCY)")
                {
                    ApplicationArea = All;
                    ToolTip = 'Outstanding medical bills amount';
                    Style = Attention;
                    StyleExpr = BalanceStyleExpr;
                }
            }
        }
        area(FactBoxes)
        {
            // part("Patient Details"; "Patient Details FactBox")
            // {
            //     ApplicationArea = All;
            //     SubPageLink = "No." = field("Patient No.");
            // }
        }
    }


    // Hide the built-in New and Delete actions
    trigger OnOpenPage()
    begin
        // Set sorting by default
        if Rec.GetFilters() = '' then
            Rec.SetCurrentKey(Name);
    end;

    var
        BalanceStyleExpr: Boolean;

    trigger OnAfterGetRecord()
    begin
        // Set style for balance field if outstanding amount is significant
        BalanceStyleExpr := Rec."Balance (LCY)" > 0;
    end;
}