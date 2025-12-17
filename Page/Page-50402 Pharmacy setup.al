page 50402 "Pharmacy Setup"
{
    Caption = 'Pharmacy Setup';
    PageType = Card;
    SourceTable = "Pharmacy Setup";
    InsertAllowed = false;
    DeleteAllowed = false;
    UsageCategory = Administration;

    layout
    {
        area(Content)
        {
            group(General)
            {
                Caption = 'General';
                field("Primary Key"; Rec."Primary Key")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the primary key for the pharmacy setup.';
                    Editable = false;
                }
                field("Prescription No"; Rec."Prescription No")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the number series to use for prescription numbers.';
                }
            }
            group(Tax)
            {
                Caption = 'Tax Settings';
                // field("Default Tax %"; Rec."Default Tax %")
                // {
                //     ApplicationArea = All;
                //     ToolTip = 'Specifies the default tax percentage to apply to prescription charges.';
                // }
            }
            group(Accounts)
            {
                Caption = 'G/L Accounts';
                field("Revenue G/L Account"; Rec."Revenue G/L Account")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the default revenue G/L account for prescription charges.';
                }
                field("Medication G/L Account"; Rec."Medication G/L Account")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the G/L account for medication charges. If blank, the Revenue G/L Account will be used.';
                }
                field("Consultation G/L Account"; Rec."Consultation G/L Account")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the G/L account for consultation charges. If blank, the Revenue G/L Account will be used.';
                }
                field("Service G/L Account"; Rec."Service G/L Account")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the G/L account for service charges. If blank, the Revenue G/L Account will be used.';
                }
                field("Test G/L Account"; Rec."Test G/L Account")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the G/L account for test charges. If blank, the Revenue G/L Account will be used.';
                }
                field("Other G/L Account"; Rec."Other G/L Account")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the G/L account for other charges. If blank, the Revenue G/L Account will be used.';
                }
            }
            group(Banking)
            {
                Caption = 'Banking';
                field("Default Bank Account"; Rec."Default Bank Account")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the default bank account for receipt postings.';
                }
            }
        }
    }

    actions
    {
        area(Processing)
        {
            action(Initialize)
            {
                ApplicationArea = All;
                Caption = 'Initialize Setup';
                ToolTip = 'Creates the pharmacy setup record if it does not exist.';
                Image = Setup;
                Promoted = true;
                PromotedCategory = Process;
                PromotedIsBig = true;

                trigger OnAction()
                var
                    PharmacySetup: Record "Pharmacy Setup";
                begin
                    if not PharmacySetup.Get() then begin
                        PharmacySetup.Init();
                        PharmacySetup."Primary Key" := 'PHARMACY';
                        PharmacySetup."Prescription No" := 'P-RX';
                        if PharmacySetup.Insert() then begin
                            Message('Pharmacy Setup has been initialized.');
                            Rec := PharmacySetup;
                            CurrPage.Update();
                        end else
                            Error('Failed to initialize Pharmacy Setup.');
                    end else
                        Message('Pharmacy Setup already exists.');
                end;
            }
        }
    }

    // trigger OnOpenPage()
    // var
    //     PharmacySetup: Record "Pharmacy Setup";
    // begin
    //     if not PharmacySetup.Get() then begin
    //         PharmacySetup.Init();
    //         PharmacySetup."Primary Key" := 'PHARMACY';
    //         PharmacySetup.Insert();
    //         Rec := PharmacySetup;
    //     end;
    // end;
}

