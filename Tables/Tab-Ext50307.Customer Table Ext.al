tableextension 50307 "Customer Table Ext" extends Customer
{
    fields
    {
        field(50400; "Patient No."; Code[20])
        {
            Caption = 'Patient No.';
            TableRelation = Patient;
            DataClassification = CustomerContent;
        }
        field(50401; "Is Patient"; Boolean)
        {
            Caption = 'Is Patient';
            DataClassification = CustomerContent;
        }
        field(50402; "National ID No."; Text[20])
        {
            Caption = 'National ID No.';
            DataClassification = CustomerContent;
        }
        field(50403; "Date of Birth"; Date)
        {
            Caption = 'Date of Birth';
            DataClassification = CustomerContent;
        }
        field(50404; Gender; Option)
        {
            Caption = 'Gender';
            DataClassification = CustomerContent;
            OptionMembers = Male,Female;
        }
        field(50320; "Payment Type"; Enum "Payment Type")
        {
            Caption = 'Payment Type';
            Description = 'Preferred payment method for medical services';



        }
    }
}