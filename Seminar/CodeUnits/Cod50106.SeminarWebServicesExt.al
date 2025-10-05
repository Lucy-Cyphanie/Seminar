/*codeunit 50106 "Seminar Web Services Ext"
{
   /* procedure TestConnection(): Text[50]
     begin
         EXIT('Web Service is working!');
     end;
    procedure RegisterNewSeminar(
        SeminarName: Text[50];
        SeminarDuration: Decimal;
        MinParticipants: Integer;
        MaxParticipants: Integer;
        SeminarPrice: Decimal;
        RegisteredParticipants: Integer
    ): Code[20]
    var
        Seminar: Record Seminar;
        SeminarSetup: Record "Seminar Setup";
        NoSeriesMgt: Codeunit NoSeriesManagement;
    begin
        // Validate required fields
        IF SeminarName = '' THEN
            ERROR('Seminar Name cannot be blank.');

        IF MinParticipants <= 0 THEN
            ERROR('Minimum Participants must be greater than 0.');

        IF MaxParticipants <= 0 THEN
            ERROR('Maximum Participants must be greater than 0.');

        IF MaxParticipants < MinParticipants THEN
            ERROR('Maximum Participants cannot be less than Minimum Participants.');

        IF SeminarPrice <= 0 THEN
            ERROR('Seminar Price must be greater than 0.');

        // Initialize new seminar record
        Seminar.INIT;

        // Get number series for seminar
        SeminarSetup.GET;
        SeminarSetup.TESTFIELD("Seminar Nos.");
        NoSeriesMgt.InitSeries(SeminarSetup."Seminar Nos.", '', 0D, Seminar."No. ", Seminar."No. Series");

        // Set field values
        Seminar.VALIDATE(Name, SeminarName);
        Seminar.VALIDATE("Seminar Duration", SeminarDuration);
        Seminar.VALIDATE("Minimum  Participants ", MinParticipants);
        Seminar.VALIDATE("Maximum Participants", MaxParticipants);
        Seminar.VALIDATE("Seminar Price", SeminarPrice);

        // Insert the record
        Seminar.INSERT(TRUE);

        // Return the generated seminar number
        EXIT(Seminar."No. ");
    end;

    procedure UpdateSeminar(
        SeminarNo: Code[20];
        SeminarName: Text[50];
        SeminarDuration: Decimal;
        MinParticipants: Integer;
        MaxParticipants: Integer;
        SeminarPrice: Decimal): Boolean
    var
        Seminar: Record Seminar;
    begin
        // Check if seminar exists
        IF NOT Seminar.GET(SeminarNo) THEN
            ERROR('Seminar %1 does not exist.', SeminarNo);

        // Validate required fields
        IF SeminarName = '' THEN
            ERROR('Seminar Name cannot be blank.');

        IF MinParticipants <= 0 THEN
            ERROR('Minimum Participants must be greater than 0.');

        IF MaxParticipants <= 0 THEN
            ERROR('Maximum Participants must be greater than 0.');

        IF MaxParticipants < MinParticipants THEN
            ERROR('Maximum Participants cannot be less than Minimum Participants.');

        IF SeminarPrice <= 0 THEN
            ERROR('Seminar Price must be greater than 0.');

        // Update field values
        Seminar.VALIDATE(Name, SeminarName);
        Seminar.VALIDATE("Seminar Duration", SeminarDuration);
        Seminar.VALIDATE("Minimum  Participants ", MinParticipants);
        Seminar.VALIDATE("Maximum Participants", MaxParticipants);
        Seminar.VALIDATE("Seminar Price", SeminarPrice);

        // Modify the record
        Seminar.MODIFY(TRUE);

        EXIT(TRUE);
    end;

    procedure GetSeminarInfo(SeminarNo: Code[20]): Text[250]
    var
        Seminar: Record Seminar;
        SeminarInfo: Text[250];
    begin
        IF NOT Seminar.GET(SeminarNo) THEN
            ERROR('Seminar %1 does not exist.', SeminarNo);

        SeminarInfo := STRSUBSTNO('No: %1|Name: %2|Duration: %3|Min: %4|Max: %5|Price: %6',
            Seminar."No. ",
            Seminar.Name,
            Seminar."Seminar Duration",
            Seminar."Minimum  Participants ",
            Seminar."Maximum Participants",
            Seminar."Seminar Price");

        EXIT(SeminarInfo);
    end;

    procedure DeleteSeminar(SeminarNo: Code[20]): Boolean
    var
        Seminar: Record Seminar;
    begin
        IF NOT Seminar.GET(SeminarNo) THEN
            ERROR('Seminar %1 does not exist.', SeminarNo);

        Seminar.DELETE(TRUE);
        EXIT(TRUE);
    end;

    var
        Text001: Label 'You cannot register for this seminar. Maximum number of participants has already been reached.';
}*/
codeunit 50106 "Seminar Web Services Ext"
{
    // Existing functions remain unchanged
    // New functions added below
    [ServiceEnabled]
    procedure RegisterParticipant(
            SeminarNo: Code[20];
            CustomerNo: Code[20];
            ContactNo: Code[20];
            ContactName: Text[100];
            RegistrationDate: Date;
            var RegistrationNo: Code[20]
        ): Boolean
    var
        Seminar: Record Seminar;
        SeminarRegLine: Record "Seminar Registration Line";
        NoSeriesMgt: Codeunit NoSeriesManagement;
        SeminarSetup: Record "Seminar Setup";
        ParticipantCount: Integer;
    begin
        // Validate seminar exists
        if not Seminar.Get(SeminarNo) then
            Error('Seminar %1 does not exist.', SeminarNo);

        // Check if seminar is blocked
        if Seminar.Blocked then
            Error('Seminar %1 is blocked and not accepting registrations.', SeminarNo);

        // Check available capacity
        SeminarRegLine.SetRange("Document No.", SeminarRegHeader."No.");
        ParticipantCount := SeminarRegLine.Count();
        if ParticipantCount >= Seminar."Maximum Participants" then
            Error(Text001); // "Maximum participants reached" message

        // Get registration number series
        SeminarSetup.Get();
        SeminarSetup.TestField("Seminar Registration Nos.");
        RegistrationNo := NoSeriesMgt.GetNextNo(SeminarSetup."Seminar Registration Nos.", WorkDate(), true);

        // Create registration header
        SeminarRegHeader.Init();
        SeminarRegHeader."No." := RegistrationNo;
        SeminarRegHeader."Seminar No." := SeminarNo;
        SeminarRegHeader."Seminar Name" := Seminar.Name;
        SeminarRegHeader."Posting Date" := RegistrationDate;
        SeminarRegHeader."Document Date" := RegistrationDate;
        SeminarRegHeader.Status := SeminarRegHeader.Status::Planning;
        SeminarRegHeader."Duration" := Seminar."Seminar Duration";
        SeminarRegHeader."Minimum participants" := Seminar."Minimum  Participants ";
        SeminarRegHeader."Maximum participants" := Seminar."Maximum Participants";
        SeminarRegHeader."Seminar Price" := Seminar."Seminar Price";
        SeminarRegHeader."Gen. Prod.Posting Group" := Seminar."Gen. Prod.Posting Group";
        SeminarRegHeader."VAT Prod. Posting Group " := Seminar."VAT Prod. Posting Group ";
        SeminarRegHeader."Bill-to Customer No." := CustomerNo;
        if not SeminarRegHeader.Insert(true) then
            exit(false);

        // Create registration line
        SeminarRegLine.Init();
        SeminarRegLine."Document No." := RegistrationNo;
        SeminarRegLine."Line No." := 10000;
        SeminarRegLine."Participant Contact No." := ContactNo;
        SeminarRegLine."Participant Name" := ContactName;
        if not SeminarRegLine.Insert(true) then begin
            SeminarRegHeader.Delete(true);
            exit(false);
        end;

        exit(true);
    end;

    procedure GetSeminarAvailability(SeminarNo: Code[20]; var AvailableSpots: Integer; var IsFull: Boolean): Boolean
    var
        Seminar: Record Seminar;
        SeminarRegLine: Record "Seminar Registration Line";
        RegisteredCount: Integer;
    begin
        if not Seminar.Get(SeminarNo) then
            exit(false);

        SeminarRegHeader.Reset();
        SeminarRegHeader.SetRange("Seminar No.", SeminarNo);
        if SeminarRegHeader.FindFirst() then begin
            SeminarRegLine.SetRange("Document No.", SeminarRegHeader."No.");
            RegisteredCount := SeminarRegLine.Count();
            AvailableSpots := Seminar."Maximum Participants" - RegisteredCount;
            IsFull := (AvailableSpots <= 0);
        end else begin
            AvailableSpots := Seminar."Maximum Participants";
            IsFull := false;
        end;

        exit(true);
    end;

    procedure BlockSeminar(SeminarNo: Code[20]): Boolean
    var
        Seminar: Record Seminar;
    begin
        if not Seminar.Get(SeminarNo) then
            exit(false);

        Seminar.Blocked := true;
        exit(Seminar.Modify(true));
    end;

    procedure UnblockSeminar(SeminarNo: Code[20]): Boolean
    var
        Seminar: Record Seminar;
    begin
        if not Seminar.Get(SeminarNo) then
            exit(false);

        Seminar.Blocked := false;
        exit(Seminar.Modify(true));
    end;

    procedure GetSeminarPrice(SeminarNo: Code[20]; var Price: Decimal; var CurrencyCode: Code[10]): Boolean
    var
        Seminar: Record Seminar;
    begin
        if not Seminar.Get(SeminarNo) then
            exit(false);

        Price := Seminar."Seminar Price";
        CurrencyCode := ''; // Add currency logic if needed
        exit(true);
    end;

    // Existing variables
    var
        Text001: Label 'You cannot register for this seminar. Maximum number of participants has already been reached.';
        Text002: Label 'Seminar not found';
        Text003: Label 'Registration failed';
        SeminarRegHeader: Record "Seminar Registration Header";
}