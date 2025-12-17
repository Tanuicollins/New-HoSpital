enum 50356 "Phlebotomy Status"
{
    Extensible = true;

    value(0; Pending)
    {
        Caption = 'Pending';
    }
    value(1; Scheduled)
    {
        Caption = 'Scheduled';
    }
    value(2; "In Progress")
    {
        Caption = 'In Progress';
    }
    value(3; Collected)
    {
        Caption = 'Collected';
    }
    value(4; Failed)
    {
        Caption = 'Failed';
    }
    value(5; Cancelled)
    {
        Caption = 'Cancelled';
    }
}