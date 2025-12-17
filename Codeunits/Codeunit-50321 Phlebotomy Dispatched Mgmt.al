codeunit 50321 "Phlebotomy Dispatch Mgmt"
{
    procedure DispatchToLaboratory(RequestNo: Code[20]): Boolean
    var
        PhlebotomyRequest: Record "Phlebotomy Request";
    begin
        if not PhlebotomyRequest.Get(RequestNo) then
            exit(false);

        if not PhlebotomyRequest."Ready for Dispatch" then
            exit(false);

        // Update dispatch status
        PhlebotomyRequest."Results Dispatched" := true;
        PhlebotomyRequest."Dispatched Date" := Today;
        PhlebotomyRequest."Dispatched Time" := Time;
        PhlebotomyRequest."Dispatched By" := UserId;

        if not PhlebotomyRequest.Modify() then
            exit(false);

        exit(true);
    end;

    procedure DispatchToDoctorDashboard(RequestNo: Code[20]): Boolean
    var
        PhlebotomyRequest: Record "Phlebotomy Request";
    begin
        if not PhlebotomyRequest.Get(RequestNo) then
            exit(false);

        if not PhlebotomyRequest."Ready for Dispatch" then
            exit(false);

        // Update dispatch status
        PhlebotomyRequest."Results Dispatched" := true;
        PhlebotomyRequest."Dispatched Date" := Today;
        PhlebotomyRequest."Dispatched Time" := Time;
        PhlebotomyRequest."Dispatched By" := UserId;

        if not PhlebotomyRequest.Modify() then
            exit(false);

        exit(true);
    end;

    procedure BulkDispatchToDoctors(var PhlebotomyRequest: Record "Phlebotomy Request"): Boolean
    var
        Count: Integer;
    begin
        if PhlebotomyRequest.FindSet() then
            repeat
                if DispatchToDoctorDashboard(PhlebotomyRequest."Request No.") then
                    Count += 1;
            until PhlebotomyRequest.Next() = 0;

        exit(Count > 0);
    end;

    procedure CanDispatchToDoctor(RequestNo: Code[20]): Boolean
    var
        PhlebotomyRequest: Record "Phlebotomy Request";
    begin
        if not PhlebotomyRequest.Get(RequestNo) then
            exit(false);

        exit(PhlebotomyRequest."Ready for Dispatch" and not PhlebotomyRequest."Results Dispatched");
    end;

    procedure MarkAsReadyForDispatch(RequestNo: Code[20]): Boolean
    var
        PhlebotomyRequest: Record "Phlebotomy Request";
    begin
        if not PhlebotomyRequest.Get(RequestNo) then
            exit(false);

        if PhlebotomyRequest.Status <> PhlebotomyRequest.Status::Collected then
            exit(false);

        PhlebotomyRequest."Ready for Dispatch" := true;
        PhlebotomyRequest."Sample Condition" := 'Sample properly collected and labeled';

        if not PhlebotomyRequest.Modify() then
            exit(false);

        exit(true);
    end;
}