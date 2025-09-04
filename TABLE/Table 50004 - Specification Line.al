table 50404 "Specification Line"
{

    Caption = 'Specification Line';
    DataClassification = CustomerContent;
    DrillDownPageId = "Specification Line List";
    LookupPageId = "Specification Line List";

    fields
    {
        field(1; "Spec ID"; Code[20])
        {
            Caption = 'Spec ID';
            TableRelation = "Specification Header"."Spec ID";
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
                if "Character Type" = "Character Type"::Standard then
                    if Characterstic.GET("Character Code") then begin
                        "Inspection Group Code" := Characterstic."Inspection Group Code";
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
        field(5; "Sampling Code"; Code[20])
        {
            Caption = 'Sampling Code';
            TableRelation = "Sampling Plan Header".Code;

            trigger OnValidate();
            begin
                if "Sampling Code" <> '' then
                    TESTFIELD("Character Type", "Character Type"::"Begin");
            end;
        }
        field(6; "Normal Value (Num)"; Decimal)
        {
            BlankZero = true;
            Caption = 'Normal Value (Num)';
            DecimalPlaces = 0 : 5;

            trigger OnValidate();
            begin
                TESTFIELD("Character Type", "Character Type"::Standard);
                TESTFIELD(Qualitative, false);
                TESTFIELD("Character Type", "Character Type"::Standard);
                if ("Max. Value (Num)" = 0) and ("Normal Value (Num)" < "Min. Value (Num)") then
                    ERROR(Text002, FIELDCAPTION("Normal Value (Num)"), FIELDCAPTION("Min. Value (Num)"));

                if "Max. Value (Num)" <> 0 then
                    if ("Normal Value (Num)" < "Min. Value (Num)") or ("Normal Value (Num)" > "Max. Value (Num)") then
                        ERROR(Text003, FIELDCAPTION("Normal Value (Num)"), FIELDCAPTION("Min. Value (Num)"), FIELDCAPTION("Max. Value (Num)"));
            end;
        }
        field(7; "Min. Value (Num)"; Decimal)
        {
            BlankZero = true;
            Caption = 'Min. Value (Num)';
            DecimalPlaces = 0 : 5;

            trigger OnValidate();
            begin
                //VALIDATE("Max. Value (Num)");
                //VALIDATE("Normal Value (Num)");
            end;
        }
        field(8; "Max. Value (Num)"; Decimal)
        {
            BlankZero = true;
            Caption = 'Max. Value (Num)';
            DecimalPlaces = 0 : 5;

            trigger OnValidate();
            begin
                // if ("Max. Value (Num)" < "Min. Value (Num)") and ("Max. Value (Num)" <> 0) then
                //     ERROR(Text004, FIELDCAPTION("Min. Value (Num)"), FIELDCAPTION("Max. Value (Num)"), "Line No.");
                // VALIDATE("Normal Value (Num)");
                //Tmy/Samia//210324//Commenting the above code as per bug 183 
            end;
        }
        field(9; "Normal Value (Char)"; Code[20])
        {
            Caption = 'Normal Value (Char)';

            // trigger OnValidate();
            // begin
            //     if "Normal Value (Char)" <> '' then begin
            //         TESTFIELD("Character Type", "Character Type"::Standard);
            //         TESTFIELD(Qualitative, true);
            //     end;
            // end;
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
        field(12; "Inspection Group Code"; Code[20])
        {
            Caption = 'Inspection Group Code';
            TableRelation = "Inspection Group";

            trigger OnValidate();
            begin
                if "Inspection Group Code" <> '' then
                    VALIDATE("Sampling Code");
            end;
        }
        field(13; "Unit of Measure Code"; Code[20])
        {
            Caption = 'Unit of Measure Code';
            TableRelation = "Unit of Measure";

            trigger OnValidate();
            begin
                if "Unit of Measure Code" <> '' then
                    TESTFIELD("Character Type", "Character Type"::Standard);
            end;
        }
        field(14; Qualitative; Boolean)
        {
            Caption = 'Qualitative';

            trigger OnValidate();
            begin
                if Qualitative = true then
                    TESTFIELD("Character Type", "Character Type"::Standard);
            end;
        }
        field(15; "Character Type"; Option)
        {
            Caption = 'Character Type';
            OptionCaption = 'Standard,Heading,Begin,End';
            OptionMembers = Standard,Heading,"Begin","End";

            trigger OnValidate();
            begin
                if "Character Type" in ["Character Type"::"Begin", "Character Type"::"End"] then begin
                    "Normal Value (Num)" := 0;
                    "Min. Value (Num)" := 0;
                    "Max. Value (Num)" := 0;
                    "Normal Value (Char)" := '';
                    "Min. Value (Char)" := '';
                    "Max. Value (Char)" := '';
                    "Unit of Measure Code" := '';
                    Qualitative := false;
                end;
            end;
        }
        field(16; Indentation; Integer)
        {
            Caption = 'Indentation';
        }
        field(20; "Version Code"; Code[20])
        {
            Caption = 'Version Code';
        }
        field(17; "Sequence No"; Integer)
        {
            DataClassification = ToBeClassified;
            Caption = 'Sequence No';
        }
        field(18; "Test Method"; code[20])
        {
            DataClassification = ToBeClassified;
        }
    }

    keys
    {
        key(Key1; "Spec ID", "Version Code", "Line No.")
        {
        }
        // key(Key2; "Inspection Group Code")
        // {
        //     Clustered = true;
        // }
        key(Key3; "Spec ID", "Character Code", "Line No.")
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
        if "Character Type" = "Character Type"::Standard then
            TESTFIELD("Character Code");
        TestStatus;
    end;

    trigger OnModify();
    begin
        if "Character Type" = "Character Type"::Standard then
            TESTFIELD("Character Code");
        TestStatus;
    end;

    var
        Characterstic: Record Characteristic;
        SpecHeader: Record "Specification Header";
        InspectionGroupCode: Code[20];
        flag: Boolean;
        SamplingCode: Code[20];
        Text002: Label '%1 should not be less than %2.';
        Text003: Label '%1 should be within %2 and %3.';
        Text004: Label '%1 should not be greater than %2 specification line %3.';

    procedure TestStatus();
    var
        SpecVersion: Record "Specification Version";
    begin
        if "Version Code" = '' then begin
            SpecHeader.GET("Spec ID");
            if SpecHeader.Status = SpecVersion.Status::"Under Development" then
                SpecHeader.FIELDERROR(Status);
        end else begin
            SpecVersion.GET("Spec ID", "Version Code");
            if SpecVersion.Status = SpecVersion.Status::"Under Development" then
                SpecVersion.FIELDERROR(Status);
        end;
    end;
}

