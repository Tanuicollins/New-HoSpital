page 50380 "Medicine Card"
{
    ApplicationArea = All;
    Caption = 'Medicine Card';
    PageType = Card;
    SourceTable = Medicine;
    PromotedActionCategories = 'New,Process,Report,Medicine,Navigation';
    UsageCategory = Tasks;

    layout
    {
        area(content)
        {
            group(General)
            {
                Caption = 'General';

                field("No."; Rec."No.")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the number of the medicine.';
                    Importance = Promoted;

                    trigger OnAssistEdit()
                    begin
                        if Rec.AssistEdit() then
                            CurrPage.Update();
                    end;
                }
                field(Description; Rec.Description)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the description of the medicine.';
                    Importance = Promoted;
                }
                field("Generic Name"; Rec."Generic Name")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the generic name of the medicine.';
                    Importance = Promoted;
                }
                field("Search Description"; Rec."Search Description")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the search description of the medicine.';
                }
                field("Medicine Type"; Rec."Medicine Type")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the type of medicine.';
                    Importance = Promoted;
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
                field("Active Ingredient"; Rec."Active Ingredient")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the active ingredient of the medicine.';
                }
                field("Route of Administration"; Rec."Route of Administration")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the route of administration.';
                }
                field("Blocked"; Rec."Blocked")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies that the medicine is blocked.';
                }
            }

            group(Classification)
            {
                Caption = 'Classification';

                field("Therapeutic Class"; Rec."Therapeutic Class")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the therapeutic class.';
                }
                field("Pharmacological Class"; Rec."Pharmacological Class")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the pharmacological class.';
                }
                field("Manufacturer Code"; Rec."Manufacturer Code")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the manufacturer code.';
                }
            }

            group(Inventory1)
            {
                Caption = 'Inventory';

                field("Inventory"; Rec."Inventory")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the current inventory.';
                    Editable = false;
                    Importance = Promoted;
                }
                field("Reorder Level"; Rec."Reorder Level")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the reorder level.';
                }
                field("Reorder Quantity"; Rec."Reorder Quantity")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the reorder quantity.';
                }
                field("Maximum Stock Level"; Rec."Maximum Stock Level")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the maximum stock level.';
                }
                field("Unit of Measure"; Rec."Unit of Measure")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the unit of measure.';
                }
                field("Base Unit of Measure"; Rec."Base Unit of Measure")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the base unit of measure.';
                }
            }

            group(Storage)
            {
                Caption = 'Storage';

                field("Shelf No."; Rec."Shelf No.")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the shelf number.';
                }
                field("Storage Condition"; Rec."Storage Condition")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the storage condition.';
                }
                field("Requires Refrigeration"; Rec."Requires Refrigeration")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies if refrigeration is required.';
                }
            }

            group(Regulatory)
            {
                Caption = 'Regulatory';

                field("Prescription Required"; Rec."Prescription Required")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies if prescription is required.';
                }
                field("Controlled Substance"; Rec."Controlled Substance")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies if it is a controlled substance.';
                }
                field(Schedule; Rec.Schedule)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the medicine schedule.';
                }
            }

            group(Costing)
            {
                Caption = 'Costing & Pricing';

                field("Costing Method"; Rec."Costing Method")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the costing method.';
                }
                field("Unit Cost"; Rec."Unit Cost")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the unit cost.';
                }
                field("Last Direct Cost"; Rec."Last Direct Cost")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the last direct cost.';
                }
                field("Standard Price"; Rec."Standard Price")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the standard price.';
                }
            }

            group(Posting)
            {
                Caption = 'Posting';

                field("VAT Prod. Posting Group"; Rec."VAT Prod. Posting Group")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the VAT product posting group.';
                }
                field("Inventory Posting Group"; Rec."Inventory Posting Group")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the inventory posting group.';
                }
                field("Gen. Prod. Posting Group"; Rec."Gen. Prod. Posting Group")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the general product posting group.';
                }
                field("Item Category Code"; Rec."Item Category Code")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the item category code.';
                }
            }
        }
        area(FactBoxes)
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
            // part(LedgerEntries; "Medicine Ledger Entries FactBox")
            // {
            //     ApplicationArea = All;
            //     SubPageLink = "Medicine No." = field("No.");
            // }
        }
    }

    actions
    {
        area(Processing)
        {
            action(LedgerEntries1)
            {
                ApplicationArea = All;
                Caption = 'Ledger Entries';
                Image = Ledger;
                Promoted = true;
                PromotedCategory = Category5;
                PromotedIsBig = true;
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

            action(Purchase)
            {
                ApplicationArea = All;
                Caption = 'Purchase';
                Image = Purchase;
                Promoted = true;
                PromotedCategory = Process;
                ToolTip = 'Record a purchase for this medicine.';

                trigger OnAction()
                begin
                    Message('Purchase functionality for medicine %1', Rec."No.");
                end;
            }
            // action(MapToItems)
            // {
            //     Caption = 'Map to Items';
            //     Image = LinkAccount;
            //     Promoted = true;
            //     PromotedCategory = Process;

            //     trigger OnAction()
            //     var
            //         Medicine: Record Medicine;
            //         Item: Record Item;
            //     begin
            //         CurrPage.SetSelectionFilter(Medicine);
            //         if Medicine.FindSet() then
            //             repeat
            //                 if Medicine."Item No." = '' then begin
            //                     // Try to find matching item by description
            //                     Item.SetRange(Description, Medicine.Description);
            //                     if Item.FindFirst() then begin
            //                         Medicine."Item No." := Item."No.";
            //                         Medicine.Modify();
            //                     end;
            //                 end;
            //             until Medicine.Next() = 0;

            //         Message('Item mapping completed.');
            //     end;
            // }
            // action(CreateMissingItems)
            // {
            //     Caption = 'Create Missing Items';
            //     Image = NewItem;
            //     Promoted = true;
            //     PromotedCategory = Process;

            //     trigger OnAction()
            //     var
            //         Medicine: Record Medicine;
            //         Item: Record Item;
            //     begin
            //         CurrPage.SetSelectionFilter(Medicine);
            //         if Medicine.FindSet() then
            //             repeat
            //                 if Medicine."Item No." = '' then begin
            //                     Clear(Item);
            //                     Item.Init();
            //                     Item."No." := Medicine."No.";
            //                     Item.Description := Medicine.Description;
            //                     Item."Base Unit of Measure" := Medicine."Base Unit of Measure";
            //                     Item."Unit Price" := Medicine."Standard Price";
            //                     Item."Gen. Prod. Posting Group" := Medicine."Gen. Prod. Posting Group";
            //                     Item."VAT Prod. Posting Group" := Medicine."VAT Prod. Posting Group";

            //                     if Item.Insert() then begin
            //                         Medicine."Item No." := Item."No.";
            //                         Medicine.Modify();
            //                     end;
            //                 end;
            //             until Medicine.Next() = 0;

            //         Message('Missing items created successfully.');
            //     end;
            // }

            action(Sale)
            {
                ApplicationArea = All;
                Caption = 'Sale';
                Image = Sales;
                Promoted = true;
                PromotedCategory = Process;
                ToolTip = 'Record a sale for this medicine.';

                trigger OnAction()
                begin
                    Message('Sale functionality for medicine %1', Rec."No.");
                end;
            }

            action(AdjustInventory)
            {
                ApplicationArea = All;
                Caption = 'Adjust Inventory';
                Image = Adjustment;
                Promoted = true;
                PromotedCategory = Process;
                ToolTip = 'Adjust inventory for this medicine.';

                trigger OnAction()
                begin
                    Message('Inventory adjustment for medicine %1', Rec."No.");
                end;
            }
        }

        area(Navigation)
        {
            action(ManufacturerCard)
            {
                ApplicationArea = All;
                Caption = 'Manufacturer';
                Image = Vendor;
                Promoted = true;
                PromotedCategory = Category5;
                ToolTip = 'View manufacturer details.';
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
}