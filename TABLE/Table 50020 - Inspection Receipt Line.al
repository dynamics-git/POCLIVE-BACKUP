table 50420 "Inspection Receipt Line"
{
    // version QC1.00

    //  Software Technologies
    // -----------------------------------------
    // Project : Quality Control Addon
    // QC1.00.00
    // No. Sign          Dev     Date            Description
    // --------------------------------------------------------------------------
    // 01  QC1.00.00     GB   07-20-09  New Table

    Caption = 'Inspection Receipt Line';
    DataClassification = CustomerContent;

    fields
    {
        field(1; "Document No."; Code[20])
        {
            Caption = 'Document No.';
            NotBlank = true;
            TableRelation = "Inspection Receipt Header";
        }
        field(2; "Line No."; Integer)
        {
            Caption = 'Line No.';
        }
        field(3; "Character Code"; Code[20])
        {
            Caption = 'Character Code';
            TableRelation = Characteristic.Code;
        }
        field(4; Description; Text[50])
        {
            Caption = 'Description';
        }
        field(5; "Sampling Plan Code"; Code[20])
        {
            Caption = 'Sampling Plan Code';
            TableRelation = "Sampling Plan Header".Code;
        }
        field(6; "Normal Value (Num)"; Decimal)
        {
            BlankZero = true;
            Caption = 'Normal Value (Num)';
            DecimalPlaces = 0 : 5;
        }
        field(7; "Min. Value (Num)"; Decimal)
        {
            BlankZero = true;
            Caption = 'Min. Value (Num)';
            DecimalPlaces = 0 : 5;
        }
        field(8; "Max. Value (Num)"; Decimal)
        {
            BlankZero = true;
            Caption = 'Max. Value (Num)';
            DecimalPlaces = 0 : 5;
        }
        field(10; "Normal Value (Text)"; Code[20])
        {
            Caption = 'Normal Value (Text)';
        }
        field(11; "Min. Value (Text)"; Code[20])
        {
            Caption = 'Min. Value (Text)';
        }
        field(12; "Max. Value (Text)"; Code[20])
        {
            Caption = 'Max. Value (Text)';
        }
        field(14; "Unit of Measure Code"; Code[20])
        {
            Caption = 'Unit of Measure Code';
            TableRelation = "Unit of Measure";
        }
        field(15; "Character Group No."; Integer)
        {
            Caption = 'Character Group No.';
        }
        field(17; "Lot Size - Min"; Decimal)
        {
            BlankZero = true;
            Caption = 'Lot Size - Min';
            DecimalPlaces = 0 : 0;
            MinValue = 0;
        }
        field(18; "Lot Size - Max"; Decimal)
        {
            BlankZero = true;
            Caption = 'Lot Size - Max';
            DecimalPlaces = 0 : 0;
            MinValue = 0;
        }
        field(19; "Sampling Size"; Decimal)
        {
            BlankZero = true;
            Caption = 'Sampling Size';
            DecimalPlaces = 0 : 0;
            MinValue = 0;
        }
        field(20; "Allowable Defects - Min"; Decimal)
        {
            BlankZero = true;
            Caption = 'Allowable Defects - Min';
            DecimalPlaces = 0 : 0;
            MinValue = 0;
        }
        field(21; "Allowable Defects - Max"; Decimal)
        {
            BlankZero = true;
            Caption = 'Allowable Defects - Max';
            DecimalPlaces = 0 : 0;
            MinValue = 0;
        }
        field(22; "Receipt No."; Code[20])
        {
            Caption = 'Receipt No.';
            TableRelation = "Purch. Rcpt. Header";
        }
        field(23; "Posting Date"; Date)
        {
            Caption = 'Posting Date';
        }
        field(24; "Item No."; Code[20])
        {
            Caption = 'Item No.';
        }
        field(25; "Accepted Qty"; Integer)
        {
            CalcFormula = Count("Posted Inspect Datasheet Line" WHERE("Document No." = FIELD("Posted Inspect Doc. No."),
                                                                       "Character Code" = FIELD("Character Code"),
                                                                       "Character Group No." = FIELD("Character Group No."),
                                                                       Accept = CONST(true)));
            Caption = 'Accepted Qty';
            FieldClass = FlowField;
        }
        field(26; "Rejected Qty"; Integer)
        {
            CalcFormula = Count("Posted Inspect Datasheet Line" WHERE("Document No." = FIELD("Posted Inspect Doc. No."),
                                                                       "Character Code" = FIELD("Character Code"),
                                                                       "Character Group No." = FIELD("Character Group No."),
                                                                       Accept = CONST(false)));
            Caption = 'Rejected Qty';
            FieldClass = FlowField;
        }
        field(27; "Total Qty"; Integer)
        {
            CalcFormula = Count("Posted Inspect Datasheet Line" WHERE("Document No." = FIELD("Posted Inspect Doc. No."),
                                                                       "Character Code" = FIELD("Character Code"),
                                                                       "Character Group No." = FIELD("Character Group No.")));
            Caption = 'Total Qty';
            FieldClass = FlowField;
        }
        field(28; "Purch Line No."; Integer)
        {
            Caption = 'Purch Line No.';
        }
        field(29; "Reason Code"; Code[20])
        {
            Caption = 'Reason Code';
            TableRelation = "Quality Reason Code";
        }
        field(30; Remarks; Text[50])
        {
            Caption = 'Remarks';
        }
        field(31; "Inspection Persons"; Text[100])
        {
            Caption = 'Inspection Persons';
        }
        field(32; Accept; Boolean)
        {
            Caption = 'Accept';
        }
        field(33; "Vendor No."; Code[20])
        {
            Caption = 'Vendor No.';
        }
        field(34; "Posted Inspect Doc. No."; Code[20])
        {
            Caption = 'Posted Inspection Doc. No.';
            TableRelation = "Posted Inspect DatasheetHeader";
        }
        field(35; "Character Type"; Option)
        {
            Caption = 'Character Type';
            OptionCaption = 'Standard,Heading,Begin,End';
            OptionMembers = Standard,Heading,"Begin","End";
        }
        field(36; Indentation; Integer)
        {
            Caption = 'Indentation';
        }
        field(37; Qualitative; Boolean)
        {
            Caption = 'Qualitative';
        }
    }

    keys
    {
        key(Key1; "Document No.", "Line No.")
        {
        }
        key(Key2; "Character Code", "Character Group No.")
        {
        }
        key(Key3; "Vendor No.", "Item No.", "Character Code")
        {
        }
        key(Key4; "Receipt No.", "Item No.")
        {
        }
    }

    fieldgroups
    {
    }

    trigger OnModify();
    begin
        InspectReceiptHeader.SETRANGE("No.", "Document No.");
        InspectReceiptHeader."Data Entered By" := USERID;
    end;

    var
        InspectReceiptHeader: Record "Inspection Receipt Header";
}

