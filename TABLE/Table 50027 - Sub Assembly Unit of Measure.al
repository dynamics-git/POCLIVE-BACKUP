table 50427 "Sub Assembly Unit of Measure"
{
    // version QC1.00

    //  Software Technologies
    // -----------------------------------------
    // Project : Quality Control Addon
    // QC1.00.00
    // No. Sign          Dev     Date            Description
    // --------------------------------------------------------------------------
    // 01  QC1.00.00     GB   07-20-09  New Table

    Caption = 'Sub Assembly Unit of Measure';
    LookupPageID = "Sub Assembly Unit of Measure";
    DataClassification = CustomerContent;

    fields
    {
        field(1; "Sub Assembly No."; Code[20])
        {
            Caption = 'Sub Assembly No.';
            NotBlank = true;
            TableRelation = "Sub Assembly";
        }
        field(2; "Code"; Code[10])
        {
            Caption = 'Code';
            NotBlank = true;
            TableRelation = "Unit of Measure";
        }
        field(3; "Qty. per Unit of Measure"; Decimal)
        {
            Caption = 'Qty. per Unit of Measure';
            DecimalPlaces = 0 : 5;
            InitValue = 1;
        }
        field(7300; Length; Decimal)
        {
            Caption = 'Length';
            DecimalPlaces = 0 : 5;
            MinValue = 0;
        }
        field(7301; Width; Decimal)
        {
            Caption = 'Width';
            DecimalPlaces = 0 : 5;
            MinValue = 0;
        }
        field(7302; Height; Decimal)
        {
            Caption = 'Height';
            DecimalPlaces = 0 : 5;
            MinValue = 0;
        }
        field(7303; Cubage; Decimal)
        {
            Caption = 'Cubage';
            DecimalPlaces = 0 : 5;
            MinValue = 0;
        }
        field(7304; Weight; Decimal)
        {
            Caption = 'Weight';
            DecimalPlaces = 0 : 5;
            MinValue = 0;
        }
    }

    keys
    {
        key(Key1; "Sub Assembly No.", "Code")
        {
        }
        key(Key2; "Sub Assembly No.", "Qty. per Unit of Measure")
        {
        }
    }

    fieldgroups
    {
        fieldgroup(DropDown; "Code")
        {
        }
    }

    var
        Item: Record Item;

    procedure CalcCubage();
    begin
    end;

    procedure CalcWeight();
    begin
    end;
}

