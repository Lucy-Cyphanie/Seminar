table 50111 "Posted Seminar Reg. Line "
{
    Caption = 'Posted Seminar Reg. Line ';
    DataClassification = ToBeClassified;

    fields
    {
        field(9; "Document No."; Code[20])
        {
            Caption = 'Document No.';
            TableRelation = "Posted Seminar Reg. Header";
        }
        field(1; "Bill-to Customer No."; Code[20])
        {
            Caption = 'Bill-to Customer No.';
            TableRelation = Customer;
        }
        field(3; "Participant Name"; Text[100])
        {
            Caption = 'Participant Name';
            Editable = false;
        }
        field(10; "Register Date"; Date)
        {
            Caption = 'Register Date';
        }
        field(4; "Confirmation Date"; Date)
        {
            Caption = 'Confirmation Date';
        }
        field(5; "Seminar Price"; Decimal)
        {
            Caption = 'Seminar Price';
        }
        field(6; "Line Discount %"; Decimal)
        {
            Caption = 'Line Discount %';
        }
        field(12; "Line Discount Amount"; Decimal)
        {
            Caption = 'Line Discount Amount';
        }
        field(13; Amount; Decimal)
        {
            Caption = 'Amount';
            Editable = false;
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
        }
        field(14; "Registration Date"; Date)
        {
            Caption = 'Registration Date';
        }
        field(15; "Participant Contact No."; Text[20])
        {
            Caption = 'Participant Contact No.';
            TableRelation = Contact;
        }
        field(16; "Line No."; Integer)
        {
            Caption = 'Line No.';
        }
        field(17; "To Invoice"; Boolean)
        {
            Caption = 'To Invoice';
            InitValue = true;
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

}

