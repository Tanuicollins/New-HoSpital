page 50381 "Medicine Ledger Entries"
{
    ApplicationArea = All;
    Caption = 'Medicine Ledger Entries';
    PageType = List;
    SourceTable = "Medicine Ledger Entry";
    Editable = false;
    InsertAllowed = false;
    ModifyAllowed = false;
    DeleteAllowed = false;
    PromotedActionCategories = 'New,Process,Report,Entry';
    UsageCategory = History;

    layout
    {
        area(content)
        {
            repeater(General)
            {
                field("Entry No."; Rec."Entry No.")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the entry number.';
                }
                field("Medicine No."; Rec."Medicine No.")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the medicine number.';
                }
                field("Posting Date"; Rec."Posting Date")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the posting date.';
                }
                field("Document Type"; Rec."Document Type")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the document type.';
                }
                field("Document No."; Rec."Document No.")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the document number.';
                }
                field(Quantity; Rec.Quantity)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the quantity.';
                }
                field("Unit Cost"; Rec."Unit Cost")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the unit cost.';
                }
                field("Location Code"; Rec."Location Code")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the location code.';
                }
                field("Expiry Date"; Rec."Expiry Date")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the expiry date.';
                }
                field("Batch No."; Rec."Batch No.")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the batch number.';
                }
                field("Created By"; Rec."Created By")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies who created the entry.';
                }
                field("Created DateTime"; Rec."Created DateTime")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies when the entry was created.';
                }
            }
        }
    }

    actions
    {
        area(Processing)
        {
            action(Navigate)
            {
                ApplicationArea = All;
                Caption = 'Navigate';
                Image = Navigate;
                Promoted = true;
                PromotedCategory = Process;
                ToolTip = 'Find all entries and documents that exist for the document number and posting date on the selected entry.';

                trigger OnAction()
                begin
                    // Rec.Navigate();
                end;
            }
        }
    }

    views
    {
        view(Recent)
        {
            Caption = 'Recent';
            // Filters = where("Posting Date" = filter('>=%1', WorkDate(-30)));
        }
        view(Purchases)
        {
            Caption = 'Purchases';
            Filters = where("Document Type" = const(Purchase));
        }
        view(Sales)
        {
            Caption = 'Sales';
            Filters = where("Document Type" = const(Sale));
        }
        view(Expired)
        {
            Caption = 'Expired/Expiring';
            // Filters = where("Expiry Date" = filter('<=%1' | '=%2' | '=%3', WorkDate, WorkDate(30), WorkDate(60)));
        }
    }
}