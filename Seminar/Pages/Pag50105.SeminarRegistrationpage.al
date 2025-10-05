page 50105 "Seminar Registration page"
{
    ApplicationArea = All;
    Caption = 'Seminar Registration page';
    PageType = Document;
    SourceTable = "Seminar Registration Header";

    layout
    {
        area(Content)
        {
            group(General)
            {
                Caption = 'General';

                field("No."; Rec."No.")
                {
                    ToolTip = 'Specifies the value of the No. field.', Comment = '%';
                }
                field("Starting Date"; Rec."Starting Date")
                {
                    ToolTip = 'Specifies the value of the Starting Date field.', Comment = '%';
                }
                field("Seminar No."; Rec."Seminar No.")
                {
                    ToolTip = 'Specifies the value of the Seminar No. field.', Comment = '%';
                }
                field("Seminar Name"; Rec."Seminar Name")
                {
                    ToolTip = 'Specifies the value of the Seminar Name field.', Comment = '%';
                }
                field("Instructor Resource No."; Rec."Instructor Resource No.")
                {
                    ToolTip = 'Specifies the value of the Instructor Code. field.', Comment = '%';
                }
                field("Instructor Name"; Rec."Instructor Name")
                {
                    ToolTip = 'Specifies the value of the Instructor Name field.', Comment = '%';
                }
                field("Posting Date"; Rec."Posting Date")
                {
                    ToolTip = 'Specifies the value of the Posting Date field.', Comment = '%';
                }
                field("Document Date"; Rec."Document Date")
                {
                    ToolTip = 'Specifies the value of the Document Date field.', Comment = '%';
                }
                field(Status; Rec.Status)
                {
                    ToolTip = 'Specifies the value of the Status field.', Comment = '%';
                }
                field("Duration"; Rec."Duration")
                {
                    ToolTip = 'Specifies the value of the Duration field.', Comment = '%';
                }
                field("Minimum participants"; Rec."Minimum participants")
                {
                    ToolTip = 'Specifies the value of the Minimum participants field.', Comment = '%';
                }
                field("Maximum participants"; Rec."Maximum participants")
                {
                    ToolTip = 'Specifies the value of the Maximum participants field.', Comment = '%';
                }
            }
            group(SeminarRoom)
            {
                Caption = 'Seminar Room';

                field("Room Resource No."; Rec."Room Resource No.")
                {
                    ToolTip = 'Specifies the value of the Seminar Room No. field.', Comment = '%';
                    trigger OnValidate()
                    begin
                        CurrPage.Update();
                    end;
                }
                field("Seminar Room Name"; Rec."Seminar Room Name")
                {
                    ToolTip = 'Specifies the value of the Seminar Room Name field.', Comment = '%';
                }
                field("Seminar Room Address"; Rec."Seminar Room Address")
                {
                    ToolTip = 'Specifies the value of the Seminar Room Address field.', Comment = '%';
                }
                field("Seminar Room Address2"; Rec."Seminar Room Address2")
                {
                    ToolTip = 'Specifies the value of the Seminar Room Address2 field.', Comment = '%';
                }
                field("Seminar Room Post Code"; Rec."Seminar Room Post Code")
                {
                    ToolTip = 'Specifies the value of the Seminar Room Post Code field.', Comment = '%';
                }
                field("Seminar Room City"; Rec."Seminar Room City")
                {
                    ToolTip = 'Specifies the value of the Seminar Room City field.', Comment = '%';
                }
                field("Seminar Room Country Code"; Rec."Seminar Room Country Code")
                {
                    ToolTip = 'Specifies the value of the Seminar Room Country/Region Code field.', Comment = '%';
                }
                field("Seminar Room County"; Rec."Seminar Room County")
                {
                    ToolTip = 'Specifies the value of the Seminar Room County field.', Comment = '%';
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
                    ToolTip = 'Specifies the value of the Seminar Price field.', Comment = '%';
                }
            }
            part(Lines; "Seminar Registration  Subform")
            {
                ApplicationArea = all;
                Caption = 'Seminar Registration Lines';
                SubPageLink = "Document No." = field("No.");
                UpdatePropagation = Both;
            }

        }
        area(FactBoxes)
        {
            part(SeminarDetailsFactBox; "Seminar Details FactBox")
            {
                ApplicationArea = All;
                SubPageLink = "No. " = field("Seminar No.");

            }

            part(CustomerDetailsFactBox; "Customer Details FactBox")
            {
                ApplicationArea = All;
                Caption = 'Participants Details';
                SubPageLink = "No." = field("Bill-to Customer No.");
                Provider = Lines;
            }
            systempart(Links; Links)
            {
                ApplicationArea = All;
            }

            systempart(Notes; Notes)
            {
                ApplicationArea = All;
            }
        }
    }
    actions
    {
        area(Navigation)
        {
            group(SeminarRegistration)
            {
                action(Comments)
                {
                    Caption = 'Comments';
                    ApplicationArea = all;
                    Image = Comment;
                    RunObject = page "Seminar Comment Sheet";
                    RunPageLink = "No." = field("No.");
                    RunPageView = where("Document Type" = const(Registration));
                }
            }
            group(ChargesAction)
            {
                action(Charges)
                {
                    Caption = 'Charges';
                    RunObject = page "Seminar Charges";
                    ApplicationArea = all;
                    RunPageLink = "Document No." = field("No.");
                }
            }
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