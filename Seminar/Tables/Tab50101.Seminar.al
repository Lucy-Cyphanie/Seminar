table 50101 Seminar
{
    Caption = 'Seminar';
    DataClassification = ToBeClassified;
    //LookupPageId = 50101;

    fields
    {
        field(1; "No. "; Code[20])
        {
            Caption = 'No. ';
            Editable = false;
            trigger OnValidate()
            begin
                IF "No. " <> xRec."No. " THEN BEGIN
                    SeminarSetup.GET;
                    NoSeriesMgt.TestManual(SeminarSetup."Seminar Nos.");
                    "No. Series" := '';
                END;
            end;
        }
        field(2; Name; Text[50])
        {
            Caption = 'Name ';
            NotBlank = true;
            trigger OnValidate()
            begin
                IF ("Search Name" = UPPERCASE(xRec.Name)) OR ("Search Name" = '') THEN BEGIN
                    "Search Name" := Name;
                END;
            end;
        }
        field(3; "Seminar Duration"; Decimal)
        {
            Caption = 'Seminar  Duration ';
            DecimalPlaces = 0 : 1;
        }
        field(4; "Minimum  Participants "; Integer)
        {
            Caption = 'Minimum  Participants ';
            NotBlank = true;
        }
        field(5; "Maximum Participants"; Integer)
        {
            Caption = 'Maximum Participants';
            NotBlank = true;
        }
        field(6; "Search Name"; Code[50])
        {
            Caption = 'Search Name';
            Editable = false;
        }
        field(7; Blocked; Boolean)
        {
            Caption = 'Blocked';
        }
        field(8; "Last Date Modified"; Date)
        {
            Caption = 'Last Date Modified';
            Editable = false;
        }
        field(9; "Has Comments"; Boolean)
        {
            Caption = 'Has Comment';
            Editable = false;
            FieldClass = FlowField;
            CalcFormula = exist("Comment Line" where("Table Name" = const(Seminar), "No." = field("No. ")));
        }
        field(10; "Seminar Price"; Decimal)
        {
            DataClassification = ToBeClassified;
            Caption = 'Seminar Price';
            AutoFormatType = 1;
            NotBlank = true;
        }
        field(11; "Gen. Prod.Posting Group"; Code[10])
        {
            DataClassification = ToBeClassified;
            Caption = 'Gen. Prod.Posting Group';
            TableRelation = "Gen. Product Posting Group";
            trigger OnValidate()
            var
                GenProdPostingGroup: Record "Gen. Product Posting Group";
            begin
                if xRec."Gen. Prod.Posting Group" <> "Gen. Prod.Posting Group" then begin
                    if "Gen. Prod.Posting Group" <> '' then begin
                        if GenProdPostingGroup.Get("Gen. Prod.Posting Group") then begin
                            if GenProdPostingGroup."Def. VAT Prod. Posting Group" <> '' then
                                Validate("VAT Prod. Posting Group ", GenProdPostingGroup."Def. VAT Prod. Posting Group")
                            else
                                Validate("VAT Prod. Posting Group ", '');
                        end;
                    end else
                        Validate("VAT Prod. Posting Group ", '');
                end;
            end;
        }
        field(12; "VAT Prod. Posting Group "; Code[10])
        {
            DataClassification = ToBeClassified;
            Caption = 'VAT Prod. Posting Group';
            TableRelation = "VAT Product Posting Group";
            Editable = false;
        }
        field(13; "No. Series"; Code[10])
        {
            DataClassification = ToBeClassified;
            Editable = false;
            TableRelation = "No. Series";
        }
        field(14; "Date Filter"; Date)
        {
            FieldClass = FlowFilter;
        }
        field(15; "Charge Type Filter"; Enum "Seminar Charge Type")
        {
            FieldClass = FlowFilter;
        }
        field(16; "Total Price"; Decimal)
        {
            FieldClass = FlowField;
            Editable = false;
            AutoFormatType = 1;
            CalcFormula = sum("Seminar Ledger Entry"."Total Price" where("Seminar No." = field("No. "), "Posting Date" = field("Date Filter"), "Charge Type" = field("Charge Type Filter")));
        }
        field(17; "Total Price (Not Chargeable)"; Decimal)
        {
            Editable = false;
            AutoFormatType = 1;
            FieldClass = FlowField;
            CalcFormula = sum("Seminar Ledger Entry"."Total Price" where("Seminar No." = field("No. "), Chargeable = const(false), "Posting Date" = field("Date Filter"), "Charge Type" = field("Charge Type Filter")));
        }
        field(18; "Total Price (Chargeable)"; Decimal)
        {
            Editable = false;
            AutoFormatType = 1;
            FieldClass = FlowField;
            CalcFormula = sum("Seminar Ledger Entry"."Total Price" where("Seminar No." = field("No. "), Chargeable = const(true), "Posting Date" = field("Date Filter"), "Charge Type" = field("Charge Type Filter")));
        }
        field(19; "Global Dimension 1 Code"; Code[20])
        {
            DataClassification = ToBeClassified;
            TableRelation = "Dimension Value".Code where("Global Dimension No." = const(1));
            CaptionClass = '1,1,1';
        }
        field(20; "Global Dimension 2 Code"; Code[20])
        {
            DataClassification = ToBeClassified;
            TableRelation = "Dimension Value".Code where("Global Dimension No." = const(2));
            CaptionClass = '1,1,2';
        }
    }
    keys
    {
        key(PK; "No. ")
        {
            Clustered = true;
        }
        key(SK; "Search Name") { }
    }
    var
        SeminarSetup: Record "Seminar Setup";
        CommentLine: Record "Comment Line";
        Seminar: Record Seminar;
        GenProdPostingGroup: Record "Gen. Product Posting Group";
        NoSeriesMgt: Codeunit NoSeriesManagement;
        DimMgt: Codeunit DimensionManagement;

    trigger OnInsert()
    begin
        IF "No. " = '' THEN BEGIN
            SeminarSetup.GET;
            SeminarSetup.TESTFIELD("Seminar Nos.");
            NoSeriesMgt.InitSeries(SeminarSetup."Seminar Nos.", xRec."No. Series", 0D, "No. ", "No. Series");
        END;
        DimMgt.UpdateDefaultDim(Database::Seminar, "No. ", "Global Dimension 1 Code", "Global Dimension 2 Code");
    end;

    trigger OnModify()
    begin
        "Last Date Modified" := Today;
    end;

    trigger OnRename()

    begin
        "Last Date Modified" := Today;
    end;

    trigger OnDelete()
    begin
        CommentLine.RESET;
        CommentLine.SETRANGE("Table Name", CommentLine."Table Name"::Seminar);
        CommentLine.SETRANGE("No.", "No. ");
        CommentLine.DELETEALL;

        DimMgt.DeleteDefaultDim(DATABASE::Seminar, "No. ");
    end;

    procedure AssistEdit(): Boolean
    begin
        with Seminar DO BEGIN
            Seminar := Rec;
            SeminarSetup.GET;
            SeminarSetup.TESTFIELD("Seminar Nos.");
            IF NoSeriesMgt.SelectSeries(SeminarSetup."Seminar Nos.", xRec."No. Series", "No. Series") THEN BEGIN
                NoSeriesMgt.SetSeries("No. ");
                Rec := Seminar;
                EXIT(TRUE);
            END;
        END;
    end;

    procedure ValidateDimValueCode(FieldNumber: Integer; var ShortcutDimCode: Code[20])
    begin
        DimMgt.ValidateDimValueCode(FieldNumber, ShortcutDimCode);
        DimMgt.SaveDefaultDim(DATABASE::Customer, "No. ", FieldNumber, ShortcutDimCode);
        MODIFY;
    end;
}
