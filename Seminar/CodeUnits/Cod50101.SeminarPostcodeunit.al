codeunit 50101 "Seminar-Post codeunit"
{
    TableNo = "Seminar Registration Header";

    var
        FromDocumentType: Enum "Seminar Document Type";
        FromNumber: Code[20];
        ToDocumentType: Enum "Seminar Document Type";
        ToNumber: Code[20];
        SeminarCharge: Record "Seminar Charges";
        PstdSeminarCharge: Record "Posted Seminar Charge";
        SeminarRegHeader: Record "Seminar Registration Header";
        PstdSeminarRegHeader: Record "Posted Seminar Reg. Header";
        //Resource: Record Resource;
        ResJnlLine: Record "Res. Journal Line";
        ResJnlPostLine: Codeunit "Res. Jnl.-Post Line";
        ResLedgEntry: Record "Res. Ledger Entry";
        SeminarJnlLine: Record "Seminar Journal Line Table ";
        Instructor: Record Resource;
        Room: Record Resource;
        SeminarRegLine: Record "Seminar Registration Line";
        SeminarJnlPostLine: Codeunit "Seminar Jnl.-Post Line";
        Text001: Label 'There is no participant to post.';
        Text002: Label 'Checking lines     #2######', Comment = '#2 = Line counter or status';
        Text003: Label 'Seminar Registration', Comment = 'Document type being processed';
        SourceCodeSetup: Record "Source Code Setup";
        SeminarCommentLine: Record "Seminar Comment Line";
        LineCount: Integer;
        Window: Dialog;
        NoSeries: Codeunit "No. Series";
        PstdSeminarRegLine: Record "Posted Seminar Reg. Line ";
        Text004: Label 'Posting Registration %1 to %2', Comment = '%1 = Registration No., %2 = Posted Registration No.';


    trigger OnRun()
    begin
        CLEARALL;
        SeminarRegHeader := Rec;
        WITH SeminarRegHeader DO BEGIN
            SeminarRegHeader.TESTFIELD("Posting Date");
            TESTFIELD("Document Date");
            TESTFIELD("Seminar No.");
            TESTFIELD(Duration);
            TESTFIELD("Instructor Resource No.");
            TESTFIELD("Room Resource No.");
            TESTFIELD(Status, Status::Closed);
            SeminarRegLine.RESET;
            SeminarRegLine.SETRANGE("Document No.", "No.");
            IF SeminarRegLine.ISEMPTY THEN
                ERROR(Text001);
            Window.OPEN('#1#################################\\' + Text002);
            Window.UPDATE(1, STRSUBSTNO('%1 %2', Text003, "No."));
            IF SeminarRegHeader."Posting No." = '' THEN BEGIN
                SeminarRegHeader.TESTFIELD("Posting No. Series");
                SeminarRegHeader."Posting No." := NoSeries.GetNextNo(SeminarRegHeader."Posting No. Series", SeminarRegHeader."Posting Date", TRUE);
                SeminarRegHeader.MODIFY;
                COMMIT;
            END;
            SeminarRegLine.LOCKTABLE;
            SourceCodeSetup.GET;
            SourceCode := SourceCodeSetup.Seminar;
            PstdSeminarRegHeader.INIT;
            PstdSeminarRegHeader.TRANSFERFIELDS(SeminarRegHeader);
            PstdSeminarRegHeader."No." := "Posting No.";
            PstdSeminarRegHeader."No. Series" := "Posting No. Series";
            PstdSeminarRegHeader.SourceCode := SourceCode;
            PstdSeminarRegHeader."User ID" := UserID;
            PstdSeminarRegHeader.INSERT;
            Window.UPDATE(1, STRSUBSTNO(Text004, "No.", PstdSeminarRegHeader."No."));
            CopyCommentLines(SeminarCommentLine."Document Type"::Registration, Rec."No.",
       SeminarCommentLine."Document Type"::"Posted Registration", PstdSeminarRegHeader."No.");
            CopyCharges(Rec."No.", PstdSeminarRegHeader."No.");
            LineCount := 0;
            SeminarRegLine.RESET;
            SeminarRegLine.SETRANGE("Document No.", "No.");
            IF SeminarRegLine.FINDSET THEN BEGIN
                REPEAT
                    LineCount := LineCount + 1;
                    Window.UPDATE(2, LineCount);

                    SeminarRegLine.TESTFIELD("Bill-to Customer No.");
                    SeminarRegLine.TESTFIELD("Participant Contact No.");
                    IF NOT SeminarRegLine."To Invoice" THEN BEGIN
                        SeminarRegLine."Seminar Price" := 0;
                        SeminarRegLine."Line Discount %" := 0;
                        SeminarRegLine."Line Discount Amount" := 0;
                        SeminarRegLine.Amount := 0;
                    END;

                    // Post seminar entry 
                    PostSeminarJnlLine(SeminarJnlLine."Charge Type"::Participant); // Participant 

                    // Insert posted seminar registration line 
                    PstdSeminarRegLine.INIT;
                    PstdSeminarRegLine.TRANSFERFIELDS(SeminarRegLine);
                    PstdSeminarRegLine."Document No." := PstdSeminarRegHeader."No.";
                    PstdSeminarRegLine.INSERT;
                UNTIL SeminarRegLine.NEXT = 0;
                // Post charges to seminar ledger 
                PostCharges;

                // Post instructor to seminar ledger 
                PostSeminarJnlLine(SeminarJnlLine."Charge Type"::Instructor); // Instructor 
                                                                              // Post seminar room to seminar ledger 
                PostSeminarJnlLine(SeminarJnlLine."Charge Type"::Room); // Room
                Rec.DELETE;
                SeminarRegLine.DELETEALL;

                SeminarCommentLine.SETRANGE("Document Type",
                  SeminarCommentLine."Document Type"::Registration);
                SeminarCommentLine.SETRANGE("No.", Rec."No.");
                SeminarCommentLine.DELETEALL;

                SeminarCharge.SETRANGE(Description);
                SeminarCharge.DELETEALL;
                Rec := SeminarRegHeader;
            END;

        END;
        Rec := SeminarRegHeader;
    end;

    procedure CopyCommentLines(FromDocType: Enum "Seminar Document Type"; FromNo: Code[20]; ToDocType: Enum "Seminar Document Type"; ToNo: Code[20])
    var
        SeminarCommentLine: Record "Seminar Comment Line";
        SeminarCommentLine2: Record "Seminar Comment Line";
    begin
        SeminarCommentLine.RESET;
        SeminarCommentLine.SETRANGE("Document Type", FromDocType);
        SeminarCommentLine.SETRANGE("No.", FromNo);
        IF SeminarCommentLine.FINDSET(FALSE) THEN BEGIN
            REPEAT
                SeminarCommentLine2 := SeminarCommentLine;
                SeminarCommentLine2."Document Type" := ToDocType;
                SeminarCommentLine2."No." := ToNo;
                SeminarCommentLine2.INSERT;
            UNTIL SeminarCommentLine.NEXT = 0;
        END;
    end;

    procedure CopyCharges(FromNumber: Code[20]; ToNumber: Code[20])
    begin
        SeminarCharge.RESET;
        SeminarCharge.SETRANGE("Document No.", FromNumber);
        IF SeminarCharge.FINDSET(FALSE) THEN BEGIN
            REPEAT
                PstdSeminarCharge.TRANSFERFIELDS(SeminarCharge);
                PstdSeminarCharge."Document No." := ToNumber;
                PstdSeminarCharge.INSERT;
            UNTIL SeminarCharge.NEXT = 0;
        END;
    end;

    procedure PostResJnlLine(Resource: Record Resource): Integer
    begin

        Resource.TESTFIELD("Quantity Per Day");
        ResJnlLine.INIT;
        ResJnlLine."Entry Type" := ResJnlLine."Entry Type"::Usage;
        ResJnlLine."Document No." := PstdSeminarRegHeader."No.";
        ResJnlLine."Resource No." := Resource."No.";
        ResJnlLine."Posting Date" := SeminarRegHeader."Posting Date";
        ResJnlLine."Reason Code" := SeminarRegHeader."Reason Code";
        ResJnlLine.Description := SeminarRegHeader."Seminar Name";
        ResJnlLine."Gen. Prod. Posting Group" := SeminarRegHeader."Gen. Prod.Posting Group";
        ResJnlLine."Posting No. Series" := SeminarRegHeader."Posting No. Series";
        ResJnlLine."Source Code" := SeminarRegHeader.SourceCode;
        ResJnlLine."Resource No." := Resource."No.";
        ResJnlLine."Unit of Measure Code" := Resource."Base Unit of Measure";
        ResJnlLine."Unit Cost" := Resource."Unit Cost";
        ResJnlLine."Qty. per Unit of Measure" := 1;
        ResJnlLine.Quantity := SeminarRegHeader.Duration * Resource."Quantity Per Day";
        ResJnlLine."Total Cost" := ResJnlLine."Unit Cost" * ResJnlLine.Quantity;
        ResJnlLine."Seminar No." := SeminarRegHeader."Seminar No.";
        ResJnlLine."Seminar Registration No." := PstdSeminarRegHeader."No.";
        ResJnlPostLine.RunWithCheck(ResJnlLine);

        ResLedgEntry.FINDLAST;
        EXIT(ResLedgEntry."Entry No.");

    end;

    procedure PostSeminarJnlLine(ChargeType: Enum "Seminar Charge Type")
    begin
        SeminarJnlLine.INIT;
        SeminarJnlLine."Seminar No." := SeminarRegHeader."Seminar No.";
        SeminarJnlLine."Posting Date" := SeminarRegHeader."Posting Date";
        SeminarJnlLine."Document Date" := SeminarRegHeader."Document Date";
        SeminarJnlLine."Document No." := PstdSeminarRegHeader."No.";
        SeminarJnlLine."Charge Type" := ChargeType; // Use the passed parameter instead of header value
        SeminarJnlLine."Source Type" := SeminarJnlLine."Source Type"::Seminar;
        SeminarJnlLine."Source No." := SeminarRegHeader."Seminar No.";
        SeminarJnlLine."Source Code" := SeminarRegHeader.SourceCode;
        SeminarJnlLine."Reason Code" := SeminarRegHeader."Reason Code";
        SeminarJnlLine."Posting No. Series" := SeminarRegHeader."Posting No. Series";

        CASE ChargeType OF
            ChargeType::Instructor:
                BEGIN
                    Instructor.GET(SeminarRegHeader."Instructor Resource No.");
                    SeminarJnlLine."Instructor Code" := SeminarRegHeader."Instructor Resource No.";
                    SeminarJnlLine.Description := Instructor.Name;
                    SeminarJnlLine.Chargeable := FALSE;
                    SeminarJnlLine."No. of Participants" := SeminarRegHeader.Duration;
                    SeminarJnlLine."Res. Ledger Entry No." := PostResJnlLine(Instructor);
                END;
            ChargeType::Room:
                BEGIN
                    Room.GET(SeminarRegHeader."Room Resource No.");
                    SeminarJnlLine."Seminar Room Code" := SeminarRegHeader."Room Resource No.";
                    SeminarJnlLine.Description := Room.Name;
                    SeminarJnlLine.Chargeable := FALSE;
                    SeminarJnlLine."No. of Participants" := SeminarRegHeader.Duration;
                    SeminarJnlLine."Res. Ledger Entry No." := PostResJnlLine(Room);
                END;
            ChargeType::Participant:
                BEGIN
                    SeminarJnlLine."Bill-to Customer No." := SeminarRegLine."Bill-to Customer No.";
                    SeminarJnlLine."Participant Contact No." := SeminarRegLine."Participant Contact No.";
                    SeminarJnlLine."Participant Name" := SeminarRegLine."Participant Name";
                    SeminarJnlLine.Description := SeminarRegLine."Participant Name";
                    SeminarJnlLine.Chargeable := SeminarRegLine."To Invoice";
                    SeminarJnlLine."No. of Participants" := 1;
                    SeminarJnlLine."Unit Price" := SeminarRegLine.Amount;
                    SeminarJnlLine."Total Price" := SeminarRegLine.Amount;
                END;
            ChargeType::Charge:
                BEGIN
                    SeminarJnlLine.Description := SeminarCharge.Description;
                    SeminarJnlLine."Bill-to Customer No." := SeminarCharge."Bill-to Customer No.";
                    SeminarJnlLine.Type := SeminarCharge.Type;
                    SeminarJnlLine."No. of Participants" := SeminarCharge.Quantity;
                    SeminarJnlLine."Unit Price" := SeminarCharge."Unit Price";
                    SeminarJnlLine."Total Price" := SeminarCharge."Total Price";
                    SeminarJnlLine.Chargeable := SeminarCharge."To Invoice";
                END;
        END;
        SeminarJnlPostLine.RunWithCheck(SeminarJnlLine);
    end;

    procedure PostCharges()
    begin
        SeminarCharge.RESET;
        SeminarCharge.SETRANGE("Document No.", SeminarRegHeader."No.");
        IF SeminarCharge.FINDSET THEN BEGIN
            REPEAT
                PostSeminarJnlLine(SeminarJnlLine."Charge Type"::Charge); // Charge 
            UNTIL SeminarCharge.NEXT = 0;
        END;
    end;

}