page 50307 "Hospital Quick Actions"
{
    PageType = CardPart;
    ApplicationArea = All;
    Caption = 'Quick Actions';

    layout
    {
        area(Content)
        {
            cuegroup(QuickActionsGrid)
            {


                group(EmergencyActions)
                {
                    Caption = 'Emergency';
                    field(EmergencyTriageAction; 'Emergency Triage')
                    {
                        ApplicationArea = All;
                        Caption = 'Emergency Triage';
                        ToolTip = 'Perform emergency triage';
                        DrillDown = true;

                        trigger OnDrillDown()
                        begin
                            // Page.Run(Page::"Emergency Triage List");
                        end;
                    }
                    field(EmergencyAdmissionAction; 'Emergency Admission')
                    {
                        ApplicationArea = All;
                        Caption = 'Emergency Admission';
                        ToolTip = 'Create emergency admission';
                        DrillDown = true;

                        trigger OnDrillDown()
                        begin
                            // Page.Run(Page::"Emergency Admission Card");
                        end;
                    }
                }

                group(PatientActions)
                {
                    Caption = 'Patient Management';
                    field(QuickRegistration; 'Quick Registration')
                    {
                        ApplicationArea = All;
                        Caption = 'Quick Registration';
                        ToolTip = 'Quick patient registration';
                        DrillDown = true;

                        trigger OnDrillDown()
                        begin
                            // Page.Run(Page::"Quick Registration Card");
                        end;
                    }
                    field(AdmitPatient; 'Admit Patient')
                    {
                        ApplicationArea = All;
                        Caption = 'Admit Patient';
                        ToolTip = 'Admit patient to hospital';
                        DrillDown = true;

                        trigger OnDrillDown()
                        begin
                            // Page.Run(Page::"Admission Card");
                        end;
                    }
                }

                group(LabActions)
                {
                    Caption = 'Laboratory';
                    field(RequestLabTest; 'Request Lab Test')
                    {
                        ApplicationArea = All;
                        Caption = 'Request Lab Test';
                        ToolTip = 'Request laboratory test';
                        DrillDown = true;

                        trigger OnDrillDown()
                        begin
                            // Page.Run(Page::"Lab Test Request Card");
                        end;
                    }
                    field(EnterResults; 'Enter Results')
                    {
                        ApplicationArea = All;
                        Caption = 'Enter Results';
                        ToolTip = 'Enter laboratory results';
                        DrillDown = true;

                        trigger OnDrillDown()
                        begin
                            // Page.Run(Page::"Result Entry List");
                        end;
                    }
                }
            }
        }
    }
}