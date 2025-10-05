page 50112 "Participant List"
{
    PageType = List;
    ApplicationArea = All;
    UsageCategory = Lists;
    SourceTable = Participant;
    Caption = 'Participants';
    CardPageId = "Participant Card";
    Editable = false;

    layout
    {
        area(Content)
        {
            repeater(Group)
            {
                field("No."; Rec."No.")
                {
                    ApplicationArea = All;
                }
                field(Name; Rec.Name)
                {
                    ApplicationArea = All;
                }
                field("Phone No."; Rec."Phone No.")
                {
                    ApplicationArea = All;
                }
                field("E-Mail"; Rec."E-Mail")
                {
                    ApplicationArea = All;
                }
                field("Payment Method"; Rec."Payment Method")
                {
                    ApplicationArea = All;
                }
                field("Bill-to Customer No."; Rec."Bill-to Customer No.")
                {
                    ApplicationArea = All;
                }
                field("Company Name"; Rec."Company Name")
                {
                    ApplicationArea = All;
                }
            }
        }
    }

    actions
    {
        area(Processing)
        {
            action(New)
            {
                ApplicationArea = All;
                Caption = 'New';
                Image = New;
                RunObject = Page "Participant Card";
                RunPageMode = Create;
            }
        }
        area(Navigation)
        {
            action(Contact)
            {
                ApplicationArea = All;
                Caption = 'Contact';
                Image = ContactPerson;
                RunObject = Page "Contact Card";
                RunPageLink = "No." = field("Contact No.");
            }
            action(Customer)
            {
                ApplicationArea = All;
                Caption = 'Customer';
                Image = Customer;
                RunObject = Page "Customer Card";
                RunPageLink = "No." = field("Bill-to Customer No.");
                Enabled = Rec."Bill-to Customer No." <> '';
            }
        }
    }
}


