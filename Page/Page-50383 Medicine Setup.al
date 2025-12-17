page 50383 "Medicine Setup"
{
    ApplicationArea = All;
    Caption = 'Medicine Setup';
    PageType = Card;
    SourceTable = "Medicine Setup";
    InsertAllowed = false;
    DeleteAllowed = false;
    UsageCategory = Administration;

    layout
    {
        area(content)
        {
            group(Numbering)
            {
                Caption = 'Numbering';

                field("Medicine Nos."; Rec."Medicine Nos.")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the number series for medicines.';
                }
                field("Medicine Ledger Nos."; Rec."Medicine Ledger Nos.")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the number series for medicine ledger entries.';
                }
            }

            group(Journal)
            {
                Caption = 'Journal';

                field("Medicine Journal Template"; Rec."Medicine Journal Template")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the medicine journal template.';
                }
                field("Medicine Journal Batch"; Rec."Medicine Journal Batch")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the medicine journal batch.';
                }
            }

            group(Defaults)
            {
                Caption = 'Defaults';

                field("Default Storage Condition"; Rec."Default Storage Condition")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the default storage condition.';
                }
                field("Default Unit of Measure"; Rec."Default Unit of Measure")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the default unit of measure.';
                }
                field("Default Costing Method"; Rec."Default Costing Method")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the default costing method.';
                }
            }

            group(Expiry)
            {
                Caption = 'Expiry Management';

                field("Require Expiry Date"; Rec."Require Expiry Date")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies if expiry date is required.';
                }
                field("Warn Before Expiry Days"; Rec."Warn Before Expiry Days")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies when to warn before expiry.';
                }
            }

            group(Posting)
            {
                Caption = 'Posting Groups';

                field("Default VAT Prod. Posting Group"; Rec."Default VAT Prod. Posting Group")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the default VAT product posting group.';
                }
                field("Default Inventory Posting Group"; Rec."Default Inventory Posting Group")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the default inventory posting group.';
                }
            }

            group(Automation)
            {
                Caption = 'Automation';

                field("Auto Create Ledger Entry"; Rec."Auto Create Ledger Entry")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies if ledger entries should be created automatically.';
                }
            }
        }
    }

    actions
    {
        area(Processing)
        {
            action(OpenNumberSeries)
            {
                ApplicationArea = All;
                Caption = 'Number Series';
                Image = NumberSeries;
                RunObject = Page "No. Series";
                ToolTip = 'View or edit number series.';
            }
        }
    }

    trigger OnOpenPage()
    begin
        Rec.Reset();
        if not Rec.Get() then begin
            Rec.Init();
            Rec.Insert();
        end;
    end;
}