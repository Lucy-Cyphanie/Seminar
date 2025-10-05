page 50117 "Posted Seminar Reg. List"
{
    ApplicationArea = All;
    Caption = 'Posted Seminar Registrations';
    PageType = List;
    SourceTable = "Posted Seminar Reg. Header";
    UsageCategory = Lists;
    Editable = false;
    CardPageId = "Posted Seminar Registration";

    layout
    {
        area(Content)
        {
            repeater(General)
            {
                field("No."; Rec."No.")
                {
                    ToolTip = 'Specifies the number of the posted seminar registration.';
                }
                field("Starting Date"; Rec."Starting Date")
                {
                    ToolTip = 'Specifies the starting date of the seminar.';
                }
                field("Seminar No."; Rec."Seminar No.")
                {
                    ToolTip = 'Specifies the seminar number.';
                }
                field("Seminar Name"; Rec."Seminar Name")
                {
                    ToolTip = 'Specifies the name of the seminar.';
                }
                field("Seminar Price"; Rec."Seminar Price")
                {
                    ToolTip = 'Specifies the price of the seminar.';
                }
                field("Instructor Resource No."; Rec."Instructor Resource No.")
                {
                    ToolTip = 'Specifies the instructor resource number.';
                }
                field("Instructor Name"; Rec."Instructor Name")
                {
                    ToolTip = 'Specifies the name of the instructor.';
                }
                field("Room Resource No."; Rec."Room Resource No.")
                {
                    ToolTip = 'Specifies the room resource number.';
                }
                field("Seminar Room Name"; Rec."Seminar Room Name")
                {
                    ToolTip = 'Specifies the name of the seminar room.';
                }
                field("Posting Date"; Rec."Posting Date")
                {
                    ToolTip = 'Specifies the posting date.';
                }
                field("Document Date"; Rec."Document Date")
                {
                    ToolTip = 'Specifies the document date.';
                }
                field(Status; Rec.Status)
                {
                    ToolTip = 'Specifies the status of the seminar registration.';
                }
                field("Duration"; Rec."Duration")
                {
                    ToolTip = 'Specifies the duration of the seminar.';
                }
                field("Bill-to Customer No."; Rec."Bill-to Customer No.")
                {
                    ToolTip = 'Specifies the bill-to customer number.';
                }
                field("User ID"; Rec."User ID")
                {
                    ToolTip = 'Specifies the user who posted the registration.';
                }
                field(Comment; Rec."Has Comments")
                {
                    ToolTip = 'Indicates whether comments exist for this posted seminar registration.';
                }
            }
        }
        area(FactBoxes)
        {
            systempart(RecordLinksPart; Links)
            {
                ApplicationArea = RecordLinks;
            }
            systempart(NotesPart; Notes)
            {
                ApplicationArea = Notes;
            }
        }
    }
}