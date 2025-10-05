page 50113 "Participant Card"
{
    PageType = Card;
    ApplicationArea = All;
    SourceTable = Participant;
    Caption = 'Participant Card';

    layout
    {
        area(Content)
        {
            group(General)
            {
                Caption = 'General';
                field("No."; Rec."No.")
                {
                    ApplicationArea = All;
                }
                field("Contact No."; Rec."Contact No.")
                {
                    ApplicationArea = All;
                    ShowMandatory = true;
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
            }

            group("Address Information")
            {
                Caption = 'Address';
                field(Address; Rec.Address)
                {
                    ApplicationArea = All;
                }
                field("Address 2"; Rec."Address 2")
                {
                    ApplicationArea = All;
                }
                field(City; Rec.City)
                {
                    ApplicationArea = All;
                }
                field("Post Code"; Rec."Post Code")
                {
                    ApplicationArea = All;
                }
                field(County; Rec.County)
                {
                    ApplicationArea = All;
                }
                field("Country/Region Code"; Rec."Country/Region Code")
                {
                    ApplicationArea = All;
                }
            }

            group(Billing)
            {
                Caption = 'Billing Information';
                field("Payment Method"; Rec."Payment Method")
                {
                    ApplicationArea = All;
                }
                field("Company Name"; Rec."Company Name")
                {
                    ApplicationArea = All;
                    Visible = Rec."Payment Method" = Rec."Payment Method"::"Company Pays";
                }
                field("Bill-to Customer No."; Rec."Bill-to Customer No.")
                {
                    ApplicationArea = All;
                }
                field("Bill-to Customer Name"; Rec."Bill-to Customer Name")
                {
                    ApplicationArea = All;
                }
            }

            group(Tracking)
            {
                Caption = 'Tracking';
                field("Creation Date"; Rec."Creation Date")
                {
                    ApplicationArea = All;
                }
                field("Last Modified Date"; Rec."Last Modified Date")
                {
                    ApplicationArea = All;
                }
            }
        }
    }

    actions
    {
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
        area(Processing)
        {
            action(CreateCustomer)
            {
                ApplicationArea = All;
                Caption = 'Create Customer';
                Image = NewCustomer;
                Visible = Rec."Bill-to Customer No." = '';

                trigger OnAction()
                begin
                    Rec.TestField("Contact No.");
                    CurrPage.Update();
                end;
            }
        }
    }
}
