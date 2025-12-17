page 50379 "Medicine List"
{
    ApplicationArea = All;
    Caption = 'Medicines';
    PageType = List;
    SourceTable = Medicine;
    SourceTableView = order(ascending);
    CardPageId = "Medicine Card";
    Editable = false;
    PromotedActionCategories = 'New,Process,Report,Medicine,Navigation';
    UsageCategory = Lists;

    layout
    {
        area(content)
        {
            repeater(General)
            {
                field("No."; Rec."No.")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the number of the medicine.';
                    Style = Strong;
                    StyleExpr = Rec."Inventory" <= Rec."Reorder Level";
                }
                field(Description; Rec.Description)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the description of the medicine.';
                }
                field("Generic Name"; Rec."Generic Name")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the generic name of the medicine.';
                }
                field("Medicine Type"; Rec."Medicine Type")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the type of medicine.';
                }
                field("Dosage Form"; Rec."Dosage Form")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the dosage form of the medicine.';
                }
                field(Strength; Rec.Strength)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the strength of the medicine.';
                }
                field("Manufacturer Code"; Rec."Manufacturer Code")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the manufacturer of the medicine.';
                }
                field("Inventory"; Rec."Inventory")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the current inventory of the medicine.';
                    Style = Attention;
                    StyleExpr = Rec."Inventory" <= Rec."Reorder Level";
                }
                field("Unit Cost"; Rec."Unit Cost")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the unit cost of the medicine.';
                }
                field("Standard Price"; Rec."Standard Price")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the standard price of the medicine.';
                }
                field("Blocked"; Rec."Blocked")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies that the medicine is blocked.';
                }
            }
        }
        area(factboxes)
        {
            // part(MedicinePicture; "Medicine Picture")
            // {
            //     ApplicationArea = All;
            //     SubPageLink = "No." = field("No.");
            // }
            // part(InventoryFactBox; "Medicine Inventory FactBox")
            // {
            //     ApplicationArea = All;
            //     SubPageLink = "No." = field("No.");
            // }
        }
    }

    actions
    {
        area(Processing)
        {
            action(NewMedicine)
            {
                ApplicationArea = All;
                Caption = 'New Medicine';
                Image = New;
                Promoted = true;
                PromotedCategory = Category4;
                PromotedIsBig = true;
                ToolTip = 'Create a new medicine.';

                trigger OnAction()
                var
                    Medicine: Record Medicine;
                begin
                    Medicine.Init();
                    if Medicine.Insert(true) then
                        Page.Run(Page::"Medicine Card", Medicine);
                end;
            }

            action(EditMedicine)
            {
                ApplicationArea = All;
                Caption = 'Edit Medicine';
                Image = Edit;
                Promoted = true;
                PromotedCategory = Category4;
                ToolTip = 'Edit the selected medicine.';

                trigger OnAction()
                begin
                    Page.Run(Page::"Medicine Card", Rec);
                end;
            }

            action(BlockMedicine)
            {
                ApplicationArea = All;
                Caption = 'Block Medicine';
                Image = Cancel;
                Promoted = true;
                PromotedCategory = Category4;
                ToolTip = 'Block the selected medicine.';
                Enabled = not Rec."Blocked";

                trigger OnAction()
                begin
                    if Confirm('Are you sure you want to block medicine %1?', true, Rec."No.") then begin
                        Rec."Blocked" := true;
                        Rec.Modify(true);
                    end;
                end;
            }

            action(UnblockMedicine)
            {
                ApplicationArea = All;
                Caption = 'Unblock Medicine';
                Image = Undo;
                Promoted = true;
                PromotedCategory = Category4;
                ToolTip = 'Unblock the selected medicine.';
                Enabled = Rec."Blocked";

                trigger OnAction()
                begin
                    if Confirm('Are you sure you want to unblock medicine %1?', true, Rec."No.") then begin
                        Rec."Blocked" := false;
                        Rec.Modify(true);
                    end;
                end;
            }
        }

        area(Reporting)
        {
            action(MedicineListReport)
            {
                ApplicationArea = All;
                Caption = 'Medicine List Report';
                Image = Report;
                Promoted = true;
                PromotedCategory = Report;
                ToolTip = 'View medicine list report.';

                trigger OnAction()
                begin
                    // Report.Run(Report::"Medicine List", true, false, Rec);
                end;
            }

            action(InventoryReport)
            {
                ApplicationArea = All;
                Caption = 'Inventory Report';
                Image = Inventory;
                Promoted = true;
                PromotedCategory = Report;
                ToolTip = 'View medicine inventory report.';

                trigger OnAction()
                begin
                    // Report.Run(Report::"Medicine Inventory", true, false, Rec);
                end;
            }

            action(LowStockReport)
            {
                ApplicationArea = All;
                Caption = 'Low Stock Report';
                Image = Warning;
                Promoted = true;
                PromotedCategory = Report;
                ToolTip = 'View low stock report.';

                trigger OnAction()
                var
                    Medicine: Record Medicine;
                begin
                    // Medicine.Reset();
                    // Medicine.SetFilter("Inventory", '<=%1', FieldCaption("Reorder Level"));
                    // Report.Run(Report::"Medicine Inventory", true, false, Medicine);
                end;
            }
        }

        area(Navigation)
        {
            action(LedgerEntries)
            {
                ApplicationArea = All;
                Caption = 'Ledger Entries';
                Image = Ledger;
                Promoted = true;
                PromotedCategory = Category5;
                ToolTip = 'View medicine ledger entries.';

                trigger OnAction()
                var
                    MedicineLedgerEntry: Record "Medicine Ledger Entry";
                begin
                    MedicineLedgerEntry.Reset();
                    MedicineLedgerEntry.SetRange("Medicine No.", Rec."No.");
                    Page.Run(Page::"Medicine Ledger Entries", MedicineLedgerEntry);
                end;
            }

            action(MedicineManufacturer)
            {
                ApplicationArea = All;
                Caption = 'Manufacturer';
                Image = Vendor;
                Promoted = true;
                PromotedCategory = Category5;
                ToolTip = 'View medicine manufacturer details.';
                Enabled = Rec."Manufacturer Code" <> '';

                trigger OnAction()
                var
                    MedicineManufacturer: Record "Medicine Manufacturer";
                begin
                    // if MedicineManufacturer.Get(Rec."Manufacturer Code") then
                    //     Page.Run(Page::"Medicine Manufacturer Card", MedicineManufacturer);
                end;
            }
        }
    }

    views
    {
        view(AllMedicines)
        {
            Caption = 'All Medicines';
        }
        view(BlockedMedicines)
        {
            Caption = 'Blocked Medicines';
            Filters = where(Blocked = const(true));
        }
        // view(LowStock)
        // {
        //     Caption = 'Low Stock';
        //     Filters = where(Inventory = filter('<' = field("Reorder Level")));
        // }
        view(Tablets)
        {
            Caption = 'Tablets';
            Filters = where("Medicine Type" = const(Tablet));
        }
        view(Injection)
        {
            Caption = 'Injections';
            Filters = where("Medicine Type" = const(Injection));
        }
        view(Syrup)
        {
            Caption = 'Syrups';
            Filters = where("Medicine Type" = const(Syrup));
        }
    }
}