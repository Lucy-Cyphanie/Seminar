table 50105 "Seminar Comment Line"
{
    Caption = 'Seminar Comment Line';
    DataClassification = ToBeClassified;

    fields
    {
        field(1; "No."; Code[20])
        {
            Caption = 'No.';
        }
        field(2; "Date"; Date)
        {
            Caption = 'Date';
        }
        field(3; Comment; Text[100])
        {
            Caption = 'Comment';
        }
        field(4; "Code"; Code[20])
        {
            Caption = 'Code';
        }
        field(5; "Document Type"; Enum "Seminar Document Type")
        {
            Caption = 'Document Type';
        }
        field(6; "Line No."; Integer)
        {
            Caption = 'Line No.';
        }

        field(7; "Document Line No."; Integer)
        {
            Caption = 'Document Line No.';
        }

    }
    keys
    {
        key(PK; "Document Type", "No.", "Document Line No.", "Line No.")
        {
            Clustered = true;
        }
    }
    procedure SetupNewLine()
    var
        SeminarCommentLine: Record "Seminar Comment Line";
    begin
        // Set default date to work date
        IF Date = 0D THEN
            Date := WORKDATE;

        // Set up line number if not already set
        IF "Line No." = 0 THEN BEGIN
            SeminarCommentLine.SETRANGE("Document Type", "Document Type");
            SeminarCommentLine.SETRANGE("No.", "No.");
            SeminarCommentLine.SETRANGE("Document Line No.", "Document Line No.");
            IF SeminarCommentLine.FINDLAST THEN
                "Line No." := SeminarCommentLine."Line No." + 10000
            ELSE
                "Line No." := 10000;
        END;
    end;
}
