table 50106 "Seminar Journal Line Table "
{
    Caption = 'Seminar Journal Line Table';
    DataClassification = ToBeClassified;

    fields
    {
        field(1; "Journal Template Name"; Code[10])
        {
            Caption = 'Journal Template Name';
            //TableRelation = "Seminar Journal Template";
            DataClassification = CustomerContent;
        }
        field(2; "Journal Batch Name"; Code[10])
        {
            Caption = 'Journal Batch Name';
            //TableRelation = "Seminar Journal Batch".Name where("Journal Template Name" = field("Journal Template Name"));
            DataClassification = CustomerContent;
        }
        field(3; "Line No."; Integer)
        {
            Caption = 'Line No.';
            DataClassification = CustomerContent;
        }
        field(4; "Entry Type"; Enum "Seminar Entry Type")
        {
            Caption = 'Entry Type';
            DataClassification = CustomerContent;
        }
        field(5; "Document No."; Code[20])
        {
            Caption = 'Document No.';
            DataClassification = CustomerContent;
        }
        field(6; "Posting Date"; Date)
        {
            Caption = 'Posting Date';
            DataClassification = CustomerContent;

            trigger OnValidate()
            begin
                VALIDATE("Document Date", "Posting Date");
            end;
        }
        field(7; "Document Date"; Date)
        {
            Caption = 'Document Date';
            DataClassification = CustomerContent;
        }
        field(8; "Seminar No."; Code[20])
        {
            Caption = 'Seminar No.';
            TableRelation = Seminar;
            DataClassification = CustomerContent;

            trigger OnValidate()
            var
                Seminar: Record Seminar;
            begin
                if Seminar.Get("Seminar No.") then begin
                    Description := Seminar.Name;
                    "Unit Price" := Seminar."Seminar Price";
                end;
            end;
        }
        field(9; Description; Text[100])
        {
            Caption = 'Description';
            DataClassification = CustomerContent;
        }
        field(10; "Instructor Code"; Code[20])
        {
            Caption = 'Instructor Code';
            TableRelation = Resource where(Type = const(Person));
            DataClassification = CustomerContent;
        }
        field(11; "Starting Date"; Date)
        {
            Caption = 'Starting Date';
            DataClassification = CustomerContent;
        }
        field(12; "Seminar Room Code"; Code[20])
        {
            Caption = 'Seminar Room code';
            TableRelation = Resource where(Type = const(Machine));
            DataClassification = CustomerContent;
        }
        field(13; "No. of Participants"; Integer)
        {
            Caption = 'No. of Participants';
            DataClassification = CustomerContent;
        }
        field(14; "Unit Price"; Decimal)
        {
            Caption = 'Unit Price';
            DataClassification = CustomerContent;
            AutoFormatType = 2;
        }
        field(15; "Total Price"; Decimal)
        {
            Caption = 'Total Price';
            DataClassification = CustomerContent;
            AutoFormatType = 1;
            Editable = false;

            trigger OnValidate()
            begin
                "Total Price" := "Unit Price" * "No. of Participants";
            end;
        }
        field(16; "Participant Contact No."; Code[20])
        {
            Caption = 'Participant Contact No.';
            TableRelation = Contact;
            DataClassification = CustomerContent;
        }
        field(17; "Participant Name"; Text[100])
        {
            Caption = 'Participant Name';
            DataClassification = CustomerContent;
        }
        field(18; Type; Option)
        {
            Caption = 'Type';
            DataClassification = CustomerContent;
            OptionMembers = Resource,"G/L Account";
        }
        field(41; "Charge Type"; Enum "Seminar Charge Type")
        {
            DataClassification = CustomerContent;
            Caption = 'Charge Type';
        }
        field(19; "Gen. Prod. Posting Group"; Code[20])
        {
            Caption = 'Gen. Prod. Posting Group';
            TableRelation = "Gen. Product Posting Group";
            DataClassification = CustomerContent;
        }
        field(20; "VAT Prod. Posting Group"; Code[20])
        {
            Caption = 'VAT Prod. Posting Group';
            TableRelation = "VAT Product Posting Group";
            DataClassification = CustomerContent;
        }
        field(21; "Source Code"; Code[10])
        {
            Caption = 'Source Code';
            TableRelation = "Source Code";
            DataClassification = CustomerContent;
        }
        field(22; "Reason Code"; Code[10])
        {
            Caption = 'Reason Code';
            TableRelation = "Reason Code";
            DataClassification = CustomerContent;
        }
        field(23; "External Document No."; Code[35])
        {
            Caption = 'External Document No.';
            DataClassification = CustomerContent;
        }
        field(27; "Bill-to Customer No."; Code[20])
        {
            Caption = 'Bill-to Customer No.';
            TableRelation = Customer;
            DataClassification = CustomerContent;
        }
        field(28; "Registration Date"; Date)
        {
            Caption = 'Registration Date';
            DataClassification = CustomerContent;
        }
        field(29; "To Participate"; Boolean)
        {
            Caption = 'To Participate';
            DataClassification = CustomerContent;
        }
        field(30; "Participated"; Boolean)
        {
            Caption = 'Participated';
            DataClassification = CustomerContent;
        }
        field(31; "Confirmation Date"; Date)
        {
            Caption = 'Confirmation Date';
            DataClassification = CustomerContent;
        }
        field(32; "Seminar Registration No."; Code[20])
        {
            Caption = 'Seminar Registration No.';
            TableRelation = "Seminar Registration Header";
            DataClassification = CustomerContent;
        }
        field(33; Chargeable; Boolean)
        {
            Caption = 'Chargeable';
        }
        field(34; "Posted"; Boolean)
        {
            Caption = 'Posted';
            Editable = false;
            DataClassification = CustomerContent;
        }
        field(35; "Res. Ledger Entry No."; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'Res. Ledger Entry No.';
        }
        field(36; "Posting No. Series"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Posting No. Series';
            TableRelation = "No. Series";
        }
        field(39; "Source No."; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Source No.';
        }
        field(40; "Source Type"; Enum "Seminar Source Type")
        {
            DataClassification = CustomerContent;
            Caption = 'Source Type';
        }
    }
    keys
    {
        key(PK; "Journal Template Name", "Journal Batch Name", "Line No.")
        {
            Clustered = true;
        }
    }
    procedure EmptyLine(): Boolean
    begin
        exit(("Seminar No." = '') and ("No. of Participants" = 0));
    end;
}
