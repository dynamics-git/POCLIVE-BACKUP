table 50007 "Cost Sheet Header"
{
    Caption = 'Cost Sheet Header';
    DataClassification = CustomerContent;
    LookupPageId = "Cost Sheet";
    DrillDownPageId = "Cost Sheet";

    fields
    {
        field(1; "No."; Code[20])
        {
            Caption = 'No.';
        }
        field(2; "From Date"; Date)
        {
            Caption = 'From Date';
        }
        field(3; "To Date"; Date)
        {
            Caption = 'To Date';
        }
        field(4; "Gross WA"; Decimal)
        {
            FieldClass = FlowField;
            CalcFormula = sum("Cost Sheet Line"."Weighted Average" where("Document No." = field("No.")));
        }
        field(5; "Raw Mat Price @ 1.0 mt"; Decimal)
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
        field(6; "Standard Cost"; Decimal)
        {
            Caption = 'Standard Cost';
            Editable = false;
        }
        field(7; "Item No."; Code[20])
        {
            Caption = 'Raw Mat No.';
            TableRelation = Item;
            trigger OnValidate()
            var
                Item: Record Item;
            begin
                if Item.Get("Item No.") then
                    Validate("Raw Mat Price @ 1.0 mt", Item."Standard Cost" * 1000)
                else
                    "Raw Mat Price @ 1.0 mt" := 0;
                ;
            end;
        }
        field(9; "Resedue No."; Code[20])
        {
            Caption = 'Resedue No.';
            TableRelation = Item;
            trigger OnValidate()
            var
                CostSheetLine: Record "Cost Sheet Line";
            begin
                CostSheetLine.Reset();
                CostSheetLine.SetRange("Document No.", "No.");
                CostSheetLine.SetRange("Item No.", "Resedue No.");
                If CostSheetLine.FindFirst() then
                    Validate("Resedue Price", Round((CostSheetLine."Yield %" * CostSheetLine."Sales Price" * 0.01), 1, '='))
                else
                    "Resedue Price" := 0;
                ;
            end;
        }
        field(10; "Resedue Price"; Decimal)
        {
            Caption = 'Resedue Price';
            Editable = false;
            trigger OnValidate()
            begin
                Validate("Raw Mat Price @ 1.0 mt");
            end;
        }
        field(8; "Net WA"; Decimal)
        {
            Caption = 'Net WA';
            Editable = false;
        }
    }
    keys
    {
        key(PK; "No.")
        {
            Clustered = true;
        }
    }
    procedure CalcStandardPrice()
    var
        CostLine: Record "Cost Sheet Line";
    begin
        CostLine.Reset();
        CostLine.SetRange("Document No.", "No.");
        CostLine.SetRange("Output Type", 'FINISHED');
        If CostLine.FindSet() then
            repeat
                CostLine."Calculated Cost" := Round(("Net WA" * CostLine."Costing %" * 0.01), 1, '=');
                CostLine.Validate("Cost per MT", Round(((CostLine."Calculated Cost" / CostLine."Yield %") * 100), 1, '='));
                if CostLine.Modify() then
                    InsertStdCost(CostLine);
            until CostLine.Next() = 0;
    end;

    procedure CalcStandardPriceLine()
    var
        CostLine: Record "Cost Sheet Line";
    begin
        CostLine.Reset();
        CostLine.SetRange("Document No.", "No.");
        CostLine.SetRange("Output Type", 'RESIDUE');
        If CostLine.FindSet() then
            repeat
                Validate("Resedue Price", Round((CostLine."Yield %" * CostLine."Sales Price" * 0.01), 1, '='));
            until CostLine.Next() = 0;
        CostLine.Reset();
        CostLine.SetRange("Document No.", "No.");
        CostLine.SetRange("Output Type", 'FINISHED');
        If CostLine.FindSet() then
            repeat
                CostLine."Calculated Cost" := Round(("Net WA" * CostLine."Costing %" * 0.01), 1, '=');
                CostLine.Validate("Cost per MT", Round(((CostLine."Calculated Cost" / CostLine."Yield %") * 100), 1, '='));
                CostLine."Standard Cost" := CostLine."Cost per MT" / 1000;
                CostLine.Modify();
            until CostLine.Next() = 0;
    end;

    procedure InsertStdCost(CostLine2: Record "Cost Sheet Line")
    var
        FGStdCost: Record "FG Standard Cost";
    begin
        FGStdCost.Init();
        FGStdCost."Document No." := CostLine2."Document No.";
        FGStdCost."Item No." := CostLine2."Item No.";
        FGStdCost."Item Name" := CostLine2."Item Name";
        FGStdCost."Standard Cost" := CostLine2."Cost per MT" / 1000;
        if not FGStdCost.Insert() then
            FGStdCost.Modify();

    end;

    procedure CopyStructure(CostSheetHdr: Record "Cost Sheet Header"; StrCode: Code[20])
    var
        CostSheetLine: Record "Cost Sheet Line";
        CostSheetStr: Record "Cost Sheet Structure";
    begin
        CostSheetStr.Reset();
        CostSheetStr.SetRange("Structure Code", StrCode);
        if CostSheetStr.FindSet() then
            repeat
                CostSheetLine.Init();
                CostSheetLine."Document No." := CostSheetHdr."No.";
                CostSheetLine.Validate("Item No.", CostSheetStr."Item No.");
                CostSheetLine."Structure Code" := StrCode;
                CostSheetLine."Mfg UOM" := CostSheetStr."Mfg UOM";
                CostSheetLine."Output Type" := CostSheetStr."Output Type";
                CostSheetLine.Insert();
            until CostSheetStr.Next() = 0;
    end;
}
