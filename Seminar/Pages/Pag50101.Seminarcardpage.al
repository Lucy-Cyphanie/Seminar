page 50101 "Seminar card page"
{
    ApplicationArea = All;
    Caption = 'Seminar card page';
    PageType = Card;
    SourceTable = Seminar;

    layout
    {
        area(Content)
        {
            group(General)
            {
                Caption = 'General';

                field("No. "; Rec."No. ")
                {
                    ToolTip = 'Specifies the value of the No. field.', Comment = '%';
                    trigger OnAssistEdit()
                    begin
                        if Rec.AssistEdit() then
                            CurrPage.Update();
                    end;
                }
                field("Name "; Rec.Name)
                {
                    ToolTip = 'Specifies the value of the Name field.', Comment = '%';
                }
                field("Minimum  Participants "; Rec."Minimum  Participants ")
                {
                    ToolTip = 'Specifies the value of the Minimum  Participants field.', Comment = '%';
                }
                field("Maximum Participants"; Rec."Maximum Participants")
                {
                    ToolTip = 'Specifies the value of the Maximum Participants field.', Comment = '%';
                }
                field("Search Name"; Rec."Search Name")
                {
                    ToolTip = 'Specifies the value of the Search Name field.', Comment = '%';
                }
                field("Seminar  Duration "; Rec."Seminar Duration")
                {
                    ToolTip = 'Specifies the value of the Seminar  Duration field.', Comment = '%';
                }
                field(Blocked; Rec.Blocked)
                {
                    ToolTip = 'Specifies the value of the Blocked field.', Comment = '%';
                }
                field("Last Date Modified"; Rec."Last Date Modified")
                {
                    ToolTip = 'Specifies the value of the Last Date Modified field.', Comment = '%';
                }
            }
            group(Invoicing)
            {
                Caption = 'Invoicing';
                field("Gen. Prod.Posting Group"; Rec."Gen. Prod.Posting Group")
                {
                    ToolTip = 'Specifies the value of the Gen. Prod.Posting Group field.', Comment = '%';
                }
                field("VAT Prod. Posting Group "; Rec."VAT Prod. Posting Group ")
                {
                    ToolTip = 'Specifies the value of the VAT Prod. Posting Group field.', Comment = '%';
                }
                field("Seminar Price"; Rec."Seminar Price")
                {
                    ToolTip = 'Specifies the value of the Seminar price field.', Comment = '%';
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
            group(Comments)
            {
                action(Comment)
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
        area(Creation)
        {
            group(seminar)
            {
                action("Seminar Ledger Entries")
                {
                    Caption = 'Seminar Registration';
                    RunPageMode = Create;
                    Image = NewTimesheet;
                    Promoted = true;
                    PromotedCategory = New;
                    PromotedIsBig = true;
                    RunObject = page "Seminar Registration page";
                    RunPageLink = "Seminar No." = field("No. ");
                }
                action(Ledger)
                {
                    Caption = 'Ledger Entries';
                    Image = WarrantyLedger;
                    PromotedCategory = Process;
                    PromotedIsBig = true;
                    Promoted = true;
                    RunObject = page "Seminar Ledger Entries";
                    RunPageLink = "Seminar No." = field("No. ");
                }
            }
            group(Registrations)
            {
                action("&Registration")
                {
                    Caption = 'Registrations';
                    Image = Timesheet;
                    Promoted = true;
                    PromotedCategory = Process;
                    RunObject = page "Seminar Registration list";
                    RunPageLink = "Seminar No." = field("No. ");
                }
                action(Dimensions)
                {
                    Caption = 'Dimensions';
                    Image = Dimensions;
                    Promoted = true;
                    PromotedCategory = Process;
                    PromotedIsBig = true;
                    RunObject = page "Default Dimensions";
                    RunPageLink = "Table ID" = const(50101), "No." = field("No. ");
                }
            }
            group(Stats)
            {
                action(Statistics)
                {
                    ApplicationArea = all;
                    Caption = 'Statistics';
                    RunObject = page Statistics;
                    Image = Statistics;
                    Promoted = true;
                    PromotedIsBig = true;
                    PromotedCategory = Process;
                }
            }
        }
    }

}
