table 50417 "Assay Line"
{
    // version QC1.00

    //  Software Technologies
    // -----------------------------------------
    // Project : Quality Control Addon
    // QC1.00.00
    // No. Sign          Dev     Date            Description
    // --------------------------------------------------------------------------
    // 01   QC1.00.00    GB   07-20-09  New Table

    Caption = 'Assay Line';
    DataClassification = CustomerContent;

    fields
    {
        field(1; "Assay No."; Code[20])
        {
            Caption = 'Assay No.';
            TableRelation = "Assay Header";
        }
        field(2; "Line No."; Integer)
        {
            Caption = 'Line No.';
        }
        field(3; "Character Code"; Code[20])
        {
            Caption = 'Character Code';
            TableRelation = Characteristic.Code;

            trigger OnValidate();
            begin
                if Characterstic.GET("Character Code") then begin
                    Description := Characterstic.Description;
                    "Unit of Measure Code" := Characterstic."Unit of Measure Code";
                    Qualitative := Characterstic.Qualitative;
                end;
            end;
        }
        field(4; Description; Text[50])
        {
            Caption = 'Description';
            NotBlank = false;
        }
        field(6; "Normal Value (Num)"; Decimal)
        {
            BlankZero = true;
            Caption = 'Normal Value (Num)';
            DecimalPlaces = 0 : 5;

            trigger OnValidate();
            begin
                if "Normal Value (Num)" <> 0 then
                    TESTFIELD(Qualitative, false);
                if ("Max. Value (Num)" = 0) and ("Normal Value (Num)" < "Min. Value (Num)") then
                    ERROR(Text000, FIELDCAPTION("Normal Value (Num)"), FIELDCAPTION("Min. Value (Num)"));

                if "Max. Value (Num)" <> 0 then
                    if ("Normal Value (Num)" < "Min. Value (Num)") or ("Normal Value (Num)" > "Max. Value (Num)") then
                        ERROR(Text001, FIELDCAPTION("Normal Value (Num)"), FIELDCAPTION("Min. Value (Num)"), FIELDCAPTION("Max. Value (Num)"));
            end;
        }
        field(7; "Min. Value (Num)"; Decimal)
        {
            BlankZero = true;
            Caption = 'Min. Value (Num)';
            DecimalPlaces = 0 : 5;

            trigger OnValidate();
            begin
                VALIDATE("Max. Value (Num)");
                VALIDATE("Normal Value (Num)");
            end;
        }
        field(8; "Max. Value (Num)"; Decimal)
        {
            BlankZero = true;
            Caption = 'Max. Value (Num)';
            DecimalPlaces = 0 : 5;

            trigger OnValidate();
            begin
                if ("Max. Value (Num)" < "Min. Value (Num)") and ("Max. Value (Num)" <> 0) then
                    ERROR(Text003, FIELDCAPTION("Min. Value (Num)"), FIELDCAPTION("Max. Value (Num)"), "Line No.");
                VALIDATE("Normal Value (Num)");
            end;
        }
        field(9; "Normal Value (Char)"; Code[20])
        {
            Caption = 'Normal Value (Char)';

            trigger OnValidate();
            begin
                if "Normal Value (Char)" <> '' then
                    TESTFIELD(Qualitative, true);
            end;
        }
        field(10; "Min. Value (Char)"; Code[20])
        {
            Caption = 'Min. Value (Char)';

            trigger OnValidate();
            begin
                VALIDATE("Normal Value (Char)");
            end;
        }
        field(11; "Max. Value (Char)"; Code[20])
        {
            Caption = 'Max. Value (Char)';

            trigger OnValidate();
            begin
                VALIDATE("Normal Value (Char)");
            end;
        }
        field(13; "Unit of Measure Code"; Code[20])
        {
            Caption = 'Unit of Measure Code';
            TableRelation = "Unit of Measure";
        }
        field(14; Qualitative; Boolean)
        {
            Caption = 'Qualitative';
        }
    }

    keys
    {
        key(Key1; "Assay No.", "Line No.")
        {
        }
    }

    fieldgroups
    {
    }

    trigger OnDelete();
    begin
        TestStatus;
    end;

    trigger OnInsert();
    begin
        TESTFIELD("Character Code");
        TestStatus;
    end;

    trigger OnModify();
    begin
        TESTFIELD("Character Code");
        TestStatus;
    end;

    var
        Characterstic: Record Characteristic;
        AssayHeader: Record "Assay Header";
        Text000: Label '%1 should not be less than %2.';
        Text001: Label '%1 should be within %2 and %3.';
        Text003: Label '%1 should not be greater than %2 Specification Line %3.';

    procedure TestStatus();
    begin
        AssayHeader.GET("Assay No.");
        if AssayHeader.Status = AssayHeader.Status::"Under Development" then
            AssayHeader.FIELDERROR(Status);
    end;
}

