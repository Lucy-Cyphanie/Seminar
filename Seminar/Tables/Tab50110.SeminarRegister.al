table 50110 "Seminar Register"
{
    Caption = 'Seminar Register';
    DataClassification = CustomerContent;
    // LookupPageId = "Seminar Register";
    // DrillDownPageId = "Seminar Register";

    fields
    {
        field(1; "No."; Integer)
        {
            Caption = 'No.';
            DataClassification = CustomerContent;
        }
        field(2; "From Entry No."; Integer)
        {
            Caption = 'From Entry No.';
            TableRelation = "Seminar Ledger Entry";
            DataClassification = CustomerContent;
        }
        field(3; "To Entry No."; Integer)
        {
            Caption = 'To Entry No.';
            TableRelation = "Seminar Ledger Entry";
            DataClassification = CustomerContent;
        }
        field(4; "Creation Date"; Date)
        {
            Caption = 'Creation Date';
            DataClassification = CustomerContent;
        }
        field(5; "Source Code"; Code[10])
        {
            Caption = 'Source Code';
            TableRelation = "Source Code";
            DataClassification = CustomerContent;
        }
        field(6; "User ID"; Code[50])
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
        field(7; "Journal Batch Name"; Code[10])
        {
            Caption = 'Journal Batch Name';
            DataClassification = CustomerContent;
        }
    }

    keys
    {
        key(PK; "No.")
        {
            Clustered = true;
        }
    }

    /* trigger OnInsert()
     begin
         if "Creation Date" = 0D then
             "Creation Date" := Today();
         if "User ID" = '' then
             "User ID" := CopyStr(UserId(), 1, MaxStrLen("User ID"));
     end;*/
}
