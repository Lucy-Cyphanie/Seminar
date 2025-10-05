table 50104 "Seminar Charges"
{
    Caption = 'Seminar Charges';
    DataClassification = ToBeClassified;

    fields
    {
        // Corrected field code for Seminar Charges table
        field(1; "No."; Code[20])
        {
            Caption = 'No.';
            TableRelation = IF (Type = CONST(Resource)) Resource
            ELSE IF (Type = CONST("G/L Account")) "G/L Account";
            trigger OnValidate()
            var
                Resource: Record Resource;
                GLAccount: Record "G/L Account";
            begin
                CASE Type OF
                    Type::Resource:
                        BEGIN
                            Resource.GET("No.");
                            Resource.TESTFIELD(Blocked, FALSE);
                            Resource.TESTFIELD("Gen. Prod. Posting Group");
                            Description := Resource.Name;
                            "Gen. Prod. Posting Group" := Resource."Gen. Prod. Posting Group";
                            "VAT Prod. Posting Group" := Resource."VAT Prod. Posting Group";
                            "Unit of Measure Code" := Resource."Base Unit of Measure";
                            "Unit Price" := Resource."Unit Price";
                        END;
                    Type::"G/L Account":
                        BEGIN
                            GLAccount.GET("No.");
                            GLAccount.CheckGLAcc();
                            GLAccount.TESTFIELD("Direct Posting", TRUE);
                            Description := GLAccount.Name;
                            "Gen. Prod. Posting Group" := GLAccount."Gen. Prod. Posting Group";
                            "VAT Prod. Posting Group" := GLAccount."VAT Prod. Posting Group";
                        END;
                END;
            end;
        }
        field(9; Type; Option)
        {
            OptionMembers = Resource,"G/L Account";
            Caption = 'Type';
            trigger OnValidate()
            begin
                IF Type <> xRec.Type THEN BEGIN
                    Description := '';
                END;
            end;
        }
        field(2; Description; Text[300])
        {
            Caption = 'Description';
        }
        field(3; Quantity; Integer)
        {
            Caption = 'Quantity';
            trigger OnValidate()
            begin
                "Total Price" := ROUND("Unit Price" * Quantity, 0.01);
            end;
        }
        field(11; "Total Price"; Decimal)
        {
            Caption = 'Total Price';
        }
        field(4; "Unit of Measure Code"; Code[10])
        {
            Caption = 'Unit of Measure Code';
            TableRelation = IF (Type = CONST(Resource)) "Resource Unit of Measure".Code WHERE("Resource No." = FIELD("No."))
            ELSE
            "Unit of Measure";
            trigger OnValidate()
            var
                Resource: Record Resource;
                ResourceUOM: Record "Resource Unit of Measure";
                GLSetup: Record "General Ledger Setup";
            begin
                CASE Type OF
                    Type::Resource:
                        BEGIN
                            IF "No." <> '' THEN BEGIN
                                Resource.GET("No.");
                                IF "Unit of Measure Code" = '' THEN BEGIN
                                    "Unit of Measure Code" := Resource."Base Unit of Measure";
                                END;

                                IF ResourceUOM.GET("No.", "Unit of Measure Code") THEN BEGIN
                                    "Qty. per Unit of Measure" := ResourceUOM."Qty. per Unit of Measure";
                                END ELSE BEGIN
                                    "Qty. per Unit of Measure" := 1;
                                END;

                                // Calculate Total Price with proper rounding
                                GLSetup.GET();
                                "Unit Price" := Resource."Unit Price";
                                "Total Price" := ROUND("Unit Price" * "Qty. per Unit of Measure" * Quantity, GLSetup."Amount Rounding Precision");
                            END;
                        END;
                    Type::"G/L Account":
                        BEGIN
                            "Qty. per Unit of Measure" := 1;
                            "Unit of Measure Code" := '';

                            // Recalculate Total Price for G/L Account
                            GLSetup.GET();
                            "Total Price" := ROUND("Unit Price" * Quantity, GLSetup."Amount Rounding Precision");
                        END;
                END;
            end;
        }
        field(5; "Bill-to Customer No."; Code[20])
        {
            Caption = 'Bill-to Customer No.';
            TableRelation = Customer;
        }
        field(12; "Qty. per Unit of Measure"; Decimal)
        {
            Caption = 'Qty. per Unit of Measure';
            DecimalPlaces = 0 : 5;
            Editable = false;
        }
        field(6; "Gen. Prod. Posting Group"; Code[10])
        {
            Caption = 'Gen. Prod. Posting Group';
            TableRelation = "Gen. Product Posting Group";
            DataClassification = CustomerContent;
        }
        field(10; "VAT Prod. Posting Group"; Code[10])
        {
            Caption = 'VAT Prod. Posting Group';
            DataClassification = CustomerContent;
            TableRelation = "VAT Product Posting Group";
        }
        field(7; "Unit Price"; Decimal)
        {
            Caption = 'Unit Price';
            trigger OnValidate()
            begin
                "Total Price" := ROUND("Unit Price" * Quantity, 0.01);
            end;
        }
        field(8; "Document No."; Code[20])
        {
            DataClassification = ToBeClassified;
            Caption = 'Document No.';
            TableRelation = "Seminar Registration Header";
        }
        field(13; "To Invoice"; Boolean)
        {
            Caption = 'To Invoice';
            DataClassification = CustomerContent;
            InitValue = true;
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
