page 50102 "Seminar List Page"
{
    ApplicationArea = All;
    Caption = 'Seminar List Page';
    PageType = List;
    SourceTable = Seminar;
    UsageCategory = Lists;
    Editable = false;
    CardPageId = "Seminar card page";

    layout
    {
        area(Content)
        {
            repeater(General)
            {
                field("No. "; Rec."No. ")
                {
                    ToolTip = 'Specifies the value of the No. field.', Comment = '%';
                }
                field("Name "; Rec.Name)
                {
                    ToolTip = 'Specifies the value of the Name field.', Comment = '%';
                }
                field("Seminar  Duration "; Rec."Seminar Duration")
                {
                    ToolTip = 'Specifies the value of the Seminar  Duration field.', Comment = '%';
                }
                field("Seminar Price"; Rec."Seminar Price")
                {
                    ToolTip = 'Specifies the value of the Seminar price field.', Comment = '%';
                }
                field("Gen. Prod.Posting Group"; Rec."Gen. Prod.Posting Group")
                {
                    ToolTip = 'Specifies the value of the Gen. Prod.Posting Group field.', Comment = '%';
                }
                field("VAT Prod. Posting Group "; Rec."VAT Prod. Posting Group ")
                {
                    ToolTip = 'Specifies the value of the VAT Prod. Posting Group field.', Comment = '%';
                }
            }
        }
        area(FactBoxes)
        {
            systempart(RecordLinks; Links)
            {
                ApplicationArea = RecordLinks;
            }
            systempart(Notes; Notes)
            {
                ApplicationArea = Notes;
            }
        }
    }
    actions
    {
        area(Navigation)
        {
            group(Seminar)
            {
                action(Comments)
                {
                    ApplicationArea = all;
                    Image = ViewComments;
                    Caption = 'Comments';
                    ToolTip = 'View or add comments for the seminar.';
                    RunObject = page "Comment Sheet";
                    RunPageLink = "Table Name" = const(Seminar), "No." = field("No. ");
                }
            }

        }
        area(Processing)
        {
            group(Stats)
            {
                Caption = 'Statistics';
                action(Statistics)
                {
                    ApplicationArea = all;
                    Caption = 'Statistics';
                    RunObject = page Statistics;
                    Image = Statistics;
                }
            }
            group(Dims)
            {
                Caption = 'Dimensions';
                action("Dimensions-Single")
                {
                    Caption = 'Dimensions-Single';
                    Image = Dimensions;
                    Promoted = true;
                    PromotedCategory = Process;
                    PromotedIsBig = true;
                    RunObject = page "Default Dimensions";
                }
                action("Dimensions-Multiple")
                {
                    Caption = 'Dimension-Multiple';
                    Image = DimensionSets;
                    Promoted = true;
                    PromotedCategory = Process;
                    PromotedIsBig = true;
                    trigger OnAction()
                    var
                        Seminar: Record Seminar;
                        DefaultDimMultiple: page "Default Dimensions-Multiple";
                    begin
                        CurrPage.SetSelectionFilter(Seminar);
                        DefaultDimMultiple.SetTableView(Seminar);
                        DefaultDimMultiple.RunModal();
                    end;
                }
            }
        }
    }
}
