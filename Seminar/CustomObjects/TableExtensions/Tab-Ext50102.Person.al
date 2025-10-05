tableextension 50102 Person extends Contact
{
    fields
    {
        field(50100; "Customer No"; Code[20])
        {
            Caption = 'Customer No';
            DataClassification = ToBeClassified;
            TableRelation = Customer."No.";
        }
    }
}
