table 50012 "Cost Sheet Structure"
{
    Caption = 'Cost Sheet Line';
    DataClassification = CustomerContent;

    fields
    {
        field(1; "Structure Code"; Code[20])
        {
            Caption = 'Structure Code';
            TableRelation = "BOM Structure";
        }
        field(3; "Item No."; Code[20])
        {
            Caption = 'Item No.';
            TableRelation = Item;
            trigger OnValidate()
            var
                Item: Record Item;
            begin
                if Item.Get("Item No.") then begin
                    "Item Name" := Item.Description;
                    Item.Testfield("Base Unit of Measure");
                    "Mfg UOM" := Item."Base Unit of Measure";
                end else
                    "Item Name" := '';
                if "Output Type" = 'RAW MAT' then begin
                    if Item.Get("Item No.") then begin
                        Item.TestField("Unit Cost");
                        Validate("Raw Mat Price @ 1.0 mt", Item."Unit Cost" * 1000);
                    end;
                end
            end;
        }
        field(4; "Item Name"; Text[100])
        {
            Caption = 'Item Name';

        }
        field(5; "Output Type"; Code[20])
        {
            Caption = 'Output Type';
            TableRelation = "Output Type";
        }
        field(14; "Mfg UOM"; Code[20])
        {
            Caption = 'Mfg UOM';
            DataClassification = ToBeClassified;
            TableRelation = "Unit of Measure";
            Editable = false;

        }
        field(8; "Yield %"; Decimal)
        {
            Caption = 'Yield %';
            DecimalPlaces = 2 : 5;
        }
        field(9; "Costing %"; Decimal)
        {
            Caption = 'Costing %';
            DecimalPlaces = 2 : 5;
        }
        field(10; "Sales Price"; Decimal)
        {
            Caption = 'Sales Price';
            DecimalPlaces = 2 : 5;
            trigger OnValidate()
            begin
                TestField("Output Type");
                TestField("Sales Price");
                if "Sales Price" <> 0 then
                    "Weighted Average" := Round("Yield %" * "Sales Price")
                else
                    "Weighted Average" := 0;
            end;
        }
        field(11; "Weighted Average"; Decimal)
        {
            Caption = 'Weighted Average';
            Editable = false;
            DecimalPlaces = 2 : 5;
        }

        field(21; "Raw Mat Price @ 1.0 mt"; Decimal)
        {
            Caption = 'Raw Mat Price @ 1 Mt';
        }
        field(23; Certified; Boolean)
        {
            DataClassification = ToBeClassified;
            Caption = 'Certified';
            Editable = false;
        }
        field(24; "Plant No."; Code[20])
        {
            DataClassification = ToBeClassified;
            Caption = 'Plant No.';
        }
    }
    keys
    {
        key(PK; "Structure Code", "Item No.")
        {
            Clustered = true;
        }
    }
    trigger OnDelete()
    begin
        if Rec.Certified then
            Error('Certified Cost Sheet not allowed');
    end;


    procedure CopyStructureLine(CostSheetLine2: Record "Cost Sheet Structure"; ToMonth: enum month; vDate: Date;
                                                                                            StrCode: code[20])
    var
        CostSheetLine: Record "Monthly Cost Sheet Line";
        CostSheetLineloc: Record "Monthly Cost Sheet Line";
        CSS: Record "Cost Sheet Structure";
        LineNo: Integer;
        TotalWA: Decimal;
        Item: Record Item;
        CostSheetLine3: Record "Monthly Cost Sheet Line";
    begin
        // CSS.Reset();
        // CSS.SetRange("Structure Code", StrCode);
        // CSS.SetRange(Certified, true);
        // if CSS.FindSet() then
        //     repeat
        //         TotalWA += CSS."Weighted Average";
        //     until CSS.Next() = 0;
        LineNo := 1000;
        CostSheetLine2.Reset();
        if StrCode <> '' then
            CostSheetLine2.SetRange("Structure Code", StrCode);
        CostSheetLine2.SetRange(Certified, true);
        if CostSheetLine2.FindSet() then
            repeat
                CostSheetLine.Init();
                // CostSheetLine."Document No." := StrCode;
                CostSheetLine."Document No." := CostSheetLine2."Structure Code";
                CostSheetLine.Month := Date2DMY(vDate, 2);
                CostSheetLine.Year := Date2DMY(vDate, 3);
                CostSheetLine."Line No." := LineNo + 1000;
                CostSheetLine."Start Date" := CalcDate('<-CM>', vDate);
                CostSheetLine."End Date" := CalcDate('<CM>', vDate); //LastDayofMonth
                CostSheetLine."Output Type" := CostSheetLine2."Output Type";
                // CostSheetLine."Costing %" := CostSheetLine2."Costing %";
                // if CostSheetLine2."Weighted Average" <> 0 then
                //     CostSheetLine."Costing %" := TotalWA / CostSheetLine2."Weighted Average";
                CostSheetLine."Yield %" := CostSheetLine2."Yield %";
                CostSheetLine.Validate("Item No.", CostSheetLine2."Item No.");
                CostSheetLine."Raw Mat Price @ 1.0 mt" := CostSheetLine2."Raw Mat Price @ 1.0 mt";
                // CostSheetLine."Sales Price" := CostSheetLine2."Sales Price";
                // CostSheetLine."Weighted Average" := CostSheetLine2."Weighted Average";
                //CostSheetLine."Structure Code" := StrCode;
                if Item.Get(CostSheetLine2."Item No.") then
                    CostSheetLine."Standard Cost" := Item."Unit Cost";

                //TMY/Samia//110324
                CostSheetLineloc.Reset();
                CostSheetLineloc.SetRange("Document No.", CostSheetLine."Document No.");
                CostSheetLineloc.SetRange(Month, CostSheetLine.Month);
                CostSheetLineloc.SetRange(Year, CostSheetLine.Year);
                CostSheetLineloc.SetRange("Item No.", CostSheetLine."Item No.");
                // CostSheetLineloc.SetRange("Line No.", CostSheetLine."Line No.");
                if not CostSheetLineloc.FindFirst() then begin
                    CostSheetLine.Insert();
                    LineNo := CostSheetLine."Line No." + 1000;
                end;
            // else
            //     exit;
            until CostSheetLine2.Next() = 0;
        Clear(TotalWA);


    end;

}
