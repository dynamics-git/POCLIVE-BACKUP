table 50010 "Monthly Cost Sheet Line"
{
    Caption = 'Monthly Cost Sheet';
    DataClassification = CustomerContent;

    fields
    {
        field(1; "Document No."; Code[20])
        {
            Caption = 'Document No.';
            Editable = false;
            TableRelation = "BOM Structure";
        }
        field(2; "Start Date"; Date)
        {
            Caption = 'Start Date';
        }
        field(3; "End Date"; Date)
        {
            Caption = 'End Date';
        }
        field(4; "Line No."; Integer)
        {
            Caption = 'Line No.';
        }
        field(5; "Item No."; Code[20])
        {
            Caption = 'Item No.';
            TableRelation = Item;
            trigger OnValidate()
            Var
                ItemSalesPrice: Record "Item Sales Price";
            begin
                Rec.TestField("Output Type");
                if Item.Get("Item No.") then begin
                    Item.TestField("Base Unit of Measure");
                    "Item Name" := Item.Description;
                    "Mfg UOM" := Item."Base Unit of Measure";
                    if ItemSalesPrice.get("Item No.") then
                        Validate("Sales Price", ItemSalesPrice."Sales Price");
                end
                else begin
                    "Item Name" := '';
                    "Mfg UOM" := '';
                end;
                if "Output Type" = 'RAW MAT' then begin
                    if Item.Get("Item No.") then begin
                        // Item.TestField("Unit Cost"); // no need to check unit = 0 cost for Output Type ='RAW MAT' // TMY / ADARSH / 24-1-25 
                        Validate("Raw Mat Price @ 1.0 mt", Item."Unit Cost" * 1000);
                    end;
                end;

            end;
        }
        field(6; "Item Name"; Text[100])
        {
            Caption = 'Item Name';
            Editable = false;
        }
        field(7; "Output Type"; Code[20])
        {
            Caption = 'Output Type';
            TableRelation = "Output Type";
            Editable = false;
        }
        field(8; "Yield %"; Decimal)
        {
            Caption = 'Yield %';
            DecimalPlaces = 2 : 5;
            trigger OnValidate()
            begin
                TestField("Yield %");
                "MT Value" := "Yield %" * 0.01;
                if Rec."Yield %" <> xRec."Yield %" then
                    Validate("Sales Price");
            end;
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
                // TestField("Sales Price");
                if "Sales Price" <> 0 then
                    // "Weighted Average" := Round(("Yield %" * "Sales Price" * 0.01), 1, '=')
                    "Weighted Average" := ("Yield %" * "Sales Price")
                else
                    "Weighted Average" := 0;
                if "Output Type" = 'RESIDUE' then
                    "Standard Cost" := "Sales Price";
            end;
        }
        field(11; "Weighted Average"; Decimal)
        {
            Caption = 'Weighted Average';
            Editable = false;
            DecimalPlaces = 2 : 5;
        }

        field(12; "Calculated Cost"; Decimal)
        {
            Caption = 'Calculated Cost %';
            DataClassification = ToBeClassified;
            Editable = false;
            DecimalPlaces = 2 : 5;
        }
        field(13; "Cost per MT"; Decimal)
        {
            Caption = 'Cost @ 1 MT';
            DataClassification = ToBeClassified;
            trigger OnValidate()
            var
                Item: Record Item;
            begin
                /*  if Item.Get("Item No.") then begin
                    //  Item.TestField("Costing Method", "Costing Method"::Standard);
                    Item.Validate("Standard Cost", "Cost per MT" / 1000);
                    Item.Modify();
                end */
            end;
        }
        field(14; "Mfg UOM"; Code[20])
        {
            Caption = 'Mfg UOM';
            DataClassification = ToBeClassified;
            TableRelation = "Unit of Measure";
            Editable = false;
        }
        field(15; "MT Value"; Decimal)
        {
            Caption = 'MT Value';
            DataClassification = ToBeClassified;
            Editable = false;
        }
        field(16; "Total WA"; Decimal)
        {
            Caption = 'Total WA';
            DataClassification = ToBeClassified;
            Editable = false;
            DecimalPlaces = 2 : 5;
        }
        field(17; "Standard Cost"; Decimal)
        {
            Caption = 'Standard Cost/Sales Price';
            DataClassification = ToBeClassified;
            DecimalPlaces = 2 : 5;
        }
        field(18; Month; Enum Month)
        {
            DataClassification = ToBeClassified;
            Caption = 'Month';

            trigger OnValidate()
            begin
                Rec.TestField("Output Type");
            end;

        }
        field(19; "Resedue Price"; Decimal)
        {
            Caption = 'Resedue Price';
            DataClassification = ToBeClassified;
            Editable = false;
        }
        field(20; "Net WA"; Decimal)
        {
            Caption = 'Net WA';
            DataClassification = ToBeClassified;
            Editable = false;
            DecimalPlaces = 2 : 5;
        }
        field(21; "Raw Mat Price @ 1.0 mt"; Decimal)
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
        field(22; Year; Integer)
        {
            DataClassification = ToBeClassified;
            Caption = 'Year';
            Editable = false;
        }
        field(23; Certified; Boolean)
        {
            DataClassification = ToBeClassified;
            Caption = 'Certified';
            Editable = false;
        }
    }
    keys
    {
        key(PK; "Document No.", Month, Year, "Line No.")
        {
            Clustered = true;
        }
    }
    procedure CopyStructure(CostSheetLine: Record "Monthly Cost Sheet Line"; StrCode: Code[20])
    var
        CostSheetStr: Record "Cost Sheet Structure";
    begin
        CostSheetStr.Reset();
        CostSheetStr.SetRange("Structure Code", StrCode);
        if CostSheetStr.FindSet() then
            repeat
                CostSheetLine.Init();
                CostSheetLine."Document No." := StrCode;
                CostSheetLine.Month := Date2DMY(WorkDate(), 2);
                CostSheetLine.Validate("Item No.", CostSheetStr."Item No.");
                //CostSheetLine."Structure Code" := StrCode;
                CostSheetLine."Mfg UOM" := CostSheetStr."Mfg UOM";
                CostSheetLine.validate("Output Type", CostSheetStr."Output Type");
                CostSheetLine."Start Date" := DMY2Date(01, Date2DMY(WorkDate(), 2), Date2DMY(WorkDate(), 3));
                CostSheetLine.Insert();
            until CostSheetStr.Next() = 0;
    end;
    //Update Line 
    procedure UpdateLines(CostSheetLine2: Record "Monthly Cost Sheet Line")
    var
        CostSheetStr: Record "Cost Sheet Structure";
        CostSheetLine: Record "Monthly Cost Sheet Line";
        DocNo: Code[20];
        Mth: Integer;
    begin
        DocNo := CostSheetLine2."Document No.";
        Mth := CostSheetLine2.Month.AsInteger();
        CostSheetStr.Reset();
        CostSheetStr.SetRange("Structure Code", DocNo);
        if CostSheetStr.FindSet() then
            repeat
                // CostSheetLine.Init();
                // CostSheetLine."Document No." := DocNo;
                // CostSheetLine.Month := Date2DMY(WorkDate(), 2);
                // CostSheetLine."Output Type" := CostSheetStr."Output Type";
                // CostSheetLine.Validate("Item No.", CostSheetStr."Item No.");
                // //CostSheetLine."Structure Code" := StrCode;
                // CostSheetLine."Mfg UOM" := CostSheetStr."Mfg UOM";
                // CostSheetLine.Validate("Output Type");
                // CostSheetLine."Start Date" := DMY2Date(01, Date2DMY(WorkDate(), 2), Date2DMY(WorkDate(), 3));
                // if not CostSheetLine.Insert() then
                //     CostSheetLine.Modify(false);

                //TMY / AYAN / 241024 / Bug376 - When any new line add in Structure list- Creatre Structure list - add new line then come back monthly cost and click update line, repestively all structure related number line it will add based on month filter. 
                CostSheetLine.SetRange("Document No.", DocNo);
                CostSheetLine.SetRange("Item No.", CostSheetStr."Item No.");
                CostSheetLine.SetRange(Month, Date2DMY(WorkDate(), 2));
                if Not CostSheetLine.FindFirst() then begin
                    CostSheetLine.Init();
                    CostSheetLine."Line No." := GetNextLineNo();
                    CostSheetLine."Document No." := DocNo;
                    CostSheetLine.Month := Date2DMY(WorkDate(), 2);
                    CostSheetLine."Output Type" := CostSheetStr."Output Type";
                    CostSheetLine.Validate("Item No.", CostSheetStr."Item No.");
                    //CostSheetLine."Structure Code" := StrCode;
                    CostSheetLine."Mfg UOM" := CostSheetStr."Mfg UOM";
                    CostSheetLine.Validate("Output Type");
                    CostSheetLine."Start Date" := DMY2Date(01, Date2DMY(WorkDate(), 2), Date2DMY(WorkDate(), 3));
                    CostSheetLine.Insert();
                end;





            until CostSheetStr.Next() = 0;
    end;

    procedure CopyStructureLine(CostSheetLine: Record "Monthly Cost Sheet Line"; StrCode: Code[20]; ToMonth: enum month; vYear: Integer)
    var
        CostSheetLine2: Record "Monthly Cost Sheet Line";
        LineNo: Integer;
    begin
        LineNo := 1000;
        CostSheetLine2.Reset();
        CostSheetLine2.SetRange("Document No.", StrCode);
        CostSheetLine2.SetRange(Month, Month::Jan);
        CostSheetLine2.SetRange(Certified, true);
        if CostSheetLine2.FindSet() then
            repeat
                CostSheetLine.Init();
                CostSheetLine."Document No." := CostSheetLine2."Document No.";
                CostSheetLine.Month := ToMonth;
                CostSheetLine.Year := vYear;
                CostSheetLine."Line No." := LineNo;
                CostSheetLine."Output Type" := CostSheetLine2."Output Type";
                CostSheetLine."Calculated Cost" := CostSheetLine2."Calculated Cost";
                CostSheetLine."Cost per MT" := CostSheetLine2."Cost per MT";
                CostSheetLine."Costing %" := CostSheetLine2."Costing %";
                CostSheetLine.Validate("Item No.", CostSheetLine2."Item No.");
                CostSheetLine."MT Value" := CostSheetLine2."MT Value";
                CostSheetLine."Net WA" := CostSheetLine2."Net WA";
                CostSheetLine."Raw Mat Price @ 1.0 mt" := CostSheetLine2."Raw Mat Price @ 1.0 mt";
                CostSheetLine."Resedue Price" := CostSheetLine2."Resedue Price";
                CostSheetLine.Validate("Sales Price", CostSheetLine2."Sales Price");
                CostSheetLine."Standard Cost" := CostSheetLine2."Standard Cost";
                //CostSheetLine."Structure Code" := StrCode;
                CostSheetLine.Insert();
                LineNo := CostSheetLine."Line No." + 1000;
            until CostSheetLine2.Next() = 0;
    end;

    procedure CalcStandardCostLine()
    var
        CostLine: Record "Monthly Cost Sheet Line";
    begin
        CostLine.Reset();
        CostLine.SetRange("Document No.", Rec."Document No.");
        CostLine.SetRange("Output Type", 'RESIDUE');
        // CostLine.SetRange(Month, Date2DMY(WorkDate(), 2));
        // CostLine.SetRange(Year, Date2DMY(WorkDate(), 3));
        If CostLine.FindSet() then
            repeat
                Validate("Resedue Price", Round((CostLine."Yield %" * CostLine."Sales Price" * 0.01), 1, '='));
            until CostLine.Next() = 0;
        CostLine.Reset();
        CostLine.SetRange("Document No.", Rec."Document No.");
        CostLine.SetRange("Output Type", 'FINISHED');
        // CostLine.SetRange(Month, Date2DMY(WorkDate(), 2));
        // CostLine.SetRange(Year, Date2DMY(WorkDate(), 3));
        If CostLine.FindSet() then
            repeat
                CostLine."Calculated Cost" := Round(("Net WA" * CostLine."Costing %" * 0.01), 0.00001, '=');
                CostLine."Calculated Cost" := CostLine."Calculated Cost" * 0.01;
                CostLine.Validate("Cost per MT", Round(((CostLine."Calculated Cost" / CostLine."Yield %") * 100), 1, '='));
                CostLine."Standard Cost" := CostLine."Cost per MT" / 1000;
                CostLine.Modify();
            until CostLine.Next() = 0;
        Message('Cost Updated');
    end;

    trigger OnInsert()
    begin
        /*    CSL.Reset();
           CSL.SetRange("Document No.", Rec."Document No.");
           CSL.SetRange(Month, Month::Jan);
           CSL.SetRange(Certified, true);
           if CSL.FindSet() then
               Error('Not permitted');
           "Line No." := GetNextLineNo();
           Year := Date2DMY(WorkDate(), 3); */

    end;

    trigger OnModify()
    begin
        /*   CSL.Reset();
          CSL.SetRange("Document No.", Rec."Document No.");
          CSL.SetRange(Month, Month::Jan);
          CSL.SetRange(Certified, true);
          if CSL.FindSet() then
              Error('Modification not permitted'); */
    end;

    Procedure GetNextLineNo(): Integer
    var
        MCL: Record "Monthly Cost Sheet Line";
    begin
        MCL.Reset();
        MCL.SetRange("Document No.", Rec."Document No.");
        MCL.SetRange(Month, Rec.Month);
        //MCL.SetRange(Year, Rec.Year);
        if MCL.FindLast() then
            exit(MCL."Line No." + 1000)
        else
            exit(1000);
    end;

    var
        Item: Record Item;
        CSL: Record "Monthly Cost Sheet Line";

}
