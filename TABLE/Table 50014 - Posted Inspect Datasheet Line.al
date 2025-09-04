table 50414 "Posted Inspect Datasheet Line"
{
    // version QC1.00

    //  Software Technologies
    // -----------------------------------------
    // Project : Quality Control Addon
    // QC1.00.00
    // No. Sign          Dev     Date            Description
    // --------------------------------------------------------------------------
    // 01  QC1.00.00     GB   07-20-09  New Table

    Caption = 'Posted Inspect Datasheet Line';
    DataClassification = CustomerContent;

    fields
    {
        field(1; "Document No."; Code[20])
        {
            Caption = 'Document No.';
            NotBlank = true;
            TableRelation = "Posted Inspect DatasheetHeader";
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
        field(9; "Actual Value (Num)"; Decimal)
        {
            BlankZero = false;
            Caption = 'Actual Value (Num)';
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
        field(13; "Actual  Value (Text)"; Code[20])
        {
            Caption = 'Actual  Value (Text)';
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
        field(16; Accept; Boolean)
        {
            Caption = 'Accept';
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
        field(46; "Test Method"; code[20])
        {
            DataClassification = ToBeClassified;
        }
        field(112; "Inspection Doc no."; Code[20])
        {
            DataClassification = ToBeClassified;
        }
        field(47; "Batch No."; Text[50])
        {
            DataClassification = ToBeClassified;
        }
        field(48; "Quantity"; Decimal)
        {
            DataClassification = ToBeClassified;
        }
        field(50073; "Batch UOM"; code[10])
        {
            DataClassification = ToBeClassified;
        }

        //TMY / AYAN / 201224 / adding new fields for hours - By Vijay TTD
        field(50074; "1"; Text[50])
        {
            DataClassification = ToBeClassified;
        }
        field(50075; "2"; Text[50])
        {
            DataClassification = ToBeClassified;
        }
        field(50076; "3"; Text[50])
        {
            DataClassification = ToBeClassified;
        }
        field(50077; "4"; Text[50])
        {
            DataClassification = ToBeClassified;
        }
        field(50078; "5"; Text[50])
        {
            DataClassification = ToBeClassified;
        }
        field(50079; "6"; Text[50])
        {
            DataClassification = ToBeClassified;
        }
        field(50080; "7"; Text[50])
        {
            DataClassification = ToBeClassified;
        }
        field(50081; "8"; Text[50])
        {
            DataClassification = ToBeClassified;
        }
        field(50082; "9"; Text[50])
        {
            DataClassification = ToBeClassified;
        }
        field(50083; "10"; Text[50])
        {
            DataClassification = ToBeClassified;
        }
        field(50084; "11"; Text[50])
        {
            DataClassification = ToBeClassified;
        }
        field(50085; "12"; Text[50])
        {
            DataClassification = ToBeClassified;
        }
        field(50086; "13"; Text[50])
        {
            DataClassification = ToBeClassified;
        }
        field(50087; "14"; Text[50])
        {
            DataClassification = ToBeClassified;
        }
        field(50088; "15"; Text[50])
        {
            DataClassification = ToBeClassified;
        }
        field(50089; "16"; Text[50])
        {
            DataClassification = ToBeClassified;
        }
        field(50090; "17"; Text[50])
        {
            DataClassification = ToBeClassified;
        }
        field(50091; "18"; Text[50])
        {
            DataClassification = ToBeClassified;
        }
        field(50092; "19"; Text[50])
        {
            DataClassification = ToBeClassified;
        }
        field(50093; "20"; Text[50])
        {
            DataClassification = ToBeClassified;
        }
        field(50094; "21"; Text[50])
        {
            DataClassification = ToBeClassified;
        }
        field(50095; "22"; Text[50])
        {
            DataClassification = ToBeClassified;
        }
        field(50096; "23"; Text[50])
        {
            DataClassification = ToBeClassified;
        }
        field(50097; "24"; Text[50])
        {
            DataClassification = ToBeClassified;
        }
        field(50098; "Sort Order"; Integer)
        {
            Caption = 'Sort Order';
            DataClassification = ToBeClassified;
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
        key(Key3; "Document No.", "Character Code", "Character Group No.", Accept)
        {
            SumIndexFields = "Min. Value (Num)";
        }
    }

    fieldgroups
    {
    }
}

