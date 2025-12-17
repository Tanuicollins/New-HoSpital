page 50306 "Patient Status Part"
{
    PageType = ListPart;
    ApplicationArea = All;
    Caption = 'Patient Status Overview';
    SourceTable = Patient;

    layout
    {
        area(Content)
        {
            repeater(PatientStatus)
            {
                field("No."; Rec."No.")
                {
                    ApplicationArea = All;
                    ToolTip = 'Patient number.';
                }
                field(Name; Rec.Name)
                {
                    ApplicationArea = All;
                    ToolTip = 'Patient name.';
                }
                field(Status; Rec."Patient Status")
                {
                    ApplicationArea = All;
                    ToolTip = 'Patient status.';
                }
                // field(Department; Rec."Current Department")
                // {
                //     ApplicationArea = All;
                //     ToolTip = 'Current department.';
                // }
                // field("Admission Date"; Rec."Admission Date")
                // {
                //     ApplicationArea = All;
                //     ToolTip = 'Admission date.';
                // }
                field("Primary Doctor"; Rec."Primary Doctor ID")
                {
                    ApplicationArea = All;
                    ToolTip = 'Primary doctor.';
                }
            }
        }
    }

    trigger OnOpenPage()
    begin
        // Show active patients
        Rec.SetRange("Patient Status", Rec."Patient Status"::Active);
        // Rec.SetCurrentKey("Admission Date");
        Rec.Ascending(false);
    end;
}
