table 50103 "Seminar Registration Line"
{
    Caption = 'Seminar Registration Line';
    DataClassification = ToBeClassified;

    fields
    {
        field(9; "Document No."; Code[20])
        {
            Caption = 'Document No.';
        }
        field(1; "Bill-to Customer No."; Code[20])
        {
            Caption = 'Bill-to Customer No.';
            TableRelation = Customer;
            trigger OnValidate()
            var
                Text001: Label 'You cannot change %1 when %2 is %3.';
            begin
                IF "Bill-to Customer No." <> xRec."Bill-to Customer No." THEN BEGIN
                    IF Registered THEN BEGIN
                        ERROR(Text001, FIELDCAPTION("Bill-to Customer No."),
                        FIELDCAPTION(Registered), Registered);
                    END;
                END;
            end;
        }
        field(3; "Participant Name"; Text[100])
        {
            Caption = 'Participant Name';
            Editable = false;
            //FieldClass = FlowField;
            //CalcFormula = lookup(Participant.Name where("No." = field("Participant Contact No.")));
        }
        field(4; "Confirmation Date"; Date)
        {
            Caption = 'Confirmation Date';
        }
        field(5; "Seminar Price"; Decimal)
        {
            Caption = 'Seminar Price';
            trigger OnValidate()
            begin
                VALIDATE("Line Discount %");
            end;
        }
        field(6; "Line Discount %"; Decimal)
        {
            Caption = 'Line Discount %';
            trigger OnValidate()
            begin
                if "Seminar Price" <> 0 then
                    "Line Discount Amount" := "Seminar Price" * "Line Discount %" / 100
                else
                    "Line Discount Amount" := 0;
                UpdateAmount();
            end;
        }
        field(12; "Line Discount Amount"; Decimal)
        {
            Caption = 'Line Discount Amount';
            trigger OnValidate()
            begin
                if "Seminar Price" <> 0 then
                    "Line Discount %" := "Line Discount Amount" / "Seminar Price" * 100
                else
                    "Line Discount %" := 0;
                UpdateAmount();
            end;
        }
        field(13; Amount; Decimal)
        {
            Caption = 'Amount';
            Editable = false;
            trigger OnValidate()
            begin
                TESTFIELD("Bill-to Customer No.");
                TESTFIELD("Seminar Price");
                GLSetup.GET;
                Amount := ROUND(Amount, GLSetup."Amount Rounding Precision");
                "Line Discount Amount" := "Seminar Price" - Amount;
                IF "Seminar Price" = 0 THEN BEGIN
                    "Line Discount %" := 0;
                END ELSE BEGIN
                    "Line Discount %" := ROUND("Line Discount Amount" / "Seminar Price" *
                  100, GLSetup."Amount Rounding Precision");
                END;
            end;
        }
        field(7; "Gen. Prod. Posting Group"; Code[10])
        {
            Caption = 'Gen. Prod. Posting Group';
            TableRelation = "Gen. Product Posting Group";
        }
        field(8; "VAT. Prod. Posting Group"; Code[10])
        {
            Caption = 'VAT. Prod. Posting Group';
            TableRelation = "VAT Product Posting Group";
        }
        field(11; Registered; Boolean)
        {
            Caption = 'Registered';
            DataClassification = CustomerContent;
            Editable = false;
        }
        field(14; "Registration Date"; Date)
        {
            Caption = 'Registration Date';
            Editable = false;
            DataClassification = CustomerContent;
        }
        field(15; "Participant Contact No."; Text[20])
        {
            Caption = 'Participant Contact No.';
            TableRelation = Contact;
            DataClassification = CustomerContent;
            /*trigger OnValidate()
            begin
                if ("Bill-to Customer No." = '') or ("Participant Contact No." = '') then exit;
                Contact.Get("Participant Contact No.");
                ContactBusinessRelation.Reset();
                ContactBusinessRelation.SetCurrentKey("Link to Table", "No.");
                ContactBusinessRelation.SetRange("Link to Table", ContactBusinessRelation."Link to Table"::Customer);
                ContactBusinessRelation.SetRange("No.", "Bill-to Customer No.");
                if not ContactBusinessRelation.FindFirst() then exit;
                if ContactBusinessRelation."Contact No." <> Contact."Company No." then begin
                    Error('This contact has different company than Customer');
                end;
            end;

            trigger OnLookup()
            var
                CompanyContactNo: Code[20];
            begin
                // Exit if no Bill-to Customer is specified
                if "Bill-to Customer No." = '' then exit;

                // Find the company contact for the bill-to customer
                ContactBusinessRelation.Reset();
                ContactBusinessRelation.SetRange("Link to Table", ContactBusinessRelation."Link to Table"::Customer);
                ContactBusinessRelation.SetRange("No.", "Bill-to Customer No.");
                if not ContactBusinessRelation.FindFirst() then exit;

                CompanyContactNo := ContactBusinessRelation."Contact No.";

                // Filter contacts to show only those from the same company
                Contact.Reset();
                Contact.SetRange("Company No.", CompanyContactNo);
                Contact.SetRange(Type, Contact.Type::Person); // Optional: only show person contacts

                if PAGE.RUNMODAL(PAGE::"Contact List", Contact) = ACTION::LookupOK then begin
                    "Participant Contact No." := Contact."No.";
                    "Participant Name" := Contact.Name;
                    Validate("Participant Contact No.");
                end else begin
                    // Customer has no company - just set participant to the bill-to customer
                    "Participant Contact No." := Contact."No.";
                    Validate("Participant Contact No.");
                end;
            end;*/
            trigger OnValidate()
            var
                contact: Record Contact;
            begin
                // Clear name first
                "Participant Name" := '';

                // Fill name from contact
                if contact.Get("Participant Contact No.") then begin
                    "Participant Name" := contact.Name;
                end;
            end;

            trigger OnLookup()
            var
                ContactRec: Record Contact;
            begin
                IF PAGE.RUNMODAL(PAGE::"Contact List", ContactRec) = ACTION::LookupOK THEN BEGIN
                    "Participant Contact No." := ContactRec."No.";
                    Validate("Participant Contact No.");
                END;
            end;

        }
        field(16; "Line No."; Integer)
        {
            Caption = 'Line No.';
        }
        field(17; "To Invoice"; Boolean)
        {
            Caption = 'To Invoice';
            DataClassification = CustomerContent;
            InitValue = true;
        }
        field(18; "Posting Date"; Date)
        {
            Caption = 'Posting Date';
            DataClassification = CustomerContent;
        }
    }
    keys
    {
        key(PK; "Document No.", "Line No.")
        {
            Clustered = true;
        }
        key(SK; "Bill-to Customer No.") { }
    }
    var
        SeminarRegHeader: Record "Seminar Registration Header";
        Text002: Label 'Contact %1 %2 is not related to customer %3.';
        Text003: Label 'Customer %1 is not linked to any contact.';
        Contact: Record Contact;
        ContactBusinessRelation: Record "Contact Business Relation";
        GLSetup: Record "General Ledger Setup";

    trigger OnInsert()
    begin
        GetSeminarRegHeader;
        "Registration Date" := WORKDATE;
        "Seminar Price" := SeminarRegHeader."Seminar Price";
        Amount := SeminarRegHeader."Seminar Price";
    end;

    trigger OnDelete()
    begin
        TESTFIELD(Registered, FALSE);
    end;

    procedure GetSeminarRegHeader()
    begin
        if SeminarRegHeader."No." <> "Document No." then begin
            SeminarRegHeader.GET("Document No.");
        end;
    end;

    procedure UpdateAmount()
    begin
        GLSetup.Get();
        Amount := Round("Seminar Price" - "Line Discount Amount", GLSetup."Amount Rounding Precision");
    end;
}