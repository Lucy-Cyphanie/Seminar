tableextension 50100 "Instructor/Room" extends Resource
{
    //Added this new fields to Resource table
    fields
    {
        field(50100; "Internal/External"; Option)
        {
            Caption = 'Internal/External';
            DataClassification = ToBeClassified;
            OptionMembers = Internal,External;
            OptionCaption = 'Internal,External';
        }
        field(50101; "Maximum participants"; Integer)
        {
            Caption = 'Maximum participants';
            DataClassification = ToBeClassified;
        }
        field(50102; "Quantity per Day"; Decimal)
        {
            Caption = 'Quantity per Day';
            DataClassification = ToBeClassified;

        }
    }
}
