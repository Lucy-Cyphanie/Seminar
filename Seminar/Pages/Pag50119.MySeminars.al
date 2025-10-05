page 50119 MySeminars
{
    ApplicationArea = All;
    Caption = 'MySeminars';
    PageType = ListPart;
    SourceTable = MySeminars;

    layout
    {
        area(Content)
        {
            repeater(General)
            {
                /*field("User ID"; Rec."User ID")
                {
                    ToolTip = 'Specifies the value of the User ID field.', Comment = '%';
                }*/
                field("Seminar No."; Rec."Seminar No.")
                {
                    ToolTip = 'Specifies the value of the Seminar No. field.', Comment = '%';
                    trigger OnValidate()
                    begin
                        GetSeminar();
                    end;
                }
                field(Control4; Seminar.Name)
                {
                    Caption = 'Name';
                }
                field(Control5; Seminar."Seminar Duration")
                {
                    Caption = 'Duration';
                }
                field(Control6; Seminar."Seminar Price")
                {
                    Caption = 'Price';
                }
            }
        }
    }
    actions
    {
        area(Processing)
        {
            action(Open)
            {
                Caption = 'Open Seminar Card';
                Image = Edit;
                trigger OnAction()
                begin
                    OpenSeminarCard();
                end;
            }
        }
    }
    var
        Seminar: Record Seminar;

    trigger OnOpenPage()
    begin
        Rec.SetRange("User ID", UserId);
    end;

    trigger OnAfterGetRecord()
    begin
        GetSeminar();
    end;

    trigger OnNewRecord(BelowxRec: Boolean)
    begin
        Clear(Seminar);
    end;

    procedure GetSeminar()
    begin
        Clear(Seminar);
        if Seminar.Get(Rec."Seminar No.") then;
    end;

    procedure OpenSeminarCard()
    begin
        if Seminar.Get(Rec."Seminar No.") then Page.Run(Page::"Seminar card page", Seminar);
    end;
}
