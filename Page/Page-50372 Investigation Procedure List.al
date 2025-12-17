page 50372 "Investigation Procedure "
{
    PageType = List;
    ApplicationArea = All;
    UsageCategory = Lists;
    SourceTable = "Investigation Procedure Item";
    CardPageId = "Investigation  Card";
    Caption = 'Investigation Procedures';
    Editable = false;

    layout
    {
        area(Content)
        {
            repeater(Group)
            {
                field(Code; Rec.Code)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the code for the investigation procedure item.';
                }
                field(Description; Rec.Description)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the description of the investigation procedure item.';
                }
                field("Item Type"; Rec."Item Type")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the type of item (Investigation, Procedure, Radiology, Laboratory, Pathology, Other).';
                }
                field("Default Department"; Rec."Default Department")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the default department where this procedure is performed.';
                }
                field("Estimated Duration"; Rec."Estimated Duration")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the estimated duration in minutes for this procedure.';
                }
                field("Standard Cost"; Rec."Standard Cost")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the standard cost for this investigation procedure.';
                }
                field(Active; Rec.Active)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies whether this investigation procedure item is active.';
                }
                field("Preparation Required"; Rec."Preparation Required")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies if preparation is required for this procedure.';
                }
            }
        }
    }

    actions
    {
        area(Processing)
        {
            action(New)
            {
                ApplicationArea = All;
                Caption = 'New';
                Image = New;
                Promoted = true;
                PromotedCategory = New;
                PromotedIsBig = true;
                ToolTip = 'Create a new investigation procedure item.';
                RunObject = Page "Investigation Procedure Card";
                RunPageMode = Create;
            }
        }
        area(Navigation)
        {
            action(OpenCard)
            {
                ApplicationArea = All;
                Caption = 'Open Card';
                Image = Edit;
                Promoted = true;
                PromotedCategory = Process;
                ToolTip = 'Open the card for the selected investigation procedure.';
                RunObject = Page "Investigation Procedure Card";
                RunPageLink = "Item Code" = field(Code);
            }
        }
    }

    views
    {
        view(ActiveOnly)
        {
            Caption = 'Active Only';
            Filters = where(Active = const(true));
        }
        view(Investigations)
        {
            Caption = 'Investigations';
            Filters = where("Item Type" = const(Investigation));
        }
        view(Procedures)
        {
            Caption = 'Procedures';
            Filters = where("Item Type" = const(Procedure));
        }
        view(Radiology)
        {
            Caption = 'Radiology';
            Filters = where("Item Type" = const(Radiology));
        }
        view(Laboratory)
        {
            Caption = 'Laboratory';
            Filters = where("Item Type" = const(Laboratory));
        }
        view(Pathology)
        {
            Caption = 'Pathology';
            Filters = where("Item Type" = const(Pathology));
        }
    }

    trigger OnOpenPage()
    begin
        // SetRange(Active, true);
    end;
}