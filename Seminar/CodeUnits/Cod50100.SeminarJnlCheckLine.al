codeunit 50100 "Seminar Jnl.-Check Line"
{
    TableNo = "Seminar Journal Line Table ";

    var
        GLSetup: Record "General Ledger Setup";
        UserSetup: Record "User Setup";
        AllowPostingFrom: Date;
        AllowPostingTo: Date;
        Text000: Label 'cannot be a closing date. ';
        Text001: Label 'is not within your range of allowed posting dates.';

    trigger OnRun()
    begin
        RunCheck(Rec);
    end;

    procedure RunCheck(var SemJnlLine: Record "Seminar Journal Line Table ")
    begin
        // 1. Test whether the Seminar Journal Line is empty
        if SemJnlLine.EmptyLine() then
            exit;

        // 2. Make sure that the Posting Date, Job No., and Seminar No. fields are not empty
        SemJnlLine.TestField("Posting Date");
        SemJnlLine.TestField("Seminar No.");

        // 3. Depending on the value of the Charge Type field, make sure that the required fields are not empty
        case SemJnlLine."Charge Type" of
            SemJnlLine."Charge Type"::Instructor:
                SemJnlLine.TestField("Instructor Code");
            SemJnlLine."Charge Type"::Room:
                SemJnlLine.TestField("Seminar Room Code");
            SemJnlLine."Charge Type"::Participant:
                SemJnlLine.TestField("Participant Contact No.");
        end;

        // 4. If the line is Chargeable, make sure that the Bill-to Customer No. field is not blank
        if SemJnlLine.Chargeable then
            SemJnlLine.TestField("Bill-to Customer No.");

        // 5. Show an error if the Posting Date is a closing date
        if SemJnlLine."Posting Date" <> NormalDate(SemJnlLine."Posting Date") then
            SemJnlLine.FieldError("Posting Date", Text000);

        // 6. Make sure that the Posting Date field is within allowed posting date range
        CheckPostingDateRange(SemJnlLine);

        // 7. Show an error if the Document Date field is a closing date
        if SemJnlLine."Document Date" <> 0D then
            if SemJnlLine."Document Date" <> NormalDate(SemJnlLine."Document Date") then
                SemJnlLine.FieldError("Document Date", Text000);
    end;

    local procedure CheckPostingDateRange(var SemJnlLine: Record "Seminar Journal Line Table ")
    begin
        // First check User Setup
        if UserSetup.Get(UserId) then begin
            AllowPostingFrom := UserSetup."Allow Posting From";
            AllowPostingTo := UserSetup."Allow Posting To";
        end else begin
            AllowPostingFrom := 0D;
            AllowPostingTo := 0D;
        end;

        // If User Setup fields are not defined, use G/L Setup
        if (AllowPostingFrom = 0D) and (AllowPostingTo = 0D) then begin
            GLSetup.Get();
            AllowPostingFrom := GLSetup."Allow Posting From";
            AllowPostingTo := GLSetup."Allow Posting To";
        end;

        // Check if posting date is within the allowed range
        if AllowPostingFrom <> 0D then
            if SemJnlLine."Posting Date" < AllowPostingFrom then
                SemJnlLine.FieldError("Posting Date", Text001);

        if AllowPostingTo <> 0D then
            if SemJnlLine."Posting Date" > AllowPostingTo then
                SemJnlLine.FieldError("Posting Date", Text001);
    end;
}