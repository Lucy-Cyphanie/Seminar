table 50102 "Seminar Registration Header"
{
    Caption = 'Seminar Registration Header';
    DataClassification = CustomerContent;
    LookupPageId = "Seminar Registration list";
    DrillDownPageId = "Seminar Registration list";

    fields
    {
        field(1; "No."; Code[20])
        {
            Caption = 'No.';
            Editable = false;
            trigger OnValidate()

            begin
                IF "No." <> xRec."No." THEN BEGIN
                    SeminarSetup.GET;
                    NoSeriesMgt.TestManual(SeminarSetup."Seminar Registration Nos.");
                    "No. Series" := '';
                END;
            end;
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
            trigger OnValidate()

            begin
                IF "Starting Date" <> xRec."Starting Date" THEN
                    TESTFIELD(Status, Status::Planning);
            end;
        }
        field(3; "Seminar No."; Code[20])
        {
            Caption = 'Seminar No.';
            TableRelation = Seminar;
            trigger OnValidate()
            var

                Text002Lbl: Label 'You cannot change %1 because there are %2 records with %3 set to %4.', Comment = '%1 = Field Caption, %2 = Table Caption, %3 = Field Caption, %4 = Field Value';
            begin
                SeminarRegLine.RESET;
                SeminarRegLine.SETRANGE("Document No.", "No.");
                SeminarRegLine.SETRANGE(Registered, TRUE);
                IF NOT SeminarRegLine.ISEMPTY THEN
                    ERROR(Text002Lbl, FIELDCAPTION("Seminar No."), SeminarRegLine.TABLECAPTION, SeminarRegLine.FieldCaption(Registered),
                       TRUE);
                Seminar.GET("Seminar No.");
                Seminar.TESTFIELD(Blocked, FALSE);
                Seminar.TESTFIELD("Gen. Prod.Posting Group");
                Seminar.TESTFIELD("VAT Prod. Posting Group ");
                "Seminar Name" := Seminar.Name;
                Duration := Seminar."Seminar Duration";
                "Seminar Price" := Seminar."Seminar Price";
                "Gen. Prod.Posting Group" := Seminar."Gen. Prod.Posting Group";
                "VAT Prod. Posting Group " := Seminar."VAT Prod. Posting Group ";
                "Minimum Participants" := Seminar."Minimum  Participants ";
                "Maximum Participants" := Seminar."Maximum Participants";
            end;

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
            trigger OnValidate()
            var
                Text005Lbl: Label 'Do you want to update the %1 on all %2 lines that are not yet registered?', Comment = '%1 = Field Caption, %2 = Table Caption';
            begin
                if ("Seminar Price" <> xRec."Seminar Price") and (Status <> Status::Canceled) then begin
                    SeminarRegLine.Reset();
                    SeminarRegLine.SetRange("Document No.", "No.");
                    SeminarRegLine.SetRange(Registered, false);
                    if SeminarRegLine.FindSet(false, false) then
                        if Confirm(Text005Lbl, false, FieldCaption("Seminar Price"), SeminarRegLine.TableCaption()) then begin
                            repeat
                                SeminarRegLine.Validate("Seminar Price", "Seminar Price");
                                SeminarRegLine.Modify();
                            until SeminarRegLine.Next() = 0;
                            Modify();
                        end;
                end;
            end;
        }
        field(5; "Instructor Resource No."; Code[20])
        {
            Caption = 'Instructor Code.';
            TableRelation = Resource where(Type = const(Person));
        }
        field(6; "Instructor Name"; Text[100])
        {
            Caption = 'Instructor Name';
            Editable = false;
            FieldClass = FlowField;
            CalcFormula = lookup(Resource.Name where("No." = field("Instructor Resource No."), Type = const(Person)));
        }
        field(7; "Posting Date"; Date)
        {
            Caption = 'Posting Date';
        }
        field(90; "Posting No. Series"; Code[20])
        {
            Caption = 'Posting No.';
            TableRelation = "No. Series";
            trigger OnValidate()
            begin
                IF "Posting No. Series" <> '' THEN BEGIN
                    SeminarSetup.GET;
                    SeminarSetup.TESTFIELD("Seminar Registration Nos.");
                    SeminarSetup.TESTFIELD("Posted Seminar  Reg. Nos.");
                    NoSeriesMgt.TestSeries(SeminarSetup."Posted Seminar  Reg. Nos.", "Posting No. Series");
                END;
                TESTFIELD("Posting No.", '');
            end;

            trigger OnLookup()
            var
                SeminarRegHeader: Record "Seminar Registration Header";
            begin
                SeminarRegHeader := Rec;
                SeminarSetup.Get();
                SeminarSetup.TestField("Seminar Registration Nos.");
                SeminarSetup.TestField("Posted Seminar  Reg. Nos.");
                if NoSeriesMgt.LookupSeries(SeminarSetup."Posted Seminar  Reg. Nos.", SeminarRegHeader."Posting No. Series") then begin
                    SeminarRegHeader.Validate("Posting No. Series");
                    Rec := SeminarRegHeader;
                end;
            end;
        }
        field(91; "Posting No."; Code[20])
        {
            DataClassification = ToBeClassified;
            Caption = 'Posting No.';
            Editable = false;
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
            //TableRelation =
        }
        field(13; "Room Resource No."; Code[20])
        {
            Caption = 'Seminar Room No.';
            TableRelation = Resource where(Type = const(Machine));
            trigger OnValidate()
            var
                SeminarRoom: Record Resource;
                Text004Lbl: Label 'The number of participants (%1) exceeds the room capacity (%2). Do you want to change %3 to %4?', Comment = '%1 = Current Participants, %2 = Room Capacity, %3 = Field Caption, %4 = Room Capacity';
            begin
                IF "Room Resource No." = '' THEN BEGIN
                    "Seminar Room Name" := '';
                    "Seminar Room Address" := '';
                    "Seminar Room Address2" := '';
                    "Seminar Room Post Code" := '';
                    "Seminar Room City" := '';
                    "Seminar Room County" := '';
                    "Seminar Room Country Code" := '';
                END ELSE BEGIN
                    SeminarRoom.GET("Room Resource No.");
                    SeminarRoom.TestField(Type, SeminarRoom.Type::Machine);
                    SeminarRoom.TestField(Blocked, false);
                    "Seminar Room Name" := SeminarRoom.Name;
                    "Seminar Room Address" := SeminarRoom.Address;
                    "Seminar Room Address2" := SeminarRoom."Address 2";
                    "Seminar Room Post Code" := SeminarRoom."Post Code";
                    "Seminar Room City" := SeminarRoom.City;
                    "Seminar Room County" := SeminarRoom.County;
                    "Seminar Room Country Code" := SeminarRoom."Country/Region Code";
                END;

                if CurrFieldNo <> 0 then begin
                    if (SeminarRoom."Maximum Participants" <> 0) and (SeminarRoom."Maximum Participants" < "Maximum Participants") then begin
                        if Confirm(Text004Lbl, true, "Maximum Participants", SeminarRoom."Maximum Participants", FieldCaption("Maximum Participants"), SeminarRoom."Maximum Participants") then
                            "Maximum Participants" := SeminarRoom."Maximum Participants";
                    end;
                end;
            end;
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

            trigger OnValidate()
            var
                PostCodeRec: Record "Post Code";
            begin
                if "Seminar Room Post Code" <> '' then begin
                    if PostCodeRec.Get("Seminar Room Post Code") then begin
                        "Seminar Room City" := PostCodeRec.City;
                        "Seminar Room County" := PostCodeRec.County;
                        "Seminar Room Country Code" := PostCodeRec."Country/Region Code";
                    end;
                end;
            end;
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
            DataClassification = ToBeClassified;
            Caption = 'Comment';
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
        field(32; "Charge Type"; Enum "Seminar Charge Type")
        {
            DataClassification = CustomerContent;
            Caption = 'Charge Type';
        }
        field(40; "No. Printed"; Integer)
        {
            //Must not be editable. 
            Editable = false;
            Caption = 'No. Printed';
        }
        field(41; "Registered Participants"; Integer)
        {
            Editable = false;
            FieldClass = FlowField;
            CalcFormula = count("Seminar Registration Line" where("Document No." = field("No.")));
        }
    }
    keys
    {
        key(PK; "No.")
        {
            Clustered = true;
        }
    }
    var
        SeminarSetup: Record "Seminar Setup";
        NoSeriesMgt: Codeunit NoSeriesManagement;
        SeminarRegLine: Record "Seminar Registration Line";
        Seminar: Record Seminar;

    trigger OnInsert()

    begin
        IF "No." = '' THEN BEGIN
            SeminarSetup.GET;
            SeminarSetup.TESTFIELD("Seminar Registration Nos.");
            NoSeriesMgt.InitSeries(SeminarSetup."Seminar Registration Nos.", xRec."No. Series", 0D, "No.", "No. Series");
        END;
        InitRecord();
        IF GETFILTER("Seminar No.") <> '' THEN
            IF GETRANGEMIN("Seminar No.") = GETRANGEMAX("Seminar No.") THEN
                VALIDATE("Seminar No.", GETRANGEMIN("Seminar No."));
    end;

    trigger OnDelete()
    var
        SeminarCharge: Record "Seminar Charges";
        SeminarCommentLine: Record "Seminar Comment Line";
        Text001Lbl: Label 'You cannot delete %1 records that have %2 set to %3.', Comment = '%1 = Table Caption, %2 = Field Caption, %3 = Field Value';
        Text006Lbl: Label 'You cannot delete the registration because there are associated %1 records.', Comment = '%1 = Table Caption';
    begin
        TestField(Status, Status::Canceled);

        SeminarRegLine.Reset();
        SeminarRegLine.SetRange("Document No.", "No.");
        SeminarRegLine.SetRange(Registered, true);
        if SeminarRegLine.FindSet() then
            Error(Text001Lbl, SeminarRegLine.TableCaption, SeminarRegLine.FieldCaption(Registered), true);

        SeminarRegLine.SetRange(Registered);
        SeminarRegLine.DeleteAll(true);

        SeminarCharge.Reset();
        SeminarCharge.SetRange("Document No.", "No.");
        if not SeminarCharge.IsEmpty() then
            Error(Text006Lbl, SeminarCharge.TableCaption);

        SeminarCommentLine.Reset();
        SeminarCommentLine.SetRange("Document Type", SeminarCommentLine."Document Type"::Registration);
        SeminarCommentLine.SetRange("No.", "No.");
        SeminarCommentLine.DeleteAll();
    end;

    procedure InitRecord()
    begin
        if "Posting Date" = 0D then
            "Posting Date" := WorkDate();
        "Document Date" := WorkDate();
        SeminarSetup.Get();
        NoSeriesMgt.SetDefaultSeries("Posting No. Series", SeminarSetup."Posted Seminar  Reg. Nos.");
    end;

}
