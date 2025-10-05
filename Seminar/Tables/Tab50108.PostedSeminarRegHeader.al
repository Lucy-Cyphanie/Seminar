table 50108 "Posted Seminar Reg. Header"
{
    Caption = 'Posted Seminar Reg. Header';
    DataClassification = ToBeClassified;

    fields
    {
        field(1; "No."; Code[20])
        {
            Caption = 'No.';
        }
        field(30; "No. Series"; Code[20])
        {
            DataClassification = ToBeClassified;
            Caption = 'No. Series';
            TableRelation = "No. Series";
        }
        field(2; "Starting Date"; Date)
        {
            Caption = 'Starting Date';
        }
        field(3; "Seminar No."; Code[20])
        {
            Caption = 'Seminar No.';
            TableRelation = Seminar;
        }
        field(4; "Seminar Name"; Text[100])
        {
            Caption = 'Seminar Name';
        }
        field(25; "Seminar Price"; Decimal)
        {
            DataClassification = ToBeClassified;
            Caption = 'Seminar Price';
            AutoFormatType = 1;
        }
        field(5; "Instructor Resource No."; Code[20])
        {
            Caption = 'Instructor Code.';
            TableRelation = Resource where(Type = const(Person));
        }
        field(6; "Instructor Name"; Text[50])
        {
            Caption = 'Instructor Name';
            Editable = false;
            //FieldClass = FlowField;
            // CalcFormula = lookup(Resource.Name where (resource))
        }
        field(7; "Posting Date"; Date)
        {
            Caption = 'Posting Date';
        }
        field(90; "Registration No. Series"; Code[20])
        {
            Caption = 'Registration No.';
            TableRelation = "No. Series";
        }
        field(8; "Document Date"; Date)
        {
            Caption = 'Document Date';
        }
        field(9; Status; Enum "Seminar Status enum")
        {
            Caption = 'Status';
            //Editable = false;
        }
        field(10; "Duration"; Decimal)
        {
            Caption = 'Duration';
            DecimalPlaces = 0 : 1;
        }
        field(11; "Minimum participants"; Integer)
        {
            Caption = 'Minimum participants';
        }
        field(12; "Maximum participants"; Integer)
        {
            Caption = 'Maximum participants';
        }
        field(13; "Room Resource No."; Code[20])
        {
            Caption = 'Seminar Room No.';
            TableRelation = Resource where(Type = const(Machine));
        }
        field(14; "Seminar Room Name"; Text[50])
        {
            Caption = 'Seminar Room Name';
        }
        field(15; "Seminar Room Address"; Text[100])
        {
            Caption = 'Seminar Room Address';
        }
        field(16; "Seminar Room Address2"; Text[100])
        {
            Caption = 'Seminar Room Address2';
        }
        field(17; "Seminar Room Post Code"; Code[20])
        {
            Caption = 'Seminar Room Post Code';
            TableRelation = "Post Code";
            ValidateTableRelation = false;
        }
        field(18; "Seminar Room City"; Text[50])
        {
            Caption = 'Seminar Room City';
        }
        field(19; "Seminar Room Country Code"; Code[10])
        {
            Caption = 'Seminar Room Country/Region Code';
            TableRelation = "Country/Region";
        }
        field(20; "Seminar Room County"; Text[100])
        {
            Caption = 'Seminar Room County';
        }
        field(21; "Gen. Prod.Posting Group"; Code[10])
        {
            DataClassification = ToBeClassified;
            Caption = 'Gen. Prod.Posting Group';
            TableRelation = "Gen. Product Posting Group";
        }
        field(22; "VAT Prod. Posting Group "; Code[10])
        {
            DataClassification = ToBeClassified;
            Caption = 'VAT Prod. Posting Group';
            TableRelation = "VAT Product Posting Group";
        }
        field(23; "Bill-to Customer No."; Code[20])
        {
            DataClassification = ToBeClassified;
            TableRelation = Customer where(Blocked = const(" "));
        }
        field(24; "Has Comments"; Boolean)
        {
            Caption = 'Comment';
            FieldClass = FlowField;
            CalcFormula = exist("Seminar Comment Line" where("Document Type" = const("Posted Registration"), "No." = field("No.")));
        }
        field(35; "Reason Code"; Code[10])
        {
            DataClassification = ToBeClassified;
            Caption = 'Reason Code';
            TableRelation = "Reason Code";
        }
        /*field(29; "Gen. Prod.Posting Group"; Code[20])
        {
            Caption = 'Gen. Prod. Posting Group';
            TableRelation = "Gen. Product Posting Group";
        }*/

        field(31; SourceCode; Code[10])
        {
            Caption = 'Source Code';
            Editable = false;
            TableRelation = "Source Code";
        }
        field(33; "User ID"; Code[40])
        {
            DataClassification = ToBeClassified;
            TableRelation = User."User Name";
            ValidateTableRelation = false;
            trigger OnLookup()
            var
                UserMgt: Codeunit "User Management";
            begin
                UserMgt.DisplayUserInformation("User ID");
            end;
        }
    }
    keys
    {
        key(PK; "No.")
        {
            Clustered = true;
        }
    }

}