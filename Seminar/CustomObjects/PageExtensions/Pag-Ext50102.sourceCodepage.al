pageextension 50102 "sourceCode page" extends "Source Code Setup"
{
    layout
    {
        addlast(General)
        {
            group("Seminar Management")
            {
                Caption = 'Seminar Management';
                field(" Seminar"; Rec.Seminar)
                {
                    ApplicationArea = all;
                }
            }
        }
    }
}
