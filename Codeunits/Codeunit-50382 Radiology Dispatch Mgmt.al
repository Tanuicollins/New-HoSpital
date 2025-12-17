codeunit 50382 "Radiology Dispatch Mgmt"
{
    procedure DispatchToDoctorDashboard(RequestNo: Code[20]): Boolean
    var
        RadiologyRequest: Record "Radiology Request";
    begin
        if not RadiologyRequest.Get(RequestNo) then
            exit(false);

        if not RadiologyRequest."Ready for Dispatch" then
            exit(false);

        // Update dispatch status
        RadiologyRequest."Results Dispatched" := true;
        RadiologyRequest."Dispatched Date" := Today;
        RadiologyRequest."Dispatched Time" := Time;
        RadiologyRequest."Dispatched By" := UserId;

        if not RadiologyRequest.Modify() then
            exit(false);

        exit(true);
    end;

    procedure BulkDispatchToDoctors(var RadiologyRequest: Record "Radiology Request"): Boolean
    var
        Count: Integer;
    begin
        if RadiologyRequest.FindSet() then
            repeat
                if DispatchToDoctorDashboard(RadiologyRequest."Request No.") then
                    Count += 1;
            until RadiologyRequest.Next() = 0;

        exit(Count > 0);
    end;

    procedure CanDispatchToDoctor(RequestNo: Code[20]): Boolean
    var
        RadiologyRequest: Record "Radiology Request";
    begin
        if not RadiologyRequest.Get(RequestNo) then
            exit(false);

        exit(RadiologyRequest."Ready for Dispatch" and not RadiologyRequest."Results Dispatched");
    end;
}