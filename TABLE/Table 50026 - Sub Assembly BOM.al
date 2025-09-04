table 50426 "Sub Assembly BOM"
{
    // version QC1.00

    //  Software Technologies
    // -----------------------------------------
    // Project : Quality Control Addon
    // QC1.00.00
    // No. Sign          Dev     Date            Description
    // --------------------------------------------------------------------------
    // 01  QC1.00.00     GB   07-20-09  New Table

    Caption = 'Sub Assembly BOM';
    DataClassification = CustomerContent;

    fields
    {
        field(1; "Parent Item No."; Code[20])
        {
            Caption = 'Parent Item No.';
            TableRelation = "Sub Assembly";
        }
        field(2; "Line No."; Integer)
        {
            Caption = 'Line No.';
        }
        field(3; "Sub Assembly No."; Code[20])
        {
            Caption = 'Sub Assembly No.';
            TableRelation = "Sub Assembly";
        }
        field(4; "Bill of Material"; Boolean)
        {
            Caption = 'Bill of Material';
        }
        field(5; Description; Text[30])
        {
            Caption = 'Description';
        }
        field(6; "Unit of Measure Code"; Code[10])
        {
            Caption = 'Unit of Measure Code';
            TableRelation = "Unit of Measure";
        }
        field(7; "Quantity per"; Decimal)
        {
            Caption = 'Quantity per';
        }
        field(8; Position; Code[10])
        {
            Caption = 'Position';
        }
        field(9; "Position 2"; Code[10])
        {
            Caption = 'Position 2';
        }
        field(10; "Position 3"; Code[10])
        {
            Caption = 'Position 3';
        }
        field(11; "Machine No."; Code[10])
        {
            Caption = 'Machine No.';
        }
        field(12; "Production Lead Time"; Integer)
        {
            Caption = 'Production Lead Time';
        }
        field(13; "BOM Description"; Text[30])
        {
            Caption = 'BOM Description';
        }
        field(14; "Installed in Line No."; Integer)
        {
            Caption = 'Installed in Line No.';
        }
        field(15; "Installed in SA No."; Code[10])
        {
            Caption = 'Installed in SA No.';
        }
    }

    keys
    {
        key(Key1; "Parent Item No.")
        {
        }
    }

    fieldgroups
    {
    }
}

