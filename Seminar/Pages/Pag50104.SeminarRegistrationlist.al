page 50104 "Seminar Registration list"
{
    ApplicationArea = All;
    Caption = 'Seminar Registration list';
    PageType = List;
    SourceTable = "Seminar Registration Header";
    UsageCategory = Lists;
    CardPageId = "Seminar Registration page";
    Editable = false;

    layout
    {
        area(Content)
        {
            repeater(General)
            {
                field("No."; Rec."No.")
                {
                    ToolTip = 'Specifies the value of the No. field.', Comment = '%';
                }
                field("Starting Date"; Rec."Starting Date")
                {
                    ToolTip = 'Specifies the value of the Starting Date field.', Comment = '%';
                }
                field("Seminar Name"; Rec."Seminar Name")
                {
                    ToolTip = 'Specifies the value of the Seminar Name field.', Comment = '%';
                }
                field(Status; Rec.Status)
                {
                    ToolTip = 'Specifies the value of the Status field.', Comment = '%';
                }
                field("Duration"; Rec."Duration")
                {
                    ToolTip = 'Specifies the value of the Duration field.', Comment = '%';
                }
                field("Maximum participants"; Rec."Maximum participants")
                {
                    ToolTip = 'Specifies the value of the Maximum participants field.', Comment = '%';
                }
                field("Registered Participants"; Rec."Registered Participants")
                {
                    ToolTip = 'Specifies the value of the Registered participants field.', Comment = '%';
                }
            }
        }
    }
    actions
    {
        area(Processing)
        {
            group(postingAction)
            {
                action(Post)
                {
                    Image = PostDocument;
                    ApplicationArea = all;
                    Caption = 'Post';
                    Promoted = true;
                    PromotedCategory = Process;
                    RunObject = codeunit "SeminarPost(YES/NO)";
                }
            }
        }
    }
}
