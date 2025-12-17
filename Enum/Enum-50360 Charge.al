enum 50360 "Charge Type"
{
    Extensible = true;

    value(0; " ")
    {
        Caption = ' ';
    }
    value(1; Medication)
    {
        Caption = 'Medication';
    }
    value(2; Consultation)
    {
        Caption = 'Consultation';
    }
    value(3; Service)
    {
        Caption = 'Service';
    }
    // value(4; Procedure)
    // {
    //     Caption = 'Procedure';
    // }
    value(5; Test)
    {
        Caption = 'Test';
    }
    value(6; Penalty)
    {
        Caption = 'Penalty';
    }
    value(7; Other)
    {
        Caption = 'Other';
    }
}