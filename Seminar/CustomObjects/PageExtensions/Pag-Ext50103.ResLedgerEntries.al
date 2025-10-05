pageextension 50103 ResLedgerEntries extends "Resource Ledger Entries"
{
    layout
    {
        addafter("Resource No.")
        {
            field("Seminar No."; Rec."Seminar No.")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the seminar number.';
            }
            field("Seminar Registration No."; Rec."Seminar Registration No.")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the seminar registration number.';
            }

        }
    }
}
