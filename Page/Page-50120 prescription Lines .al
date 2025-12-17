page 50120 "Prescription Lines"
{
    ApplicationArea = All;
    Caption = 'Prescription Lines';
    PageType = CardPart;
    SourceTable = "Prescription Line";
    SourceTableView = order(ascending);
    Editable = true;
    InsertAllowed = true;
    ModifyAllowed = true;
    DeleteAllowed = true;

    layout
    {
        area(content)
        {
            repeater(Lines)
            {
                field("Medicine Code"; Rec."Medicine Code")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the medicine code.';
                    ShowMandatory = true;

                    // trigger OnLookup(var Text: Text): Boolean
                    // var
                    //     Medicine: Record Medicine;
                    //     MedicineList: Page "Medicine List";
                    // begin
                    //     // Medicine.SetRange(Type, Medicine.Type::Inventory);
                    //     MedicineList.SetTableView(Medicine);
                    //     MedicineList.LookupMode := true;
                    //     if MedicineList.RunModal() = Action::LookupOK then begin
                    //         MedicineList.GetRecord(Medicine);
                    //         Rec.Validate("Medicine Code", Medicine."No.");
                    //     end;
                    // end;
                }
                field("Medicine Name"; Rec."Medicine Name")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the medicine name.';
                    Editable = false;
                }
                field("Generic Name"; Rec."Generic Name")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the generic name.';
                    Editable = false;
                }
                field(Strength; Rec.Strength)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the strength.';
                    Editable = false;
                }
                field("Dosage Form"; Rec."Dosage Form")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the dosage form.';
                    Editable = false;
                }
                field(Quantity; Rec.Quantity)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the quantity.';
                    ShowMandatory = true;
                }
                field("Unit of Measure"; Rec."Unit of Measure")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the unit of measure.';
                    Editable = false;
                }
                field("Dosage Instructions"; Rec."Dosage Instructions")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies dosage instructions.';
                }
                // field(Frequency; Rec.Freq)
                // {
                //     ApplicationArea = All;
                //     ToolTip = 'Specifies the frequency.';
                // }
                field(Duration; Rec.Duration)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the duration in days.';
                }
                field("Start Date"; Rec."Start Date")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the start date.';
                }
                field("End Date"; Rec."End Date")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the end date.';
                    Editable = false;
                }
                field("Refills Allowed"; Rec."Refills Allowed")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the number of refills allowed.';
                }
                field("Standard Price"; Rec."Standard Price")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the standard price.';
                    // Editable = false;
                }
                field(Amount; Rec.Amount)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the line amount.';

                }
                field(Status; Rec.Status)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the line status.';
                    Editable = false;
                    Style = Strong;
                    StyleExpr = StatusStyleExpr;
                }
                field("Dispensed Quantity"; Rec."Dispensed Quantity")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the dispensed quantity.';
                    Editable = false;
                }
                field("Remaining Quantity"; Rec."Remaining Quantity")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the remaining quantity.';
                    Editable = false;
                }
                field("GL Account No."; Rec."GL Account No.")

                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the remaining quantity.';

                }
                field("Charge Type"; Rec."Charge Type")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the remaining quantity.';

                }
                field("Gen. Prod. Posting"; Rec."Gen. Prod. Posting Group")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the remaining quantity.';

                }

            }
        }

    }

    actions
    {
        area(Processing)
        {
            action(DispenseMedicine)
            {
                ApplicationArea = All;
                Caption = 'Dispense Medicine';
                Image = Inventory;
                Promoted = true;
                PromotedCategory = Process;
                ToolTip = 'Dispense the selected medicine.';
                Enabled = Rec.Status = Rec.Status::Active;

                trigger OnAction()
                var
                    QuantityToDispense: Decimal;
                begin
                    if Rec."Remaining Quantity" <= 0 then
                        Error('No remaining quantity to dispense.');

                    QuantityToDispense := Rec."Remaining Quantity";
                    if Rec."Remaining Quantity" > 1 then
                        Rec.DispenseQuantity(QuantityToDispense);
                    CurrPage.Update();
                    Message('Medicine %1 dispensed successfully.', Rec."Medicine Name");
                end;
            }

            action(RefillPrescription)
            {
                ApplicationArea = All;
                Caption = 'Refill Prescription';
                Image = Refresh; // if not InputDecimal('Enter quantity to dispense:', QuantityToDispense, 0, Rec."Remaining Quantity") then
                                 //     exit;
                Promoted = true;
                PromotedCategory = Process;
                ToolTip = 'Refill the prescription line.';
                // Enabled = (Rec.Status = Rec.Status::Active) and (Rec."Refills Remaining" > 0);

                trigger OnAction()
                begin
                    if Confirm('Refill prescription for %1?', true, Rec."Medicine Name") then begin
                        Rec.RefillPrescription();
                        CurrPage.Update();
                        Message('Prescription refilled successfully.');
                    end;
                end;
            }

            action(ShowMedicineCard)
            {
                ApplicationArea = All;
                Caption = 'Medicine Card';
                Image = Item;
                Promoted = true;
                PromotedCategory = Category5;
                ToolTip = 'View medicine card.';
                Enabled = Rec."Medicine Code" <> '';

                trigger OnAction()
                var
                    Medicine: Record Medicine;
                begin
                    if Medicine.Get(Rec."Medicine Code") then
                        Page.Run(Page::"Medicine Card", Medicine);
                end;
            }
        }
    }

    trigger OnAfterGetRecord()
    begin
        SetStyleExpressions();
    end;

    local procedure SetStyleExpressions()
    begin
        case Rec.Status of
            Rec.Status::Active:
                StatusStyleExpr := 'Favorable';
            Rec.Status::Completed:
                StatusStyleExpr := 'Strong';
            Rec.Status::Cancelled:
                StatusStyleExpr := 'Unfavorable';
        // Rec.Status::Expired:
        //     StatusStyleExpr := 'Ambiguous';
        end;
    end;

    // local procedure InputDecimal(Question: Text; var Number: Decimal; MinValue: Decimal; MaxValue: Decimal): Boolean
    // var
    //     InputDialog: Page "Input Dialog";
    // begin
    //     InputDialog.SetInputType(InputDialog.GetInputTypeDecimal());
    //     InputDialog.SetMinMaxValue(MinValue, MaxValue);
    //     InputDialog.SetDefaultValue(Format(Number));
    //     InputDialog.SetHeading(Question);

    //     if InputDialog.RunModal() = Action::OK then begin
    //         Evaluate(Number, InputDialog.GetValue());
    //         exit(true);
    //     end;
    //     exit(false);
    // end;

    var
        StatusStyleExpr: Text;
}