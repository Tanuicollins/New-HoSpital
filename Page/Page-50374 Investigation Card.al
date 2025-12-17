page 50374 "Investigation  Card"
{
    PageType = Card;
    ApplicationArea = All;
    UsageCategory = Administration;
    SourceTable = "Investigation Procedure Item";
    Caption = 'Investigation Procedure';
    DelayedInsert = true;

    layout
    {
        area(Content)
        {
            group(General)
            {
                Caption = 'General Information';
                field(Code; Rec.Code)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the unique code for this investigation procedure item.';
                    ShowMandatory = true;


                }
                field(Description; Rec.Description)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the description of the investigation procedure item.';
                    ShowMandatory = true;
                }
                field("Item Type"; Rec."Item Type")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the type of item (Investigation, Procedure, Radiology, Laboratory, Pathology, Other).';
                    Importance = Promoted;
                }
                field("Default Department"; Rec."Default Department")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the default department where this procedure is performed.';
                }
                field(Active; Rec.Active)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies whether this investigation procedure item is active for use.';
                }
            }

            group(Details)
            {
                Caption = 'Procedure Details';
                field("Estimated Duration"; Rec."Estimated Duration")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the estimated duration in minutes for this procedure.';
                    MinValue = 0;
                }
                field("Standard Cost"; Rec."Standard Cost")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the standard cost for this investigation procedure.';
                    DecimalPlaces = 2 : 2;
                }
            }

            group(Instructions)
            {
                Caption = 'Instructions & Preparation';
                field("Special Instructions"; Rec."Special Instructions")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies any special instructions or notes for this procedure.';
                    MultiLine = true;
                }
                field("Preparation Required"; Rec."Preparation Required")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies whether any special preparation is required before this procedure.';
                }
                field("Preparation Instructions"; Rec."Preparation Instructions")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies detailed preparation instructions for the patient or staff.';
                    MultiLine = true;
                    // Enabled = "Preparation Required";
                }
            }
        }
    }

    actions
    {
        area(Processing)
        {
            action(SaveAndNew)
            {
                ApplicationArea = All;
                Caption = 'Save and &New';
                Image = NewDocument;
                Promoted = true;
                PromotedCategory = Process;
                PromotedIsBig = true;
                ToolTip = 'Save the current investigation procedure and create a new one.';

                trigger OnAction()
                begin
                    CurrPage.Update;

                    Rec.Reset();
                    Rec.Init();
                    CurrPage.Editable(true);
                    CurrPage.Update(true);

                end;
            }
        }
        area(Navigation)
        {
            action(ShowList)
            {
                ApplicationArea = All;
                Caption = 'Show &List';
                Image = List;
                Promoted = true;
                PromotedCategory = Process;
                ToolTip = 'Show the list of all investigation procedures.';
                RunObject = Page "Investigation Procedure List";
            }
        }
        area(Creation)
        {
            action(CopyProcedure)
            {
                ApplicationArea = All;
                Caption = 'Copy Procedure';
                Image = Copy;
                Promoted = true;
                PromotedCategory = New;
                ToolTip = 'Create a new procedure by copying the current one.';

                trigger OnAction()
                var
                    InvestProcedure: Record "Investigation Procedure Item";
                    InvestProcedureCopy: Record "Investigation Procedure Item";
                begin
                    InvestProcedureCopy := Rec;
                    InvestProcedureCopy.Code := '';
                    InvestProcedureCopy.Description := 'Copy of ' + Rec.Description;

                    if Page.RunModal(Page::"Investigation Procedure Card", InvestProcedureCopy) = Action::OK then begin
                        InvestProcedureCopy.Insert();
                        CurrPage.SetRecord(InvestProcedureCopy);
                    end;
                end;
            }
        }
    }




    var

        PreparationInstructionsEditable: Boolean;
}