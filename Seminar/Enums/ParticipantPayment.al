// Enum for Payment Method
enum 50101 "Participant Payment Method"
{
    Extensible = true;

    value(0; "Self Pay")
    {
        Caption = 'Self Pay';
    }
    value(1; "Company Pays")
    {
        Caption = 'Company Pays';
    }
}