codeunit 50257 "Lab Results Dispatch Mgmt"
{
    procedure DispatchToDoctorDashboard(RequestNo: Code[20]): Boolean
    var
        LabTestRequest: Record "Lab Test Request";
        DoctorDashboard: Record "Lab Result";
        IsInsert: Boolean;
    begin
        // Verify the request exists with a single record variable
        if not LabTestRequest.Get(RequestNo) then begin
            Message('Lab Test Request %1 not found.', RequestNo);
            exit(false);
        end;

        // Check if result is ready for dispatch
        if LabTestRequest."Collection Status" <> LabTestRequest."Collection Status"::Dispatched then begin
            Message('Lab Result %1 is not completed. Current status: %2', RequestNo, LabTestRequest."Collection Status");
            exit(false);
        end;

        // Check if already exists in dashboard
        IsInsert := not DoctorDashboard.Get(RequestNo);
        Message('Do you want insert%1', RequestNo);
        if IsInsert then begin
            DoctorDashboard.Init();
            DoctorDashboard."Test No." := LabTestRequest."Request No.";
        end;

        // Copy result data to dashboard
        DoctorDashboard."Patient No." := LabTestRequest."Patient No.";
        DoctorDashboard."Patient Name" := LabTestRequest."Patient Name";
        DoctorDashboard."Visit Date" := LabTestRequest."Verification Date";
        DoctorDashboard."Test Date" := LabTestRequest."Completed Date";
        DoctorDashboard."Test Code" := LabTestRequest."Test Code";
        DoctorDashboard."Test Description" := LabTestRequest."Test Description";
        DoctorDashboard."Result Status" := LabTestRequest."Collection Status";
        DoctorDashboard."Result Text" := LabTestRequest."Result Text";
        DoctorDashboard."Normal Range" := LabTestRequest."Normal Range";
        DoctorDashboard."Abnormal Flag" := LabTestRequest."Abnormal Flag";
        DoctorDashboard."Approved By" := LabTestRequest."Approved By";
        DoctorDashboard."Dispatched To Dashboard" := true;

        // Save the dashboard record
        if IsInsert then
            DoctorDashboard.Insert(true)
        else
            DoctorDashboard.Modify(true);

    end;
}