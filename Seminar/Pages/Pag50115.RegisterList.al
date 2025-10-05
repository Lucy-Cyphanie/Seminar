page 50121 "Register List"
{
    ApplicationArea = All;
    Caption = 'Register List';
    PageType = List;
    SourceTable = "Seminar Register";
    UsageCategory = Lists;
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
                field("Creation Date"; Rec."Creation Date")
                {
                    ToolTip = 'Specifies the value of the Creation Date field.', Comment = '%';
                }
                field("User ID"; Rec."User ID")
                {
                    ToolTip = 'Specifies the value of the User ID field.', Comment = '%';
                }
                field("Source Code"; Rec."Source Code")
                {
                    ToolTip = 'Specifies the value of the Source Code field.', Comment = '%';
                }
                field("Journal Batch Name"; Rec."Journal Batch Name")
                {
                    ToolTip = 'Specifies the value of the Journal Batch Name field.', Comment = '%';
                }
                field("From Entry No."; Rec."From Entry No.")
                {
                    ToolTip = 'Specifies the value of the From Entry No. field.', Comment = '%';
                }
                field("To Entry No."; Rec."To Entry No.")
                {
                    ToolTip = 'Specifies the value of the To Entry No. field.', Comment = '%';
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
    actions
    {
        area(Navigation)
        {
            group(RelatedInformation)
            {
                Caption = 'Related Information';
                action("Seminar Ledger")
                {
                    ApplicationArea = All;
                    Caption = 'Seminar Ledger';
                    Image = WarrantyLedger;
                    RunObject = Codeunit "Seminar Reg.-Show Ledger";
                    ToolTip = 'View the seminar ledger entries for this register.';
                    Promoted = true;
                    PromotedCategory = Process;
                    PromotedIsBig = true;
                }
            }
        }
    }
}

