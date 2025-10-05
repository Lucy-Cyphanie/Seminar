tableextension 50101 Company extends Customer
{
    fields
    {
        field(50100; "Contact No"; Code[20])
        {
            Caption = 'Contact No';
            DataClassification = ToBeClassified;
            TableRelation = Contact."No.";
        }
    }
}
