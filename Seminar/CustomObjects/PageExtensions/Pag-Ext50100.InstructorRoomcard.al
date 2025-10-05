pageextension 50100 "Instructor/Room card" extends "Resource Card"

{
    layout
    {
        // Add changes to page layout here
        addafter("Search Name")
        {
            field("Internal/External"; Rec."Internal/External")
            {
                ApplicationArea = All;
                Importance = Standard;
                ToolTip = 'Specifies whether the resource is internal or external';
                Caption = 'Internal/External';

            }
            field("Quantity per Day"; Rec."Quantity per Day")
            {
                ApplicationArea = All;
                Importance = Standard;
                ToolTip = 'Specifies the maximum quantity of this resource available per day.';
                Caption = 'Quantity per Day';

            }
        }
        addbefore(Invoicing)
        {
            group(Room)
            {
                Caption = 'Room';
                field("Maximum participants"; Rec."Maximum participants")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the maximum number of participants that can use this resource simultaneously.';
                    Caption = 'Maximum Participants';
                }
            }
        }
    }
    actions
    {
        // Add changes to page actions here
    }

    var
        myInt: Integer;
}
