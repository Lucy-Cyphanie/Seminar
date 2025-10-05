page 50115 "Posted Seminar Charges"
{
    ApplicationArea = All;
    Caption = 'Posted Seminar Charges';
    PageType = List;
    SourceTable = "Posted Seminar Charge";
    UsageCategory = Lists;
    Editable = false;

    layout
    {
        area(Content)
        {
            repeater(GroupName)
            {
                field("Document No."; Rec."Document No.")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the document number of the posted seminar registration.';
                }
                field("No."; Rec."No.")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the number of the resource or G/L account.';
                }
                field(Type; Rec.Type)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies whether the charge is for a Resource or G/L Account.';
                }
                field(Description; Rec.Description)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the description of the seminar charge.';
                }
                field(Quantity; Rec.Quantity)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the quantity of the seminar charge.';
                }
                field("Unit of Measure Code"; Rec."Unit of Measure Code")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the unit of measure code for the seminar charge.';
                }
                field("Qty. per Unit of Measure"; Rec."Qty. per Unit of Measure")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the quantity per unit of measure.';
                }
                field("Unit Price"; Rec."Unit Price")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the unit price of the seminar charge.';
                }
                field("Total Price"; Rec."Total Price")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the total price of the seminar charge.';
                    Style = Strong;
                }
                field("Bill-to Customer No."; Rec."Bill-to Customer No.")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the bill-to customer number for the seminar charge.';
                }
                field("Gen. Prod. Posting Group"; Rec."Gen. Prod. Posting Group")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the general product posting group.';
                    Visible = false;
                }
                field("VAT Prod. Posting Group"; Rec."VAT Prod. Posting Group")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the VAT product posting group.';
                    Visible = false;
                }
            }
        }
        area(Factboxes)
        {
            systempart(Control1900383207; Links)
            {
                ApplicationArea = RecordLinks;
            }
            systempart(Control1905767507; Notes)
            {
                ApplicationArea = Notes;
            }
        }
    }

    actions
    {
        area(Processing)
        {
            action("Show Document")
            {
                ApplicationArea = All;
                Caption = 'Show Document';
                Image = Document;
                ToolTip = 'Open the posted seminar registration document.';

                trigger OnAction()
                var
                    PostedSeminarRegHeader: Record "Posted Seminar Reg. Header";
                begin
                    if PostedSeminarRegHeader.Get(Rec."Document No.") then
                        PAGE.Run(PAGE::"Posted Seminar Registration", PostedSeminarRegHeader);
                end;
            }
            action("Show G/L Account Card")
            {
                ApplicationArea = All;
                Caption = 'Show G/L Account Card';
                ToolTip = 'Open the G/L account card for this charge line.';
                Visible = Rec.Type = Rec.Type::"G/L Account";

                trigger OnAction()
                var
                    GLAccount: Record "G/L Account";
                begin
                    if Rec.Type = Rec.Type::"G/L Account" then begin
                        GLAccount.Get(Rec."No.");
                        PAGE.Run(PAGE::"G/L Account Card", GLAccount);
                    end;
                end;
            }
        }
        area(Navigation)
        {
            group("&Line")
            {
                Caption = '&Line';
                action("Show Resource Card")
                {
                    ApplicationArea = All;
                    Caption = 'Show Resource Card';
                    Image = Resource;
                    ToolTip = 'Open the resource card for this charge line.';
                    Visible = Rec.Type = Rec.Type::Resource;

                    trigger OnAction()
                    var
                        Resource: Record Resource;
                    begin
                        if Rec.Type = Rec.Type::Resource then begin
                            Resource.Get(Rec."No.");
                            PAGE.Run(PAGE::"Resource Card", Resource);
                        end;
                    end;
                }
            }
        }
        /* area(Reporting)
         {
             action("Print Charges")
             {
                 ApplicationArea = All;
                 Caption = 'Print Charges';
                 Image = Print;
                 ToolTip = 'Print the seminar charges report.';

                 trigger OnAction()
                 var
                     PostedSeminarCharge: Record "Posted Seminar Charge";
                 begin
                     PostedSeminarCharge.SetRange("Document No.", Rec."Document No.");
                     if PostedSeminarCharge.FindSet() then
                         REPORT.RunModal(REPORT::"Posted Seminar Charges", true, false, PostedSeminarCharge);
                 end;
             }
         }*/
    }
}

