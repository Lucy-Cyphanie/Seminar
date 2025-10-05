codeunit 50121 "Seminar Reg.-Show Ledger"
{
    TableNo = "Seminar Register";

    var
        SeminarLedgerEntry: Record "Seminar Ledger Entry";

    trigger OnRun()
    begin
        SeminarLedgerEntry.SETRANGE(SeminarLedgerEntry."Entry No.", Rec."From Entry No.", Rec."To Entry No.");
        PAGE.RUN(PAGE::"Seminar Ledger Entries", SeminarLedgerEntry);
    end;

}
