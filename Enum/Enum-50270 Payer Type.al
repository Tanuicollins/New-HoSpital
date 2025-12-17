enum 50270 "Payer Type"
{
    Extensible = true;

    value(0; "Self Pay")
    {
        Caption = 'Self Pay';
    }
    value(1; Insurance)
    {
        Caption = 'Insurance';
    }
    value(2; Corporate)
    {
        Caption = 'Corporate';
    }
    value(3; Government)
    {
        Caption = 'Government';
    }
    value(4; Sponsor)
    {
        Caption = 'Sponsor';
    }
    value(5; "Third Party")
    {
        Caption = 'Third Party';
    }
}