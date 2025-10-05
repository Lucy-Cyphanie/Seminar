table 50109 "Seminar Ledger Entry"
{
    Caption = 'Seminar Ledger Entry';
    DataClassification = ToBeClassified;

    fields
    {
        field(1; "Entry No."; Integer)
        {
            Caption = 'Entry No. ';
        }
        field(25; "Entry Type"; Enum "Seminar Entry Type")
        {
            Caption = 'Entry Type';
            DataClassification = CustomerContent;
        }
        field(2; "Seminar No."; Code[20])
        {
            Caption = 'Seminar No. ';
        }
        field(3; "Posting Date"; Date)
        {
            Caption = 'Posting Date ';
        }
        field(4; "Document Date"; Date)
        {
            Caption = 'Document Date';
        }
        field(5; "Document No."; Code[20])
        {
            Caption = 'Document No. ';
        }
        field(6; "Description"; Text[50])
        {
            Caption = 'Description ';
        }
        field(7; "Bill-to Customer No."; Code[20])
        {
            Caption = 'Bill-to Customer No. ';
        }
        field(8; "No. of Participants"; Integer)
        {
            Caption = 'No. of Participants';
        }
        field(9; "Unit Price"; Decimal)
        {
            Caption = 'Unit Price';
        }
        field(10; "Total Price"; Decimal)
        {
            Caption = 'Total Price';
        }
        field(11; "Participant Contact No."; Code[20])
        {
            Caption = 'Participant Contact No.';
            //TableRelation = Resource;
        }
        field(12; "Participant Name"; Text[50])
        {
            Caption = 'Participant Name';
        }
        field(13; Chargeable; Boolean)
        {
            Caption = 'Chargeable';
        }
        field(24; Type; Option)
        {
            DataClassification = ToBeClassified;
            Caption = 'Type';
            OptionMembers = Resource,"G/L Account";
        }
        field(29; "Charge Type"; Enum "Seminar Charge Type")
        {
            DataClassification = ToBeClassified;
            Caption = 'Charge Type';
        }
        field(14; "Room Resource No."; Code[20])
        {
            Caption = 'Room Code';
        }
        field(15; "Instructor Resource No."; Code[20])
        {
            Caption = 'Instructor Code';
            TableRelation = Resource where("No." = field("Instructor Resource No."));
        }
        field(16; "Starting Date"; Date)
        {
            Caption = 'Starting Date';
        }
        field(17; "Seminar Registration No."; Code[20])
        {
            Caption = 'Seminar Registration No.';
        }
        field(18; "Res. Ledger Entry No."; Integer)
        {
            Caption = 'Res. Ledger Entry No.';
        }
        field(19; "Journal Batch Name"; Code[10])
        {
            Caption = 'Journal Batch Name';
        }
        field(39; "Source No."; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Source No.';
        }
        field(40; "Source Type"; Enum "Acc. Schedule Line Totaling Type")
        {
            DataClassification = CustomerContent;
            Caption = 'Source Type';
        }
        field(20; "Source Code"; Code[10])
        {
            Caption = 'Source Code';
        }
        field(21; "Reason Code"; Code[10])
        {
            Caption = 'Reason Code';
        }
        field(22; "No. Series"; Code[10])
        {
            Caption = 'No. Series';
        }
        field(23; "User ID"; Code[50])
        {
            Caption = 'User ID';
            // TableRelation = User."User Name";
            // ValidateTableRelation = false;
            // DataClassification = EndUserIdentifiableInformation;

            // trigger OnValidate()
            // var
            //     UserSetup: Record "User Setup";
            // begin
            //     if "User ID" <> '' then
            //         UserSetup.Get("User ID");
            // end;
        }
    }
    keys
    {
        key(PK; "Entry No.")
        {
            Clustered = true;
        }
        key(Secondary; "Seminar No.", "Posting Date", "Charge Type", Chargeable)
        {
            SumIndexFields = "Total Price";
        }
    }
}
