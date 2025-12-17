enum 50277 "Discharge Status"
{
    Extensible = true;

    value(0; " ")
    {
        Caption = ' ';
    }
    value(1; "Pending Discharge")
    {
        Caption = 'Pending Discharge';
    }
    value(2; "Awaiting Clearance")
    {
        Caption = 'Awaiting Clearance';
    }
    value(3; "Bill Pending")
    {
        Caption = 'Bill Pending';
    }
    value(4; Discharged)
    {
        Caption = 'Discharged';
    }
    value(5; Cancelled)
    {
        Caption = 'Cancelled';
    }
}