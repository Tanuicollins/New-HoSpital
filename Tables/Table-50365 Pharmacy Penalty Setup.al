table 50365 "Pharmacy Penalty Setup"
{
    DataClassification = CustomerContent;
    Caption = 'Pharmacy Penalty Setup';

    fields
    {
        field(1; "Primary Key"; Code[10])
        {
            DataClassification = SystemMetadata;
            Caption = 'Primary Key';
        }
        field(2; "Grace Days"; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'Grace Days';
            MinValue = 0;
            MaxValue = 365;
        }
        field(3; "Penalty Type"; Option)
        {
            DataClassification = CustomerContent;
            Caption = 'Penalty Type';
            OptionMembers = "Flat Amount","Percentage",Flat;
            OptionCaption = 'Flat Amount,Percentage';
        }
        field(4; Amount; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Amount';
            DecimalPlaces = 0 : 5;
            MinValue = 0;

            trigger OnValidate()
            begin
                if "Penalty Type" = "Penalty Type"::Percentage then begin
                    if Amount > 100 then
                        Error('Percentage amount cannot exceed 100%.');
                    if Amount < 0 then
                        Error('Percentage amount cannot be negative.');
                end;
            end;
        }
        field(5; "Minimum Penalty Amount"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Minimum Penalty Amount';
            DecimalPlaces = 0 : 5;
            MinValue = 0;
        }
        field(6; "Maximum Penalty Amount"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Maximum Penalty Amount';
            DecimalPlaces = 0 : 5;
            MinValue = 0;
        }
        field(7; "Apply Penalty On"; Option)
        {
            DataClassification = CustomerContent;
            Caption = 'Apply Penalty On';
            OptionMembers = "Due Date","Posting Date","Invoice Date";
            OptionCaption = 'Due Date,Posting Date,Invoice Date';
        }
        field(8; "Penalty Calculation Method"; Option)
        {
            DataClassification = CustomerContent;
            Caption = 'Penalty Calculation Method';
            OptionMembers = "Simple","Compound";
            OptionCaption = 'Simple,Compound';
        }
        field(9; "Compound Frequency"; Option)
        {
            DataClassification = CustomerContent;
            Caption = 'Compound Frequency';
            OptionMembers = "Daily","Weekly","Monthly";
            OptionCaption = 'Daily,Weekly,Monthly';
        }
        field(10; "Active"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Active';
        }
        field(11; "Penalty G/L Account"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Penalty G/L Account';
            TableRelation = "G/L Account" where("Account Type" = const(Posting),
                                                "Direct Posting" = const(true));
        }
        field(12; "Auto Apply Penalties"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Auto Apply Penalties';
        }
        field(13; "Run Penalty Batch Every"; DateFormula)
        {
            DataClassification = CustomerContent;
            Caption = 'Run Penalty Batch Every';
        }
        field(14; "Last Penalty Run Date"; Date)
        {
            DataClassification = CustomerContent;
            Caption = 'Last Penalty Run Date';
            Editable = false;
        }
    }

    keys
    {
        key(PK; "Primary Key")
        {
            Clustered = true;
        }
    }

    trigger OnInsert()
    begin
        "Primary Key" := 'DEFAULT';
        "Active" := true;
        "Grace Days" := 7; // Default 7 days grace period
        "Penalty Type" := "Penalty Type"::"Percentage"; // Default to percentage
        Amount := 5; // Default 5% penalty
        "Apply Penalty On" := "Apply Penalty On"::"Due Date";
        "Penalty Calculation Method" := "Penalty Calculation Method"::Simple;
        "Auto Apply Penalties" := true;
    end;

    procedure GetSetup()
    begin
        if Get() then
            exit;

        Init();
        Insert();
    end;

    procedure CalculatePenalty(OutstandingAmount: Decimal; DaysOverdue: Integer): Decimal
    var
        CalculatedPenalty: Decimal;
    begin
        if not "Active" then
            exit(0);

        if DaysOverdue <= "Grace Days" then
            exit(0);

        case "Penalty Type" of
            "Penalty Type"::"Flat Amount":
                CalculatedPenalty := Amount;
            "Penalty Type"::"Percentage":
                CalculatedPenalty := (OutstandingAmount * Amount) / 100;
        end;

        // Apply minimum penalty amount
        if ("Minimum Penalty Amount" > 0) and (CalculatedPenalty < "Minimum Penalty Amount") then
            CalculatedPenalty := "Minimum Penalty Amount";

        // Apply maximum penalty amount
        if ("Maximum Penalty Amount" > 0) and (CalculatedPenalty > "Maximum Penalty Amount") then
            CalculatedPenalty := "Maximum Penalty Amount";

        // Handle compound interest if applicable
        if ("Penalty Calculation Method" = "Penalty Calculation Method"::Compound) and (DaysOverdue > "Grace Days") then
            CalculatedPenalty := CalculateCompoundPenalty(OutstandingAmount, DaysOverdue - "Grace Days");

        exit(CalculatedPenalty);
    end;

    local procedure CalculateCompoundPenalty(OutstandingAmount: Decimal; EffectiveDaysOverdue: Integer): Decimal
    var
        Periods: Integer;
    begin
        case "Compound Frequency" of
            "Compound Frequency"::Daily:
                Periods := EffectiveDaysOverdue;
            "Compound Frequency"::Weekly:
                Periods := EffectiveDaysOverdue div 7;
            "Compound Frequency"::Monthly:
                Periods := EffectiveDaysOverdue div 30;
            else
                Periods := 1;
        end;

        if Periods < 1 then
            Periods := 1;

        exit(OutstandingAmount * (Power((1 + (Amount / 100)), Periods) - 1));
    end;
}