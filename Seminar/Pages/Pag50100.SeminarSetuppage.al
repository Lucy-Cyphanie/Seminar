page 50100 "Seminar Setup page"
{
    ApplicationArea = All;
    Caption = 'Seminar Setup page';
    PageType = Card;
    SourceTable = "Seminar Setup";

    layout
    {
        area(Content)
        {
            group(Numbering)
            {
                Caption = 'Numbering';

                field("Seminar Nos."; Rec."Seminar Nos.")
                {
                    ToolTip = 'Specifies the value of the Seminar Nos. field.', Comment = '%';
                }
                field("Seminar Registration Nos."; Rec."Seminar Registration Nos.")
                {
                    ToolTip = 'Specifies the value of the Seminar Registration Nos. field.', Comment = '%';
                }
                field("Posted Seminar  Reg. Nos."; Rec."Posted Seminar  Reg. Nos.")
                {
                    ToolTip = 'Specifies the value of the Posted Seminar  Reg. Nos. field.', Comment = '%';
                }
                field("Participant Nos."; Rec."Participant Nos.")
                {
                    ToolTip = 'Specifies the value of the Participant Nos. field.', Comment = '%';
                }
            }
        }
    }
    trigger OnOpenPage()
    var
        seminarSetup: Record "Seminar Setup";
    begin
        if not seminarSetup.Get() then begin
            seminarSetup.Init();
            seminarSetup.Insert();
        end;
    end;
}
