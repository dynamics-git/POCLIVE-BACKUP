table 50008 "Cost Sheet Line"
{
    Caption = 'Cost Sheet Line';
    DataClassification = CustomerContent;

    fields
    {
        field(1; "Document No."; Code[20])
        {
            Caption = 'Document No.';
        }
        field(17; "Structure Code"; code[20])
        {
            Caption = 'Structure Code';
            TableRelation = "BOM Structure";
        }
        field(2; "Line."; Integer)
        {
            Caption = 'Line.';
        }
        field(3; "Item No."; Code[20])
        {
            Caption = 'Item No.';
            TableRelation = Item;
            trigger OnValidate()
            var
                Item: Record Item;
            begin
                if Item.Get("Item No.") then
                    "Item Name" := Item.Description
                else
                    "Item Name" := '';
            end;
        }
        field(4; "Item Name"; Text[50])
        {
            Caption = 'Item Name';
            Editable = false;
        }
        field(5; "Output Type"; Code[20])
        {
            Caption = 'Output Type';
            TableRelation = "Inventory Posting Group";
        }
        field(6; "Yield %"; Decimal)
        {
            Caption = 'Yield %';
            trigger OnValidate()
            begin
                "MT Value" := "Yield %" * 0.01;
            end;
        }
        field(7; "Costing %"; Decimal)
        {
            Caption = 'Costing %';
        }
        field(8; "Sales Price"; Decimal)
        {
            Caption = 'Sales Price';
            trigger OnValidate()
            begin
                TestField("Output Type");
                if "Sales Price" <> 0 then
                    "Weighted Average" := Round(("Yield %" * "Sales Price" * 0.01), 1, '=')
                else
                    "Weighted Average" := 0;
            end;
        }
        field(9; "Weighted Average"; Decimal)
        {
            Caption = 'Weighted Average';
            Editable = false;
        }
        field(10; "Start Date"; Date)
        {
            Caption = 'Start Date';
            Editable = false;
        }
        field(11; "End Date"; Date)
        {
            Caption = 'End Date';
            Editable = false;
        }
        field(12; "Calculated Cost"; Decimal)
        {
            Caption = 'Calculated Cost';
            DataClassification = ToBeClassified;
        }
        field(13; "Cost per MT"; Decimal)
        {
            Caption = 'Cost @ 1 MT';
            DataClassification = ToBeClassified;
            trigger OnValidate()
            var
                Item: Record Item;
                ItemCostMgt: Codeunit ItemCostManagement;
            begin
                if Item.Get("Item No.") then begin
                    //  Item."Costing Method" := "Costing Method"::Standard;
                    //   Item.Validate("Standard Cost", "Cost per MT" / 1000);
                    // Item.Modify();
                end
            end;
        }
        field(14; "Mfg UOM"; Code[20])
        {
            Caption = 'Mfg UOM';
            DataClassification = ToBeClassified;
            TableRelation = "Unit of Measure";
        }
        field(15; "MT Value"; Decimal)
        {
            Caption = 'MT Value';
            DataClassification = ToBeClassified;
            Editable = false;
        }
        field(16; "Total WA"; Decimal)
        {
            Caption = 'Gross WA';
            DataClassification = ToBeClassified;
            Editable = false;
        }
        field(19; "Resedue Price"; Decimal)
        {
            Caption = 'Resedue Price';
            Editable = false;
            trigger OnValidate()
            begin
                Validate("Raw Mat Price @ 1.0 mt");
            end;
        }
        field(18; "Net WA"; Decimal)
        {
            Caption = 'Net WA';
            Editable = false;
        }
        field(20; "Raw Mat Price @ 1.0 mt"; Decimal)
        {
            Caption = 'Raw Mat Price @ 1 Mt';
            Editable = false;
            trigger OnValidate()
            begin

                if "Raw Mat Price @ 1.0 mt" <> 0 then
                    "Net WA" := "Raw Mat Price @ 1.0 mt" - "Resedue Price"
                else
                    "Net WA" := 0;
            end;
        }
        field(21; "Standard Cost"; Decimal)
        {
            Caption = 'Standard Cost';
            Editable = false;
        }
    }
    keys
    {
        key(PK; "Document No.", "Item No.", "Structure Code")
        {
            Clustered = true;
        }
    }

}
