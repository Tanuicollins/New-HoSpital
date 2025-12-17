page 50343 "Discharge Card"
{
    PageType = Card;
    ApplicationArea = All;
    UsageCategory = Documents;
    SourceTable = "Admission Header";
    Caption = 'Patient Discharge';
    DelayedInsert = true;

    layout
    {
        area(Content)
        {
            group(General)
            {
                Caption = 'General Information';
                Editable = false;

                field("Admission No."; Rec."Admission No.")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the unique admission number.';
                }
                field("Patient No."; Rec."Patient No.")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the patient number.';
                }
                field("Patient Name"; Rec."Patient Name")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the name of the patient.';
                }
                field("Admission Date"; Rec."Admission Date")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the date of admission.';
                }
                field("Ward Code"; Rec."Ward Code")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the ward code.';
                }
                field("Bed No."; Rec."Bed No.")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the bed number.';
                }
                field("Length of Stay"; Rec."Length of Stay")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the length of stay in days.';
                }
            }

            group(DischargeDetails)
            {
                Caption = 'Discharge Details';

                field("Discharge Date"; Rec."Actual Discharge Date")
                {
                    ApplicationArea = All;
                    Caption = 'Discharge Date';
                    ToolTip = 'Specifies the actual discharge date.';
                    ShowMandatory = true;
                }
                field("Discharge Time"; Rec."Discharge Time")
                {
                    ApplicationArea = All;
                    Caption = 'Discharge Time';
                    ToolTip = 'Specifies the discharge time.';
                }
                field("Discharge Type"; Rec."Discharge Type")
                {
                    ApplicationArea = All;
                    Caption = 'Discharge Type';
                    ToolTip = 'Specifies the type of discharge.';
                    ShowMandatory = true;
                }
                field("Discharge Condition"; Rec."Discharge Condition")
                {
                    ApplicationArea = All;
                    Caption = 'Discharge Condition';
                    ToolTip = 'Specifies the patient condition at discharge.';
                    ShowMandatory = true;
                }
                field("Discharging Physician"; Rec."Discharging Physician")
                {
                    ApplicationArea = All;
                    Caption = 'Discharging Physician';
                    ToolTip = 'Specifies the physician authorizing discharge.';
                    ShowMandatory = true;
                }
                field("Discharge Reason"; Rec."Discharge Reason")
                {
                    ApplicationArea = All;
                    Caption = 'Discharge Reason';
                    ToolTip = 'Specifies the reason for discharge.';
                    MultiLine = true;
                }
            }

            group(MedicalSummary)
            {
                Caption = 'Medical Summary';

                field("Admission Diagnosis"; Rec."Admission Diagnosis")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the admission diagnosis.';
                    MultiLine = true;
                    Editable = false;
                }
                field("Final Diagnosis"; Rec."Final Diagnosis")
                {
                    ApplicationArea = All;
                    Caption = 'Final Diagnosis';
                    ToolTip = 'Specifies the final diagnosis at discharge.';
                    MultiLine = true;
                }
                field("Procedures Performed"; Rec."Procedures Performed")
                {
                    ApplicationArea = All;
                    Caption = 'Procedures Performed';
                    ToolTip = 'Specifies procedures performed during stay.';
                    MultiLine = true;
                }
                field("Treatment Summary"; Rec."Treatment Summary")
                {
                    ApplicationArea = All;
                    Caption = 'Treatment Summary';
                    ToolTip = 'Specifies summary of treatment provided.';
                    MultiLine = true;
                }
                field("Medications on Discharge"; Rec."Medications on Discharge")
                {
                    ApplicationArea = All;
                    Caption = 'Medications on Discharge';
                    ToolTip = 'Specifies medications prescribed at discharge.';
                    MultiLine = true;
                }
                field("Follow-up Instructions"; Rec."Follow-up Instructions")
                {
                    ApplicationArea = All;
                    Caption = 'Follow-up Instructions';
                    ToolTip = 'Specifies follow-up care instructions.';
                    MultiLine = true;
                }
            }

            group(FinancialInformation)
            {
                Caption = 'Financial Information';

                field("Bill Category"; Rec."Bill Category")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the bill category.';
                    Editable = false;
                }
                // field("Insurance Provider"; Rec."Insurance Provider")
                // {
                //     ApplicationArea = All;
                //     ToolTip = 'Specifies the insurance provider.';
                //     Editable = false;
                // }
                // field("Authorization No."; Rec."Authorization No.")
                // {
                //     ApplicationArea = All;
                //     ToolTip = 'Specifies the authorization number.';
                //     Editable = false;
                // }
                field("Estimated Bill Amount"; Rec."Estimated Bill Amount")
                {
                    ApplicationArea = All;
                    Caption = 'Estimated Bill Amount';
                    ToolTip = 'Specifies the estimated bill amount.';
                    Editable = false;
                }
            }

            group(Clearance)
            {
                Caption = 'Department Clearance';

                field("Pharmacy Clearance"; Rec."Pharmacy Clearance")
                {
                    ApplicationArea = All;
                    Caption = 'Pharmacy Clearance';
                    ToolTip = 'Indicates pharmacy department clearance.';
                }
                field("Lab Clearance"; Rec."Lab Clearance")
                {
                    ApplicationArea = All;
                    Caption = 'Laboratory Clearance';
                    ToolTip = 'Indicates laboratory department clearance.';
                }
                field("Radiology Clearance"; Rec."Radiology Clearance")
                {
                    ApplicationArea = All;
                    Caption = 'Radiology Clearance';
                    ToolTip = 'Indicates radiology department clearance.';
                }
                field("Billing Clearance"; Rec."Billing Clearance")
                {
                    ApplicationArea = All;
                    Caption = 'Billing Clearance';
                    ToolTip = 'Indicates billing department clearance.';
                }
                field("All Clearances Obtained"; Rec."All Clearances Obtained")
                {
                    ApplicationArea = All;
                    Caption = 'All Clearances Obtained';
                    ToolTip = 'Indicates all department clearances obtained.';
                    Editable = false;
                }
            }
        }

        area(FactBoxes)
        {
            // part(PatientDetails; "Patient Details FactBox")
            // {
            //     ApplicationArea = All;
            //     SubPageLink = "No." = field("Patient No.");
            // }
            // part(DischargeInstructions; "Discharge Instructions FactBox")
            // {
            //     ApplicationArea = All;
            //     SubPageLink = "Admission No." = field("Admission No.");
            // }
        }
    }

    actions
    {
        area(Processing)
        {
            action("Calculate Length of Stay")
            {
                ApplicationArea = All;
                Caption = 'Calculate Length of Stay';
                Image = Calculate;
                Promoted = true;
                PromotedCategory = Process;
                ToolTip = 'Calculate the length of stay.';

                trigger OnAction()
                begin
                    CalculateLengthOfStay();
                end;
            }

            action("Check Department Clearances")
            {
                ApplicationArea = All;
                Caption = 'Check Department Clearances';
                Image = Check;
                Promoted = true;
                PromotedCategory = Process;
                ToolTip = 'Check all department clearances.';

                trigger OnAction()
                begin
                    CheckDepartmentClearances();
                end;
            }

            action("Initiate Discharge")
            {
                ApplicationArea = All;
                Caption = 'Initiate Discharge';
                Image = Exit;
                Promoted = true;
                PromotedCategory = Process;
                PromotedIsBig = true;
                ToolTip = 'Initiate the discharge process.';

                trigger OnAction()
                begin
                    if Confirm('Initiate discharge process for patient %1?', true, Rec."Patient Name") then begin
                        InitiateDischarge();
                    end;
                end;
            }

            action("Complete Discharge")
            {
                ApplicationArea = All;
                Caption = 'Complete Discharge';
                Image = Complete;
                Promoted = true;
                PromotedCategory = Process;
                ToolTip = 'Complete the discharge process.';
                Enabled = Rec."All Clearances Obtained";

                trigger OnAction()
                begin
                    if Confirm('Complete discharge for patient %1?', true, Rec."Patient Name") then begin
                        // CompleteDischarge();
                    end;
                end;
            }

            action("Generate Discharge Summary")
            {
                ApplicationArea = All;
                Caption = 'Generate Discharge Summary';
                Image = Report;
                Promoted = true;
                PromotedCategory = Report;
                ToolTip = 'Generate discharge summary report.';

                trigger OnAction()
                begin
                    // Report.Run(Report::"Discharge Summary", true, false, Rec);
                end;
            }

            action("Print Discharge Form")
            {
                ApplicationArea = All;
                Caption = 'Print Discharge Form';
                Image = Print;
                Promoted = true;
                PromotedCategory = Report;
                ToolTip = 'Print discharge form and documents.';

                trigger OnAction()
                begin
                    // Report.Run(Report::"Discharge Form", true, false, Rec);
                end;
            }
        }

        area(Navigation)
        {
            action("Patient Chart")
            {
                ApplicationArea = All;
                Caption = 'Patient Chart';
                Image = Customer;
                Promoted = true;
                PromotedCategory = Process;
                ToolTip = 'Open patient medical record.';

                trigger OnAction()
                var
                    Patient: Record Patient;
                begin
                    if Patient.Get(Rec."Patient No.") then
                        Page.Run(Page::"Patient Card", Patient)
                    else
                        Error('Patient record not found.');
                end;
            }

            action("Admission Details")
            {
                ApplicationArea = All;
                Caption = 'Admission Details';
                Image = Document;
                Promoted = true;
                PromotedCategory = Process;
                ToolTip = 'View original admission details.';
                RunObject = page "Admission Card";
                RunPageLink = "Admission No." = field("Admission No.");
            }
        }
    }

    trigger OnAfterGetRecord()
    begin
        CalculateLengthOfStay();
        UpdateClearanceStatus();
    end;

    trigger OnAfterGetCurrRecord()
    begin
        CalculateLengthOfStay();
        UpdateClearanceStatus();
    end;

    trigger OnNewRecord(BelowxRec: Boolean)
    begin
        Rec."Actual Discharge Date" := Today();
        Rec."Discharge Time" := Time();
    end;

    local procedure CalculateLengthOfStay()
    begin
        if Rec."Admission Date" <> 0D then begin
            if Rec."Actual Discharge Date" <> 0D then
                Rec."Length of Stay" := Rec."Actual Discharge Date" - Rec."Admission Date"
            else
                Rec."Length of Stay" := Today() - Rec."Admission Date";
        end;
    end;

    local procedure UpdateClearanceStatus()
    begin
        Rec."All Clearances Obtained" := Rec."Pharmacy Clearance" and
                                        Rec."Lab Clearance" and
                                        Rec."Radiology Clearance" and
                                        Rec."Billing Clearance";
    end;

    local procedure CheckDepartmentClearances()
    begin
        UpdateClearanceStatus();

        if Rec."All Clearances Obtained" then
            Message('All department clearances have been obtained.')
        else
            Message('Some department clearances are still pending.');
    end;

    local procedure InitiateDischarge()
    begin
        if Rec."Actual Discharge Date" = 0D then begin
            Message('Please specify discharge date first.');
            exit;
        end;

        // if Rec."Discharge Type" = Rec."Discharge Type"::" " then begin
        //     Message('Please specify discharge type.');
        //     exit;
        // end;

        // if Rec."Discharge Condition" = Rec."Discharge Condition"::" " then begin
        //     Message('Please specify discharge condition.');
        //     exit;
        // end;

        Rec."Discharge Status" := Rec."Discharge Status"::"Pending Discharge";
        Rec.Modify(true);
        Message('Discharge process initiated for patient %1.', Rec."Patient Name");
    end;

    // local procedure CompleteDischarge()
    // var
    //     BedMaster: Record "Bed Master";
    // begin
    //     // Update admission record
    //     Rec.Status := Rec.Status::Discharged;
    //     Rec."Discharge Status" := Rec."Discharge Status"::Discharged;
    //     Rec."Discharged By" := UserId;
    //     Rec.Modify(true);

    //     // Free up the bed
    //     if BedMaster.Get(Rec."Ward Code", Rec."Bed No.") then begin
    //         BedMaster.Status := BedMaster.Status::Available;
    //         BedMaster.Modify(true);
    //     end;

    //     Message('Patient %1 has been discharged successfully.', Rec."Patient Name");
    //     CurrPage.Close();
    // end;

    procedure SetAdmissionNo(AdmissionNo: Code[20])
    begin
        Rec.Get(AdmissionNo);
        CurrPage.Update(true);
    end;
}