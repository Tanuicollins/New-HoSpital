pageextension 50401 "Human Resource Ext" extends "Human Resources Setup"
{
    layout
    {
        addlast(Numbering)
        {
            field("Appointment No."; Rec."Appointment No.")
            {
                ApplicationArea = All;
            }
            field("Department Code"; Rec."Department Code")
            {
                ApplicationArea = All;

            }
            field("Patient No."; Rec."Patient No.")
            {
                ApplicationArea = All;

            }
            field("No"; Rec."Patient Name")
            {
                ApplicationArea = All;

            }
            field(training; Rec."Employee Nos.")
            {
                ApplicationArea = All;

            }
            field("Triage No."; Rec."Triage No.")
            {
                ApplicationArea = All;

            }
            field("Visit No."; Rec."Visit No.")
            {
                ApplicationArea = All;

            }
            field("Code"; Rec.Code)
            {
                ApplicationArea = All;

            }
            field("Request No."; Rec."Request No.")
            {
                ApplicationArea = All;

            }
            field("No."; Rec."No.")
            {
                ApplicationArea = All;

            }
            field("Prescription No."; Rec."Prescription No.")
            {
                ApplicationArea = All;

            }
        }
    }
}