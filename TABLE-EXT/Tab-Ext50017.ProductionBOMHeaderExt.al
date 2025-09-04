tableextension 50017 "Production BOM Header Ext" extends "Production BOM Header"
{
    fields
    {
        field(50000; "Structure Code"; Code[20])
        {
            DataClassification = ToBeClassified;
            Caption = 'Structure Code';
            TableRelation = "BOM Structure";
            trigger OnValidate()
            var
                ProdBomLine: Record "Production BOM Line";
                ProdBomLine2: Record "Production BOM Line";
                CostSheetStr: Record "Cost Sheet Structure";
                ProdBomHeader: Record "Production BOM Header";
            begin
                if (Rec."Structure Code" = '') or (xRec."Structure Code" = '') then begin
                    ProdBomLine.Reset();
                    ProdBomLine.SetRange("Production BOM No.", Rec."No.");
                    if ProdBomLine.FindSet() then
                        ProdBomLine.DeleteAll();
                end;
                ProdBomHeader.Reset();
                ProdBomHeader.SetRange(ProdBomHeader."Structure Code", "Structure Code");
                if not ProdBomHeader.IsEmpty then
                    Error('Duplicate Structure');
                TestField("Structure Code");
                ProdBomLine.Reset();
                ProdBomLine.SetRange("No.", Rec."No.");
                if ProdBomLine.FindSet() then
                    ProdBomLine.DeleteAll();
                CostSheetStr.Reset();
                CostSheetStr.SetRange("Structure Code", "Structure Code");
                CostSheetStr.SetFilter("Output Type", '%1', 'Raw Mat'); //TMY/Samia//180124
                if CostSheetStr.FindSet() then
                    repeat
                        ProdBomLine2.Init();
                        ProdBomLine2."Production BOM No." := Rec."No.";
                        ProdBomLine2."Line No." := GetLineNo;
                        ProdBomLine2.Validate("No.", CostSheetStr."Item No.");
                        // ProdBomLine2."Yield %" := CostSheetStr."Yield %";
                        ProdBomLine2.Insert();
                    until CostSheetStr.Next() = 0;
            end;
        }
    }

    procedure GetLineNo(): Integer
    var
        ProdBomLine3: Record "Production BOM Line";
    begin
        ProdBomLine3.Reset();
        ProdBomLine3.SetRange("No.", Rec."No.");
        IF ProdBomLine3.FindLast() then
            exit(ProdBomLine3."Line No." + 10000)
        else
            exit(10000);
    end;

}
