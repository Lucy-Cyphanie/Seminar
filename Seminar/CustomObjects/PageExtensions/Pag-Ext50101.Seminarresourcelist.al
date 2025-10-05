pageextension 50101 "Seminar resource list" extends "Resource List"
{

    layout
    {
        // Add changes to page layout here
        addafter(Type)
        {
            field("Internal/External"; Rec."Internal/External")
            {
                ApplicationArea = all;
                Visible = showType;
                Caption = 'Internal/External';
            }
            field("Maximum participants"; Rec."Maximum participants")
            {
                ApplicationArea = all;
                Visible = showMaxParticipants;
                Caption = 'Maximum participants';
            }
        }
    }

    actions
    {
        // Add changes to page actions here
    }
    trigger OnOpenPage()
    begin
        // ShowType is TRUE if the list is not filtered on the Type field
        ShowType := Rec.GetFilter(Type) = '';

        // ShowMaxParticipants is TRUE if the list is filtered to show resources of type Machine
        ShowMaxParticipants := Rec.GetFilter(Type) = Format(Rec.Type::Machine);
    end;

    var
        showType: Boolean;
        showMaxParticipants: Boolean;
}