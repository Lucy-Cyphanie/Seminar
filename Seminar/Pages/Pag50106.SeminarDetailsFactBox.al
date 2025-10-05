page 50106 "Seminar Details FactBox"
{
    ApplicationArea = All;
    Caption = 'Seminar Details FactBox';
    PageType = CardPart;
    SourceTable = Seminar;

    layout
    {
        area(Content)
        {

            field("Seminar No."; Rec."No. ")
            {
                ToolTip = 'Specifies the value of the Seminar No. field.', Comment = '%';
            }
            field("Seminar Name"; Rec.Name)
            {
                ToolTip = 'Specifies the value of the Seminar Name field.', Comment = '%';
            }
            field("Duration"; Rec."Seminar Duration")
            {
                ToolTip = 'Specifies the value of the Seminar Duration  field.', Comment = '%';
            }
            field("Minimum participants"; Rec."Minimum  Participants ")
            {
                ToolTip = 'Specifies the value of the Minimum participants field.', Comment = '%';
            }
            field("Maximum participants"; Rec."Maximum participants")
            {
                ToolTip = 'Specifies the value of the Maximum participants field.', Comment = '%';
            }
            field("Seminar Price"; Rec."Seminar Price")
            {
                ToolTip = 'Specifies the value of the Seminar Price field.', Comment = '%';
            }
        }
    }
}
