table 50107 "Participant"
{
    Caption = 'Participant';
    DataClassification = ToBeClassified;
    LookupPageId = "Participant List";
    DrillDownPageId = "Participant List";

    fields
    {
        field(1; "No."; Code[20])
        {
            Caption = 'No.';
            trigger OnValidate()
            begin
                if "No." <> xRec."No." then begin
                    ParticipantSetup.Get();
                    NoSeriesMgt.TestManual(ParticipantSetup."Participant Nos.");
                    "No. Series" := '';
                end;
            end;
        }
        field(2; "Contact No."; Code[20])
        {
            Caption = 'Contact No.';
            TableRelation = Contact where(Type = const(Person));
            trigger OnValidate()
            begin
                if "Contact No." <> xRec."Contact No." then begin
                    if "Contact No." <> '' then begin
                        Contact.Get("Contact No.");
                        Contact.TestField(Type, Contact.Type::Person);

                        // Update fields from Contact
                        Name := Contact.Name;
                        Address := Contact.Address;
                        "Address 2" := Contact."Address 2";
                        City := Contact.City;
                        "Post Code" := Contact."Post Code";
                        County := Contact.County;
                        "Country/Region Code" := Contact."Country/Region Code";
                        "Phone No." := Contact."Phone No.";
                        "E-Mail" := Contact."E-Mail";

                        // Get company information for billing
                        if Contact."Company No." <> '' then begin
                            CompanyContact.Get(Contact."Company No.");
                            "Company Name" := CompanyContact.Name;

                            // Check if company is linked to a customer
                            ContactBusinessRelation.Reset();
                            ContactBusinessRelation.SetRange("Contact No.", Contact."Company No.");
                            ContactBusinessRelation.SetRange("Link to Table", ContactBusinessRelation."Link to Table"::Customer);
                            if ContactBusinessRelation.FindFirst() then begin
                                "Bill-to Customer No." := ContactBusinessRelation."No.";
                                "Payment Method" := "Payment Method"::"Company Pays";
                            end else begin
                                "Payment Method" := "Payment Method"::"Self Pay";
                            end;
                        end else begin
                            "Payment Method" := "Payment Method"::"Self Pay";
                        end;

                        // Handle self-pay scenario - create/link customer record
                        if "Payment Method" = "Payment Method"::"Self Pay" then begin
                            HandleSelfPayCustomer();
                        end;
                    end else begin
                        ClearParticipantFields();
                    end;
                end;
            end;

            trigger OnLookup()
            begin
                Contact.Reset();
                Contact.SetRange(Type, Contact.Type::Person);
                if Page.RunModal(Page::"Contact List", Contact) = Action::LookupOK then begin
                    Validate("Contact No.", Contact."No.");
                end;
            end;
        }
        field(3; Name; Text[100])
        {
            Caption = 'Name';
            Editable = false;
        }
        field(4; Address; Text[100])
        {
            Caption = 'Address';
            Editable = false;
        }
        field(5; "Address 2"; Text[50])
        {
            Caption = 'Address 2';
            Editable = false;
        }
        field(6; City; Text[30])
        {
            Caption = 'City';
            Editable = false;
        }
        field(7; "Post Code"; Code[20])
        {
            Caption = 'Post Code';
            Editable = false;
        }
        field(8; County; Text[30])
        {
            Caption = 'County';
            Editable = false;
        }
        field(9; "Country/Region Code"; Code[10])
        {
            Caption = 'Country/Region Code';
            Editable = false;
        }
        field(10; "Phone No."; Text[30])
        {
            Caption = 'Phone No.';
            Editable = false;
        }
        field(11; "E-Mail"; Text[80])
        {
            Caption = 'Email';
            Editable = false;
        }
        field(12; "Payment Method"; Enum "Participant Payment Method")
        {
            Caption = 'Payment Method';
            Editable = false;
        }
        field(13; "Bill-to Customer No."; Code[20])
        {
            Caption = 'Bill-to Customer No.';
            TableRelation = Customer;
            Editable = false;
        }
        field(14; "Bill-to Customer Name"; Text[100])
        {
            Caption = 'Bill-to Customer Name';
            TableRelation = Customer.Name;
            //FieldClass = FlowField;
            //CalcFormula = lookup(Customer.Name where("No." = field("Bill-to Customer No.")));
            Editable = false;
        }
        field(15; "Company Name"; Text[100])
        {
            Caption = 'Company Name';
            Editable = false;
        }
        field(16; "No. Series"; Code[20])
        {
            Caption = 'No. Series';
            Editable = false;
            TableRelation = "No. Series";
        }
        field(17; "Creation Date"; Date)
        {
            Caption = 'Creation Date';
            Editable = false;
        }
        field(18; "Last Modified Date"; Date)
        {
            Caption = 'Last Modified Date';
            Editable = false;
        }
    }

    keys
    {
        key(PK; "No.")
        {
            Clustered = true;
        }
        key(ContactKey; "Contact No.")
        {
        }
        key(CustomerKey; "Bill-to Customer No.")
        {
        }
    }

    var
        Contact: Record Contact;
        CompanyContact: Record Contact;
        Customer: Record Customer;
        ContactBusinessRelation: Record "Contact Business Relation";
        ParticipantSetup: Record "Seminar Setup";
        NoSeriesMgt: Codeunit NoSeriesManagement;

    trigger OnInsert()
    begin
        if "No." = '' then begin
            ParticipantSetup.Get();
            ParticipantSetup.TestField("Participant Nos.");
            NoSeriesMgt.InitSeries(ParticipantSetup."Participant Nos.", xRec."No. Series", 0D, "No.", "No. Series");
        end;
        "Creation Date" := Today;
        "Last Modified Date" := Today;
    end;

    trigger OnModify()
    begin
        "Last Modified Date" := Today;
    end;

    local procedure HandleSelfPayCustomer()
    var
        NewCustomer: Record Customer;
        CustomerTemplate: Record "Customer Templ.";
    begin
        // Check if contact is already linked to a customer
        ContactBusinessRelation.Reset();
        ContactBusinessRelation.SetRange("Contact No.", "Contact No.");
        ContactBusinessRelation.SetRange("Link to Table", ContactBusinessRelation."Link to Table"::Customer);

        if ContactBusinessRelation.FindFirst() then begin
            // Use existing customer
            "Bill-to Customer No." := ContactBusinessRelation."No.";
        end else begin
            // Create new customer from contact
            if Confirm('Contact %1 is not linked to a customer. Do you want to create a customer record?', true, "Contact No.") then begin
                Contact.Get("Contact No.");

                // Get default customer template
                CustomerTemplate.Reset();
                if CustomerTemplate.FindFirst() then begin
                    NewCustomer.Init();
                    NewCustomer."No." := '';
                    NewCustomer.Insert(true);

                    // Copy data from contact
                    NewCustomer.Name := Contact.Name;
                    NewCustomer.Address := Contact.Address;
                    NewCustomer."Address 2" := Contact."Address 2";
                    NewCustomer.City := Contact.City;
                    NewCustomer."Post Code" := Contact."Post Code";
                    NewCustomer.County := Contact.County;
                    NewCustomer."Country/Region Code" := Contact."Country/Region Code";
                    NewCustomer."Phone No." := Contact."Phone No.";
                    NewCustomer."E-Mail" := Contact."E-Mail";
                    NewCustomer.Contact := Contact.Name;
                    NewCustomer.Modify();

                    // Create business relation
                    ContactBusinessRelation.Init();
                    ContactBusinessRelation."Contact No." := "Contact No.";
                    ContactBusinessRelation."Business Relation Code" := '';
                    ContactBusinessRelation."Link to Table" := ContactBusinessRelation."Link to Table"::Customer;
                    ContactBusinessRelation."No." := NewCustomer."No.";
                    ContactBusinessRelation.Insert();

                    "Bill-to Customer No." := NewCustomer."No.";
                end;
            end;
        end;
    end;

    local procedure ClearParticipantFields()
    begin
        Name := '';
        Address := '';
        "Address 2" := '';
        City := '';
        "Post Code" := '';
        County := '';
        "Country/Region Code" := '';
        "Phone No." := '';
        "E-Mail" := '';
        "Company Name" := '';
        "Bill-to Customer No." := '';
        "Payment Method" := "Payment Method"::"Self Pay";
    end;
}

