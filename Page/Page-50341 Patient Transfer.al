page 50341 "Patient Transfer"
{
    PageType = Card;
    ApplicationArea = All;

    Caption = 'Patient Transfer';
    UsageCategory = Tasks;

    layout
    {
        area(Content)
        {
            group(CurrentAdmission)
            {
                Caption = 'Current Admission Details';
                Editable = false;

                field(CurrentAdmissionNo; CurrentAdmissionNo)
                {
                    ApplicationArea = All;
                    Caption = 'Admission No.';
                    ToolTip = 'Specifies the current admission number.';
                }
                field(CurrentPatientNo; CurrentPatientNo)
                {
                    ApplicationArea = All;
                    Caption = 'Patient No.';
                    ToolTip = 'Specifies the patient number.';
                }
                field(CurrentPatientName; CurrentPatientName)
                {
                    ApplicationArea = All;
                    Caption = 'Patient Name';
                    ToolTip = 'Specifies the patient name.';
                }
                field(CurrentWard; CurrentWard)
                {
                    ApplicationArea = All;
                    Caption = 'Current Ward';
                    ToolTip = 'Specifies the current ward.';
                }
                field(CurrentBedNo; CurrentBedNo)
                {
                    ApplicationArea = All;
                    Caption = 'Current Bed No.';
                    ToolTip = 'Specifies the current bed number.';
                }
                field(CurrentBedCategory; CurrentBedCategory)
                {
                    ApplicationArea = All;
                    Caption = 'Current Bed Category';
                    ToolTip = 'Specifies the current bed category.';
                }
                field(CurrentFloor; CurrentFloor)
                {
                    ApplicationArea = All;
                    Caption = 'Current Floor';
                    ToolTip = 'Specifies the current floor.';
                }
            }

            group(TransferDetails)
            {
                Caption = 'Transfer Details';

                field("Transfer Date"; TransferDate)
                {
                    ApplicationArea = All;
                    Caption = 'Transfer Date';
                    ToolTip = 'Specifies the transfer date.';
                    ShowMandatory = true;
                }
                field("Transfer Time"; TransferTime)
                {
                    ApplicationArea = All;
                    Caption = 'Transfer Time';
                    ToolTip = 'Specifies the transfer time.';
                }
                field("Transfer Reason"; TransferReason)
                {
                    ApplicationArea = All;
                    Caption = 'Transfer Reason';
                    ToolTip = 'Specifies the reason for transfer.';
                    MultiLine = true;
                }
                field("Transferring Physician"; TransferringPhysician)
                {
                    ApplicationArea = All;
                    Caption = 'Transferring Physician';
                    ToolTip = 'Specifies the physician authorizing the transfer.';
                }
            }

            group(NewLocation)
            {
                Caption = 'New Location Details';

                field("New Ward Code"; NewWardCode)
                {
                    ApplicationArea = All;
                    Caption = 'Ward Code';
                    ToolTip = 'Specifies the new ward code.';
                    ShowMandatory = true;
                    // TableRelation = Ward."Ward Code";

                    // trigger OnValidate()
                    // begin
                    //     UpdateWardDetails();
                    // end;
                }
                field("New Ward Description"; NewWardDescription)
                {
                    ApplicationArea = All;
                    Caption = 'Ward Description';
                    ToolTip = 'Specifies the new ward description.';
                    Editable = false;
                }
                field("New Bed Category"; NewBedCategory)
                {
                    ApplicationArea = All;
                    Caption = 'Bed Category';
                    ToolTip = 'Specifies the new bed category.';
                    ShowMandatory = true;
                }
                field("New Bed No."; NewBedNo)
                {
                    ApplicationArea = All;
                    Caption = 'Bed No.';
                    ToolTip = 'Specifies the new bed number.';
                    ShowMandatory = true;
                    // TableRelation = "Bed Master"."Bed No." where("Ward Code" = field("New Ward Code"));

                    // trigger OnLookup(var Text: Text): Boolean
                    // var
                    //     BedMaster: Record "bed m;
                    //     BedList: Page "Bed Availability List";
                    // begin
                    //     BedMaster.Reset();
                    //     BedMaster.SetRange("Ward Code", NewWardCode);
                    //     BedMaster.SetRange(Status, BedMaster.Status::Available);
                    //     if BedMaster.FindSet() then begin
                    //         BedList.SetTableView(BedMaster);
                    //         BedList.LookupMode := true;
                    //         if BedList.RunModal() = Action::LookupOK then begin
                    //             BedList.GetRecord(BedMaster);
                    //             NewBedNo := BedMaster."Bed No.";
                    //             NewBedCategory := BedMaster."Bed Type";
                    //             UpdateBedDetails();
                    //         end;
                    //     end else begin
                    //         Message('No available beds found in the selected ward.');
                    //     end;
                    // end;
                }
                field("New Floor"; NewFloor)
                {
                    ApplicationArea = All;
                    Caption = 'Floor';
                    ToolTip = 'Specifies the new floor.';
                    Editable = false;
                }
                field("New Room No."; NewRoomNo)
                {
                    ApplicationArea = All;
                    Caption = 'Room No.';
                    ToolTip = 'Specifies the new room number.';
                }
            }

            group(BillingInformation)
            {
                Caption = 'Billing Information';

                field("Billing Category"; BillingCategory)
                {
                    ApplicationArea = All;
                    Caption = 'Billing Category';
                    ToolTip = 'Specifies the billing category for the transfer.';
                }
                field("Transfer Charges"; TransferCharges)
                {
                    ApplicationArea = All;
                    Caption = 'Transfer Charges';
                    ToolTip = 'Specifies any charges associated with the transfer.';
                    DecimalPlaces = 2 : 2;
                }
                field("Insurance Coverage"; InsuranceCoverage)
                {
                    ApplicationArea = All;
                    Caption = 'Insurance Coverage';
                    ToolTip = 'Specifies if transfer charges are covered by insurance.';
                }
                field("Authorization Required"; AuthorizationRequired)
                {
                    ApplicationArea = All;
                    Caption = 'Authorization Required';
                    ToolTip = 'Specifies if insurance authorization is required.';
                }
                field("Authorization No."; AuthorizationNo)
                {
                    ApplicationArea = All;
                    Caption = 'Authorization No.';
                    ToolTip = 'Specifies the authorization number if required.';
                }
            }

            group(ClinicalInformation)
            {
                Caption = 'Clinical Information';

                field("Clinical Condition"; ClinicalCondition)
                {
                    ApplicationArea = All;
                    Caption = 'Clinical Condition';
                    ToolTip = 'Specifies the patient clinical condition at time of transfer.';
                }
                field("Vital Signs Stable"; VitalSignsStable)
                {
                    ApplicationArea = All;
                    Caption = 'Vital Signs Stable';
                    ToolTip = 'Indicates if vital signs are stable for transfer.';
                }
                field("Nursing Notes"; NursingNotes)
                {
                    ApplicationArea = All;
                    Caption = 'Nursing Notes';
                    ToolTip = 'Specifies nursing notes regarding the transfer.';
                    MultiLine = true;
                }
                field("Physician Notes"; PhysicianNotes)
                {
                    ApplicationArea = All;
                    Caption = 'Physician Notes';
                    ToolTip = 'Specifies physician notes regarding the transfer.';
                    MultiLine = true;
                }
            }
        }
    }

    actions
    {
        area(Processing)
        {
            action("Check Bed Availability")
            {
                ApplicationArea = All;
                Caption = 'Check Bed Availability';
                Image = Check;
                Promoted = true;
                PromotedCategory = Process;
                ToolTip = 'Check availability of selected bed.';

                trigger OnAction()
                begin
                    // CheckBedAvailability();
                end;
            }

            action("Calculate Charges")
            {
                ApplicationArea = All;
                Caption = 'Calculate Charges';
                Image = Calculate;
                Promoted = true;
                PromotedCategory = Process;
                ToolTip = 'Calculate transfer charges.';

                trigger OnAction()
                begin
                    // CalculateTransferCharges();
                end;
            }

            action("Process Transfer")
            {
                ApplicationArea = All;
                Caption = 'Process Transfer';
                Image = Transfer;
                Promoted = true;
                PromotedCategory = Process;
                PromotedIsBig = true;
                ToolTip = 'Process the patient transfer.';

                trigger OnAction()
                begin
                    if Confirm('Process transfer for patient %1?', true, CurrentPatientName) then begin
                        // ProcessPatientTransfer();
                    end;
                end;
            }

            action("Print Transfer Form")
            {
                ApplicationArea = All;
                Caption = 'Print Transfer Form';
                Image = Print;
                Promoted = true;
                PromotedCategory = Report;
                ToolTip = 'Print patient transfer form.';

                trigger OnAction()
                begin
                    // PrintTransferForm();
                end;
            }

            action("Cancel")
            {
                ApplicationArea = All;
                Caption = 'Cancel';
                Image = Cancel;
                Promoted = true;
                PromotedCategory = Process;
                ToolTip = 'Cancel the transfer process.';

                trigger OnAction()
                begin
                    CurrPage.Close();
                end;
            }
        }

        area(Navigation)
        {
            action("View Patient Chart")
            {
                ApplicationArea = All;
                Caption = 'View Patient Chart';
                Image = Customer;
                Promoted = true;
                PromotedCategory = Process;
                ToolTip = 'Open patient medical record.';

                trigger OnAction()
                var
                    Patient: Record Patient;
                begin
                    if Patient.Get(CurrentPatientNo) then
                        Page.Run(Page::"Patient Card", Patient)
                    else
                        Error('Patient record not found.');
                end;
            }

            action("View Ward Details")
            {
                ApplicationArea = All;
                Caption = 'View Ward Details';
                Image = Warehouse;
                Promoted = true;
                PromotedCategory = Process;
                ToolTip = 'View details of selected ward.';
                Enabled = NewWardCode <> '';

                // trigger OnAction()
                // var
                //     Ward: Record Ward;
                // begin
                //     if Ward.Get(NewWardCode) then
                //         Page.Run(Page::"Ward Card", Ward)
                //     else
                //         Error('Ward record not found.');
                // end;
            }

            action("Bed Availability List")
            {
                ApplicationArea = All;
                Caption = 'Bed Availability List';
                Image = Map;
                Promoted = true;
                PromotedCategory = Process;
                ToolTip = 'View available beds by ward.';
                // RunObject = page "Bed Availability List";
            }
        }
    }

    var
        CurrentAdmissionNo: Code[20];
        CurrentPatientNo: Code[20];
        CurrentPatientName: Text[100];
        CurrentWard: Code[20];
        CurrentBedNo: Code[20];
        CurrentBedCategory: Enum "Bed Category";
        CurrentFloor: Text[10];
        TransferDate: Date;
        TransferTime: Time;
        TransferReason: Text[250];
        TransferringPhysician: Code[20];
        NewWardCode: Code[20];
        NewWardDescription: Text[100];
        NewBedCategory: Enum "Bed Category";
        NewBedNo: Code[20];
        NewFloor: Text[10];
        NewRoomNo: Code[20];
        BillingCategory: Enum "Bill Category";
        TransferCharges: Decimal;
        InsuranceCoverage: Boolean;
        AuthorizationRequired: Boolean;
        AuthorizationNo: Code[20];
        ClinicalCondition: Enum "Clinical Condition";
        VitalSignsStable: Boolean;
        NursingNotes: Text[500];
        PhysicianNotes: Text[500];

    trigger OnOpenPage()
    begin
        InitializeTransfer();
    end;

    procedure SetAdmissionNo(AdmissionNo: Code[20])
    var
        AdmissionHeader: Record "Admission Header";
    begin
        if AdmissionHeader.Get(AdmissionNo) then begin
            CurrentAdmissionNo := AdmissionNo;
            CurrentPatientNo := AdmissionHeader."Patient No.";
            CurrentPatientName := AdmissionHeader."Patient Name";
            CurrentWard := AdmissionHeader."Ward Code";
            CurrentBedNo := AdmissionHeader."Bed No.";
            CurrentBedCategory := AdmissionHeader."Bed Category";
            CurrentFloor := AdmissionHeader.Floor;

            // Set default values for transfer
            TransferDate := Today();
            TransferTime := Time();
            BillingCategory := AdmissionHeader."Bill Category";
        end;
    end;

    local procedure InitializeTransfer()
    begin
        if TransferDate = 0D then
            TransferDate := Today();

        if TransferTime = 0T then
            TransferTime := Time();
    end;

    // local procedure UpdateWardDetails()
    // var
    //     Ward: Record Ward;
    // begin
    //     if NewWardCode <> '' then begin
    //         if Ward.Get(NewWardCode) then begin
    //             NewWardDescription := Ward.Description;
    //             NewFloor := Ward.Floor;
    //         end;
    //     end else begin
    //         NewWardDescription := '';
    //         NewFloor := '';
    //     end;

    //     // Clear bed details when ward changes
    //     NewBedNo := '';
    //     Clear(NewBedCategory);
    //     NewRoomNo := '';
    // end;

    // local procedure UpdateBedDetails()
    // var
    //     BedMaster: Record "Bed Master";
    // begin
    //     if (NewWardCode <> '') and (NewBedNo <> '') then begin
    //         if BedMaster.Get(NewWardCode, NewBedNo) then begin
    //             NewBedCategory := BedMaster."Bed Type";
    //             NewRoomNo := BedMaster."Room No.";
    //         end;
    //     end;
    // end;

    // local procedure CheckBedAvailability()
    // var
    //     BedMaster: Record "Bed Master";
    //     AdmissionHeader: Record "Admission Header";
    // begin
    //     if (NewWardCode = '') or (NewBedNo = '') then begin
    //         Message('Please select both ward and bed number.');
    //         exit;
    //     end;

    //     if not BedMaster.Get(NewWardCode, NewBedNo) then begin
    //         Message('Selected bed does not exist.');
    //         exit;
    //     end;

    //     // Check if bed is already occupied
    //     AdmissionHeader.Reset();
    //     AdmissionHeader.SetRange("Ward Code", NewWardCode);
    //     AdmissionHeader.SetRange("Bed No.", NewBedNo);
    //     AdmissionHeader.SetRange(Status, AdmissionHeader.Status::Admitted);
    //     if not AdmissionHeader.IsEmpty() then begin
    //         Message('Selected bed is currently occupied.');
    //         exit;
    //     end;

    //     case BedMaster.Status of
    //         BedMaster.Status::Available:
    //             Message('Bed %1 in ward %2 is available for transfer.', NewBedNo, NewWardCode);
    //         BedMaster.Status::Occupied:
    //             Message('Bed %1 in ward %2 is currently occupied.', NewBedNo, NewWardCode);
    //         BedMaster.Status::"Under Maintenance":
    //             Message('Bed %1 in ward %2 is under maintenance.', NewBedNo, NewWardCode);
    //         BedMaster.Status::Reserved:
    //             Message('Bed %1 in ward %2 is reserved.', NewBedNo, NewWardCode);
    //     end;
    // end;

    // local procedure CalculateTransferCharges()
    // var
    //     Ward: Record Ward;
    //     ChargeCalculation: Codeunit "Charge Calculation";
    // begin
    //     if NewWardCode = '' then begin
    //         Message('Please select a ward first.');
    //         exit;
    //     end;

    //     if Ward.Get(NewWardCode) then begin
    //         TransferCharges := ChargeCalculation.CalculateTransferCharges(CurrentWard, NewWardCode, CurrentBedCategory, NewBedCategory);
    //         Message('Transfer charges calculated: %1', TransferCharges);
    //     end;
    // end;

    // local procedure ProcessPatientTransfer()
    // var
    //     AdmissionHeader: Record "Admission Header";
    //     BedMaster: Record "Bed Master";
    //     TransferHeader: Record "Patient Transfer Header";
    //     TransferLine: Record "Patient Transfer Line";
    // begin
    //     // Validate required fields
    //     if not ValidateTransfer() then
    //         exit;

    //     // Update admission record
    //     if AdmissionHeader.Get(CurrentAdmissionNo) then begin
    //         // Create transfer history
    //         CreateTransferHistory(AdmissionHeader);

    //         // Update admission with new location
    //         AdmissionHeader."Previous Ward" := AdmissionHeader."Ward Code";
    //         AdmissionHeader."Previous Bed" := AdmissionHeader."Bed No.";
    //         AdmissionHeader."Ward Code" := NewWardCode;
    //         AdmissionHeader."Bed No" := NewBedNo;
    //         AdmissionHeader."Bed Category" := NewBedCategory;
    //         AdmissionHeader.Floor := NewFloor;
    //         AdmissionHeader."Room No." := NewRoomNo;
    //         AdmissionHeader."Transfer Date" := TransferDate;
    //         AdmissionHeader."Transfer Time" := TransferTime;
    //         AdmissionHeader.Modify(true);

    //         // Update bed status
    //         if BedMaster.Get(NewWardCode, NewBedNo) then begin
    //             BedMaster.Status := BedMaster.Status::Occupied;
    //             BedMaster.Modify(true);
    //         end;

    //         // Free up old bed
    //         if BedMaster.Get(CurrentWard, CurrentBedNo) then begin
    //             BedMaster.Status := BedMaster.Status::Available;
    //             BedMaster.Modify(true);
    //         end;

    //         Message('Patient %1 successfully transferred from %2/%3 to %4/%5.', 
    //             CurrentPatientName, CurrentWard, CurrentBedNo, NewWardCode, NewBedNo);

    //         CurrPage.Close();
    //     end;
    // end;

    local procedure ValidateTransfer(): Boolean
    begin
        if TransferDate = 0D then begin
            Message('Transfer date must be specified.');
            exit(false);
        end;

        if NewWardCode = '' then begin
            Message('New ward must be specified.');
            exit(false);
        end;

        if NewBedNo = '' then begin
            Message('New bed number must be specified.');
            exit(false);
        end;

        if (NewWardCode = CurrentWard) and (NewBedNo = CurrentBedNo) then begin
            Message('Patient is already in the selected bed.');
            exit(false);
        end;

        exit(true);
    end;

    local procedure CreateTransferHistory(var AdmissionHeader: Record "Admission Header")
    var
        TransferHistory: Record "Patient Transfer History";
    begin
        TransferHistory.Init();
        TransferHistory."Transfer No." := GenerateTransferNo();
        TransferHistory."Admission No." := CurrentAdmissionNo;
        TransferHistory."Patient No." := CurrentPatientNo;
        TransferHistory."From Ward" := CurrentWard;
        TransferHistory."From Bed No." := CurrentBedNo;
        TransferHistory."To Ward" := NewWardCode;
        TransferHistory."To Bed No." := NewBedNo;
        TransferHistory."Transfer Date" := TransferDate;
        TransferHistory."Transfer Time" := TransferTime;
        TransferHistory."Transfer Reason" := TransferReason;
        TransferHistory."Transferring Physician" := TransferringPhysician;
        TransferHistory."Billing Category" := BillingCategory;
        TransferHistory."Transfer Charges" := TransferCharges;
        TransferHistory."Entered By" := UserId;
        TransferHistory.Insert(true);
    end;

    local procedure GenerateTransferNo(): Code[20]
    begin
        exit('TR' + Format(CurrentDateTime, 0, '<Year4><Month,2><Day,2><Hours24,2><Minutes,2><Seconds,2>'));
    end;

    // local procedure PrintTransferForm()
    // var
    //     TransferReport: Report "Patient Transfer Form";
    // begin
    //     // This would print the transfer form
    //     // TransferReport.SetAdmissionNo(CurrentAdmissionNo);
    //     // TransferReport.Run();
    //     Message('Transfer form printing functionality would be implemented here.');
    // end;
}