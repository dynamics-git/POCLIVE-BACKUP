table 50425 "Sub Assembly Entry"
{
    // version QC1.00

    //  Software Technologies
    // -----------------------------------------
    // Project : Quality Control Addon
    // QC1.00.00
    // No. Sign          Dev     Date            Description
    // --------------------------------------------------------------------------
    // 01  QC1.00.00     GB   07-20-09  New Table

    Caption = 'Sub Assembly Entry';
    DataClassification = CustomerContent;

    fields
    {
        field(1; "Entry No."; Integer)
        {
            Caption = 'Entry No.';
        }
        field(2; "Sub Assembly"; Code[20])
        {
            Caption = 'Sub Assembly';
        }
        field(3; "Posting Date"; Date)
        {
            Caption = 'Posting Date';
        }
        field(4; "Document No."; Code[20])
        {
            Caption = 'Document No.';
        }
        field(5; "Location Code"; Code[20])
        {
            Caption = 'Location Code';
        }
        field(6; Quantity; Decimal)
        {
            Caption = 'Quantity';
        }
        field(7; "Remaining Quantity"; Decimal)
        {
            Caption = 'Remaining Quantity';
        }
        field(8; "Invoiced Quantity"; Decimal)
        {
            Caption = 'Invoiced Quantity';
        }
        field(9; "Prod. Order No."; Code[20])
        {
            Caption = 'Prod. Order No.';
        }
        field(10; "Prod. Order Line No."; Integer)
        {
            Caption = 'Prod. Order Line No.';
        }
        field(11; "Unit of Measure Code"; Code[20])
        {
            Caption = 'Unit of Measure Code';
        }
        field(12; "Item No."; Code[20])
        {
            Caption = 'Item No.';
        }
        field(13; "Variant Code"; Code[20])
        {
            Caption = 'Variant Code';
        }
        field(14; "Entry Type"; Option)
        {
            Caption = 'Entry Type';
            OptionCaption = '" ,Consumption,Output,Transfer"';
            OptionMembers = " ",Consumption,Output,Transfer;
        }
    }

    keys
    {
        key(Key1; "Entry No.")
        {
        }
    }

    fieldgroups
    {
    }
}

