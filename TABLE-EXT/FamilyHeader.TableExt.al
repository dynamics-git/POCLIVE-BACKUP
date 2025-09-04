tableextension 50009 "Family Ext" extends Family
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
                FamilyLine: Record "Family Line";
                FamilyLine2: Record "Family Line";
                CostSheetStr: Record "Cost Sheet Structure";
                Fam: Record Family;
            begin
                if (Rec."Structure Code" = '') or (xRec."Structure Code" = '') then begin
                    FamilyLine.Reset();
                    FamilyLine.SetRange("Family No.", Rec."No.");
                    if FamilyLine.FindSet() then
                        FamilyLine.DeleteAll();
                end;
                Fam.Reset();
                Fam.SetRange(Fam."Structure Code", "Structure Code");
                if not Fam.IsEmpty then
                    Error('Duplicate Structure');
                TestField("Structure Code");
                FamilyLine.Reset();
                FamilyLine.SetRange("Family No.", Rec."No.");
                if FamilyLine.FindSet() then
                    FamilyLine.DeleteAll();
                CostSheetStr.Reset();
                CostSheetStr.SetRange("Structure Code", "Structure Code");
                CostSheetStr.SetFilter("Output Type", '<>%1', 'Raw Mat'); //TMY/Samia//180124
                if CostSheetStr.FindSet() then
                    repeat
                        FamilyLine2.Init();
                        FamilyLine2."Family No." := Rec."No.";
                        FamilyLine2."Line No." := GetLineNo;
                        FamilyLine2.Validate("Item No.", CostSheetStr."Item No.");
                        FamilyLine2."Yield %" := CostSheetStr."Yield %";
                        FamilyLine2.Insert();
                    until CostSheetStr.Next() = 0;
            end;
        }
        field(50001; "Coll-Off Number"; Code[20])
        {
            DataClassification = ToBeClassified;
            Caption = 'Coll-Off Number';
            Editable = false;
        }
        field(50005; "Residue Factor"; Boolean)
        {
            DataClassification = ToBeClassified;
            Caption = 'Residue Factor';
        }
        // Add changes to table fields here

        field(50006; "POC Prod. Journal"; Boolean)
        {
            DataClassification = ToBeClassified;
            Caption = 'Normal Prod. Journal';
        }

        field(50007; "POC Reporting UOM"; Code[20])
        {
            DataClassification = ToBeClassified;
            Caption = 'POC Reporting UOM';
            TableRelation = "Unit of Measure";

        }


    }
    procedure GetLineNo(): Integer
    var
        FamilyLine3: Record "Family Line";
    begin
        FamilyLine3.Reset();
        FamilyLine3.SetRange("Family No.", Rec."No.");
        IF FamilyLine3.FindLast() then
            exit(FamilyLine3."Line No." + 1000)
        else
            exit(1000);
    end;

    var
        myInt: Integer;
}