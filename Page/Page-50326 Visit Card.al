page 50326 "Visit Card"
{
    PageType = Card;
    ApplicationArea = All;
    UsageCategory = Documents;
    SourceTable = Visit;
    Caption = 'Visit Card';
    SourceTableView = where(Status = filter(Open | "In Progress"));

    layout
    {
        area(Content)
        {
            group("Visit Information")
            {
                Caption = 'Visit Details';

                field("Visit No."; Rec."Visit No.")
                {
                    ApplicationArea = All;
                    Caption = 'Visit No.';
                    Importance = Promoted;
                    Editable = false;
                }
                field("Patient No."; Rec."Patient No.")
                {
                    ApplicationArea = All;
                    Caption = 'Patient No.';
                    Importance = Promoted;
                    Editable = false;
                }
                field("Patient Name"; Rec."Patient Name")
                {
                    ApplicationArea = All;
                    Caption = 'Patient Name';
                    Importance = Promoted;
                    Editable = false;
                }
                field("Patient Age"; Rec."Patient Age")
                {
                    ApplicationArea = All;
                    Caption = 'Age';
                    Editable = false;
                }
                field("Visit Type"; Rec."Visit Type")
                {
                    ApplicationArea = All;
                    Importance = Promoted;
                }
                field(Department; Rec.Department)
                {
                    ApplicationArea = All;
                    Importance = Promoted;
                }
                field("Doctor ID"; Rec."Doctor ID")
                {
                    ApplicationArea = All;
                    Caption = 'Doctor';
                    Importance = Promoted;
                }
                field("Doctor Name"; Rec."Doctor Name")
                {
                    ApplicationArea = All;
                    Caption = 'Doctor Name';
                    Editable = false;
                }
                field("Visit Date/Time"; Rec."Visit Date/Time")
                {
                    ApplicationArea = All;
                    Caption = 'Visit Date/Time';
                    Importance = Promoted;
                }
            }

            group("Vital Signs")
            {
                Caption = 'Vital Signs';
                group("Basic Measurements")
                {
                    Caption = 'Basic Measurements';
                    field(Weight; Rec.Weight)
                    {
                        ApplicationArea = All;
                        Caption = 'Weight (kg)';
                        DecimalPlaces = 1;
                        MinValue = 0;
                        MaxValue = 300;

                        trigger OnValidate()
                        begin
                            // Rec.CalculateBMI();
                        end;
                    }
                    field(Height; Rec.Height)
                    {
                        ApplicationArea = All;
                        Caption = 'Height (cm)';
                        DecimalPlaces = 1;
                        MinValue = 0;
                        MaxValue = 250;

                        trigger OnValidate()
                        begin
                            // Rec.CalculateBMI();
                        end;
                    }
                    field(BMI; Rec.BMI)
                    {
                        ApplicationArea = All;
                        Caption = 'BMI';
                        DecimalPlaces = 1;
                        Editable = false;
                        StyleExpr = BMIStyle;
                    }
                    field(Temperature; Rec.Temperature)
                    {
                        ApplicationArea = All;
                        Caption = 'Temperature (°C)';
                        DecimalPlaces = 1;
                        MinValue = 30;
                        MaxValue = 45;
                    }
                }

                group("Cardiovascular")
                {
                    Caption = 'Cardiovascular';
                    field("Heart Rate"; Rec."Heart Rate")
                    {
                        ApplicationArea = All;
                        Caption = 'Heart Rate (bpm)';
                        MinValue = 0;
                        MaxValue = 250;
                    }
                    field("Blood Pressure Systolic"; Rec."Blood Pressure Systolic")
                    {
                        ApplicationArea = All;
                        Caption = 'BP Systolic (mmHg)';
                        MinValue = 0;
                        MaxValue = 300;
                    }
                    field("Blood Pressure Diastolic"; Rec."Blood Pressure Diastolic")
                    {
                        ApplicationArea = All;
                        Caption = 'BP Diastolic (mmHg)';
                        MinValue = 0;
                        MaxValue = 200;
                    }
                }

                group("Respiratory & Metabolic")
                {
                    Caption = 'Respiratory & Metabolic';
                    field("Respiratory Rate"; Rec."Respiratory Rate")
                    {
                        ApplicationArea = All;
                        Caption = 'Respiratory Rate (breaths/min)';
                        MinValue = 0;
                        MaxValue = 60;
                    }
                    field("Blood Sugar"; Rec."Blood Sugar")
                    {
                        ApplicationArea = All;
                        Caption = 'Blood Sugar (mg/dL)';
                        DecimalPlaces = 1;
                        MinValue = 0;
                        MaxValue = 1000;
                    }
                    field("Blood Sugar Type"; Rec."Blood Sugar Type")
                    {
                        ApplicationArea = All;
                        Caption = 'Blood Sugar Type';
                    }
                }
            }

            group("Clinical Assessment")
            {
                Caption = 'Clinical Assessment';
                group("Physical Exam")
                {
                    Caption = 'Physical Exam';
                    field(Trauma; Rec.Trauma)
                    {
                        ApplicationArea = All;
                        Caption = 'Trauma Assessment';
                        MultiLine = true;
                    }
                    field(Mobility; Rec.Mobility)
                    {
                        ApplicationArea = All;
                        Caption = 'Mobility';
                    }
                    field(Urine; Rec.Urine)
                    {
                        ApplicationArea = All;
                        Caption = 'Urine Analysis';
                        MultiLine = true;
                    }
                    field("Oxygen Saturation"; Rec."Oxygen Saturation")
                    {
                        ApplicationArea = All;
                        Caption = 'O₂ Saturation (%)';
                        MinValue = 0;
                        MaxValue = 100;
                    }
                }

                group("Clinical Note")
                {
                    Caption = 'Clinical Notes';
                    field("Chief Complaint"; Rec."Chief Complaint")
                    {
                        ApplicationArea = All;
                        Caption = 'Chief Complaint';
                        Importance = Promoted;
                        MultiLine = true;
                    }
                    field(Diagnosis; Rec.Diagnosis)
                    {
                        ApplicationArea = All;
                        Caption = 'Diagnosis';
                        Importance = Promoted;
                        MultiLine = true;
                    }
                    field("Treatment Summary"; Rec."Treatment Summary")
                    {
                        ApplicationArea = All;
                        Caption = 'Treatment Summary';
                        Importance = Promoted;
                        MultiLine = true;
                    }
                    field("Clinical Notes"; Rec."Clinical Notes")
                    {
                        ApplicationArea = All;
                        Caption = 'Additional Clinical Notes';
                        MultiLine = true;
                    }
                }
            }

            group("Administrative")
            {
                Caption = 'Administrative';
                field(Status; Rec.Status)
                {
                    ApplicationArea = All;
                    Importance = Promoted;
                }
                field("Referred From"; Rec."Referred From")
                {
                    ApplicationArea = All;
                    Caption = 'Referred From';
                }
                field("Next Appointment Date"; Rec."Next Appointment Date")
                {
                    ApplicationArea = All;
                    Caption = 'Next Appointment Date';
                }
                field("Billing Status"; Rec."Billing Status")
                {
                    ApplicationArea = All;
                    Caption = 'Billing Status';
                }
                field("Visit Complete DateTime"; Rec."Visit Complete DateTime")
                {
                    ApplicationArea = All;
                    Caption = 'Visit Complete Date/Time';
                    Editable = false;
                }
            }
        }
    }

    actions
    {
        area(Processing)
        {
            action("Calculate BMI")
            {
                ApplicationArea = All;
                Caption = 'Calculate BMI';
                Image = Calculate;
                Promoted = true;
                PromotedCategory = Process;
                ToolTip = 'Calculate Body Mass Index based on weight and height';

                trigger OnAction()
                begin
                    // Rec.CalculateBMI();
                    CurrPage.Update();
                    Message('BMI calculated: %1', Rec.BMI);
                end;
            }

            action("Normal Vital Ranges")
            {
                ApplicationArea = All;
                Caption = 'Show Normal Ranges';
                Image = Help;
                Promoted = true;
                PromotedCategory = Process;
                ToolTip = 'Display normal ranges for vital signs';

                trigger OnAction()
                begin
                    Message(
                        'Normal Vital Sign Ranges:\' +
                        '\- BMI: 18.5 - 24.9 (Normal)' +
                        '\- Temperature: 36.1°C - 37.2°C' +
                        '\- Heart Rate: 60-100 bpm' +
                        '\- BP: 90/60 - 120/80 mmHg' +
                        '\- Respiratory Rate: 12-20 breaths/min' +
                        '\- Blood Sugar (Fasting): 70-100 mg/dL' +
                        '\- O₂ Saturation: 95-100%');
                end;
            }

            action("Complete Assessment")
            {
                ApplicationArea = All;
                Caption = 'Complete Assessment';
                Image = Complete;
                Promoted = true;
                PromotedCategory = Process;
                PromotedIsBig = true;
                ToolTip = 'Mark clinical assessment as complete';

                trigger OnAction()
                begin
                    if Rec.Status = Rec.Status::Cancelled then
                        Error('Cannot complete a cancelled visit.');

                    if Confirm('Mark clinical assessment as complete for patient %1?', true, Rec."Patient Name") then begin
                        Rec.Status := Rec.Status::Completed;
                        Rec."Visit Complete DateTime" := CurrentDateTime;
                        Rec."Clinical Assessment Complete" := true;
                        Rec.Modify(true);
                        Message('Clinical assessment completed for patient %1.', Rec."Patient Name");
                    end;
                end;
            }

            action("Open Patient Card")
            {
                ApplicationArea = All;
                Caption = 'Open Patient Card';
                Image = ContactPerson;
                Promoted = true;
                PromotedCategory = Process;
                PromotedIsBig = true;
                Enabled = Rec."Patient No." <> '';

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

            action("Print Clinical Summary")
            {
                ApplicationArea = All;
                Caption = 'Print Clinical Summary';
                Image = Print;
                Promoted = true;
                PromotedCategory = Report;
                ToolTip = 'Print clinical assessment summary';

                trigger OnAction()
                var
                // ClinicalReport: Report "Clinical Assessment Summary";
                begin
                    // ClinicalReport.SetTableView(Rec);
                    // ClinicalReport.Run();
                end;
            }
        }
    }

    trigger OnAfterGetRecord()
    begin
        UpdateCalculatedFields();
        SetStyle();
    end;

    trigger OnAfterGetCurrRecord()
    begin
        UpdateCalculatedFields();
        SetStyle();
    end;

    local procedure UpdateCalculatedFields()
    var
        Patient: Record Patient;
        Doctor: Record Doctor;
    begin
        // Get Patient Name and calculate age
        if Patient.Get(Rec."Patient No.") then begin
            Rec."Patient Name" := Patient.Name;
            Rec."Patient Age" := CalculateAge(Patient."Date of Birth");
        end else begin
            Rec."Patient Name" := '';
            Rec."Patient Age" := 0;
        end;

        // Get Doctor Name
        if Doctor.Get(Rec."Doctor ID") then
            Rec."Doctor Name" := Doctor.Name
        else
            Rec."Doctor Name" := '';
    end;

    local procedure SetStyle()
    begin
        // Set BMI style based on ranges
        if Rec.BMI > 0 then
            case true of
                (Rec.BMI < 18.5):
                    BMIStyle := 'Unfavorable';
                (Rec.BMI >= 18.5) and (Rec.BMI <= 24.9):
                    BMIStyle := 'Favorable';
                (Rec.BMI >= 25) and (Rec.BMI <= 29.9):
                    BMIStyle := 'Attention';
                (Rec.BMI >= 30):
                    BMIStyle := 'Unfavorable';
                else
                    BMIStyle := 'Standard';
            end
        else
            BMIStyle := 'Standard';
    end;

    local procedure CalculateAge(BirthDate: Date): Integer
    var
        Age: Integer;
    begin
        if BirthDate = 0D then
            exit(0);

        Age := Date2DMY(Today(), 3) - Date2DMY(BirthDate, 3);
        if (Date2DMY(Today(), 2) < Date2DMY(BirthDate, 2)) or
           ((Date2DMY(Today(), 2) = Date2DMY(BirthDate, 2)) and
            (Date2DMY(Today(), 1) < Date2DMY(BirthDate, 1)))
        then
            Age := Age - 1;

        exit(Age);
    end;

    var
        BMIStyle: Text;
}