report 60300 "Manual Calculate Inventory"
{
    Caption = 'Manual Calculate Inventory';
    ProcessingOnly = true;

    dataset
    {
        dataitem(Location; Location)
        {
            dataitem(Item; Item)
            {
                trigger OnAfterGetRecord()
                var
                    ItemLedgerEntry: Record "Item Ledger Entry";
                    warehouseEntry: Record "Warehouse Entry";
                    ItemCostManagement: Codeunit ItemCostManagement;
                    costAmount, AverageCost, AverageCostACY : Decimal;
                begin
                    Clear(WStotalqty);
                    Clear(ILEtotalqty);
                    Clear(costAmount);
                    // gItemLedgerEntry.Reset();

                    ItemCostManagement.CalculateAverageCost(Item, AverageCost, AverageCostACY);
                    AverageCost := Round(AverageCost, GeneralLedgerSetup."Unit-Amount Rounding Precision");
                    gItemLedgerEntry.SetRange("Item No.", "No.");
                    gItemLedgerEntry.SetFilter("Posting Date", '<=%1', postingDateFill);
                    if gItemLedgerEntry.FindSet() then begin
                        repeat
                            gItemLedgerEntry.CalcFields("Cost Amount (Actual)");
                            costAmount += gItemLedgerEntry."Cost Amount (Actual)";
                        until gItemLedgerEntry.Next() = 0;
                    end;
                    if Location."Bin Mandatory" then begin
                        warehouseEntry.SetRange("Item No.", "No.");
                        warehouseEntry.SetRange("Location Code", Location.Code);
                        warehouseEntry.SetFilter("Registering Date", '<=%1', postingDateFill);
                        if BinCodeFill <> '' then
                            warehouseEntry.SetFilter("Bin Code", BinCodeFill);
                        if warehouseEntry.FindSet() then begin
                            repeat
                                InitManualPhyJnl(warehouseEntry, warehouseEntry."Qty. (Base)", costAmount, AverageCost);
                            until warehouseEntry.Next() = 0;
                        end
                    end else begin
                        ItemLedgerEntry.SetRange("Item No.", "No.");
                        ItemLedgerEntry.SetFilter("Posting Date", '<=%1', postingDateFill);
                        ItemLedgerEntry.SetRange("Location Code", Location.Code);
                        if ItemLedgerEntry.FindSet() then begin
                            repeat
                                InitManualPhyJnlILE(ItemLedgerEntry, ItemLedgerEntry.Quantity, costAmount, AverageCost);
                            until ItemLedgerEntry.Next() = 0;
                        end;
                        // 
                    end;
                end;

                trigger OnPreDataItem()
                begin
                    if itemNoFill <> '' then
                        SetFilter("No.", itemNoFill);
                    if BusinessAreaFill <> '' then
                        SetFilter("Business Area", BusinessAreaFill);
                    if ItemCategoryFill <> '' then
                        SetFilter("Item Category Code", ItemCategoryFill);
                    if PackedItemFill <> '' then
                        SetFilter("Packed Item", PackedItemFill);
                    SetRange("Date Filter", 0D, PostingDateFill);
                end;
            }

            trigger OnPreDataItem()
            begin
                if LocationFill <> '' then
                    SetFilter(Code, LocationFill);
            end;
        }
    }

    requestpage
    {
        // SaveValues = true;

        layout
        {
            area(content)
            {
                group(Options)
                {
                    Caption = 'Options';
                    field(PostingDate; PostingDateFill)
                    {
                        ApplicationArea = Basic, Suite;
                        Caption = 'Cut-Off Date';
                        ToolTip = 'Specifies the date for the posting of this batch job. By default, the working date is entered, but you can change it.';

                    }
                    field(ItemNo; ItemNoFill)
                    {
                        ApplicationArea = Basic, Suite;
                        Caption = ' ItemNo.';
                        ToolTip = 'Specifies the number of the Item that is processed by the report or batch job.';
                        TableRelation = Item."No.";

                        trigger OnValidate()
                        begin
                            if itemNoFill <> '' then begin
                                LocationFill := '';
                                BinCodeFill := '';
                            end;

                        end;
                    }
                    field(LocationFill; LocationFill)
                    {
                        ApplicationArea = Basic, Suite;
                        Caption = 'Location Code';
                        ToolTip = 'Specifies the number of the Item that is processed by the report or batch job.';
                        // TableRelation = Location.Code;
                        Lookup = true;

                        trigger OnLookup(var Text: Text): Boolean
                        var
                            location: Record Location;
                        begin
                            location.Reset();
                            if location.FindSet() then begin
                                if Page.RunModal(Page::"Location List", location) = Action::LookupOK then LocationFill := location.Code;
                            end;

                        end;

                        trigger OnValidate()
                        begin
                            if LocationFill <> '' then begin
                                BinCodeFill := '';
                            end;

                        end;


                    }
                    field(BinCodeFill; BinCodeFill)
                    {
                        ApplicationArea = Basic, Suite;
                        Caption = 'BIN Code';
                        ToolTip = 'Specifies the number of the bin that is processed by the report or batch job.';
                        // TableRelation = Bin.Code;
                        Lookup = true;

                        trigger OnLookup(var Text: Text): Boolean
                        var
                            Bin: Record Bin;
                        begin
                            bin.Reset();
                            bin.SetRange("Location Code", LocationFill);
                            if Bin.FindSet() then begin
                                if Page.RunModal(Page::"Bin List", Bin) = Action::LookupOK then BinCodeFill := Bin.Code;
                            end;

                        end;
                    }
                    field(ItemCategoryFill; ItemCategoryFill)
                    {
                        Caption = 'Item Category';
                        ApplicationArea = Basic, Suite;
                        Lookup = true;

                        trigger OnLookup(var Text: Text): Boolean
                        var
                            ItemCategory: Record "Item Category";
                        begin
                            ItemCategory.Reset();
                            if ItemCategory.FindFirst() then begin
                                if Page.RunModal(Page::"Item Categories", ItemCategory) = Action::LookupOK then ItemCategoryFill := ItemCategory.Code;
                            end;
                        end;
                    }
                    field(BusinessAreaFill; BusinessAreaFill)
                    {
                        Caption = 'Business Area';
                        ApplicationArea = Basic, Suite;
                        Lookup = true;
                        trigger OnLookup(var Text: Text): Boolean
                        var
                            BusinessArea: Record "Dimension Value";
                        begin
                            BusinessArea.Reset();
                            BusinessArea.SetRange("Dimension Code", 'BUSINESSGROUP');
                            if BusinessArea.FindSet() then begin
                                if Page.RunModal(Page::"Dimension Values", BusinessArea) = Action::LookupOK then BusinessAreaFill := BusinessArea.Code;
                            end;
                        end;
                    }
                    field(PackedItemFill; PackedItemFill)
                    {
                        Caption = 'Packed Item';
                        ApplicationArea = Basic, Suite;
                        Lookup = true;
                        trigger OnLookup(var Text: Text): Boolean
                        var
                            PackedItem: Record "Packed Item";
                        begin
                            PackedItem.Reset();
                            if PackedItem.FindSet() then begin
                                if Page.RunModal(Page::"Packed Item", PackedItem) = Action::LookupOK then PackedItemFill := PackedItem.Code;
                            end;
                        end;
                    }
                }
            }
        }

        trigger OnOpenPage()
        begin
            if postingDateFill = 0D then
                postingDateFill := WorkDate();
        end;
    }


    local procedure InitManualPhyJnl(var WE: Record "Warehouse Entry"; QtyCal: Decimal; costAmount: Decimal; unitcost: Decimal)
    var
        // costAmount: Decimal;
        // ILE: Record "Item Ledger Entry";
        ManualPhyInv: Record "Manual Item Journal Line";
        lastLineNo: Integer;
        ILE: Record "Item Ledger Entry";
        sumQty: Decimal;
    begin
        // Clear(costAmount);
        gInvSetup.Get();
        gInvSetup.TestField("Manual Phy Inv Template Name");
        ManualPhyInv.Reset();
        ManualPhyInv.SetRange("Journal Template Name", gInvSetup."Manual Phy Inv Template Name");
        ManualPhyInv.SetRange("Journal Batch Name", CurrentJnlBatchName);
        if ManualPhyInv.FindLast() then
            lastLineNo := ManualPhyInv."Line No." + 1000
        else
            lastLineNo := 1000;

        gManualItenJnlLine.Reset();
        gManualItenJnlLine.SetRange("Journal Template Name", gInvSetup."Manual Phy Inv Template Name");
        gManualItenJnlLine.SetRange("Journal Batch Name", CurrentJnlBatchName);
        gManualItenJnlLine.SetRange("Item No.", WE."Item No.");
        gManualItenJnlLine.SetRange("Location Code", WE."Location Code");
        gManualItenJnlLine.SetRange("Bin Code", WE."Bin Code");

        if gManualItenJnlLine.FindFirst() then begin
            gManualItenJnlLine."Qty. (Calculated)" += QtyCal;
            gManualItenJnlLine."Qty. (Phys. Inventory)" += QtyCal;
            gManualItenJnlLine.Quantity := 0;
            gManualItenJnlLine.Validate("Qty. (Calculated)");
            gManualItenJnlLine.Validate("Qty. (Phys. Inventory)");

            gManualItenJnlLine.Validate(Amount, costAmount);
            gManualItenJnlLine.Modify();
        end else begin
            gManualItenJnlLine.Init();
            gManualItenJnlLine."Journal Template Name" := gInvSetup."Manual Phy Inv Template Name";
            gManualItenJnlLine."Journal Batch Name" := CurrentJnlBatchName;

            gManualItenJnlLine."Line No." := lastLineNo;
            gManualItenJnlLine."Item No." := WE."Item No.";
            gManualItenJnlLine."Posting Date" := postingDateFill;
            gManualItenJnlLine."Location Code" := WE."Location Code";
            gManualItenJnlLine."Bin Code" := WE."Bin Code";
            gManualItenJnlLine."Qty. (Calculated)" := QtyCal;
            gManualItenJnlLine."Qty. (Phys. Inventory)" := QtyCal;
            gManualItenJnlLine.Quantity := 0;

            if gManualItenJnlLine.Insert() then begin
                gItemRec.Reset();
                gItemRec.SetRange("No.", WE."Item No.");
                if gItemRec.FindFirst() then begin
                    gManualItenJnlLine."Description" := gItemRec.Description;
                    gManualItenJnlLine."Item Ref. No." := gItemRec."REFERENCE ID";
                end;
                gManualItenJnlLine.Validate(Quantity, (gManualItenJnlLine."Qty. (Phys. Inventory)" - gManualItenJnlLine."Qty. (Calculated)"));

                if gManualItenJnlLine.Quantity < 0 then
                    gManualItenJnlLine."Entry Type" := gManualItenJnlLine."Entry Type"::"Negative Adjmt."
                else
                    gManualItenJnlLine."Entry Type" := gManualItenJnlLine."Entry Type"::"Positive Adjmt.";


                gManualItenJnlLine.Validate(Amount, costAmount);
                //VK code Comment
                // ILE.Reset();
                // ILE.SetCurrentKey(ILE."Item No.", ILE."Posting Date");
                // ILE.SetAscending("Posting Date", false);
                // ILE.SetRange(ILE."Item No.", gManualItenJnlLine."Item No.");
                // ILE.SetFilter(ILE."Posting Date", '..%1', gManualItenJnlLine."Posting Date");
                // if ILE.FindFirst() then begin
                //     repeat
                //         SumQty += ILE.Quantity;
                //     until ile.Next() = 0;
                // end;
                //VK code Comment
                gManualItenJnlLine.Validate("Unit Cost", unitcost);//gManualItenJnlLine.Amount / sumQty

                gManualItenJnlLine.Modify();
            end;
        end;
    end;

    local procedure InitManualPhyJnlILE(var pILE: Record "Item Ledger Entry"; QtyCal: Decimal; costAmount: Decimal; unitcost: Decimal)
    var
        // costAmount: Decimal;
        // ILE: Record "Item Ledger Entry";
        ManualPhyInv: Record "Manual Item Journal Line";
        lastLineNo: Integer;
        ILE: Record "Item Ledger Entry";
        sumQty: Decimal;
    begin
        // Clear(costAmount);

        gInvSetup.Get();
        gInvSetup.TestField("Manual Phy Inv Template Name");
        ManualPhyInv.Reset();
        ManualPhyInv.SetRange("Journal Template Name", gInvSetup."Manual Phy Inv Template Name");
        ManualPhyInv.SetRange("Journal Batch Name", CurrentJnlBatchName);
        if ManualPhyInv.FindLast() then
            lastLineNo := ManualPhyInv."Line No." + 1000
        else
            lastLineNo := 1000;

        gManualItenJnlLine.Reset();
        gManualItenJnlLine.SetRange("Journal Template Name", gInvSetup."Manual Phy Inv Template Name");
        gManualItenJnlLine.SetRange("Journal Batch Name", CurrentJnlBatchName);
        gManualItenJnlLine.SetRange("Item No.", pILE."Item No.");
        gManualItenJnlLine.SetRange("Location Code", pILE."Location Code");
        gManualItenJnlLine.SetRange("Bin Code", '');
        if gManualItenJnlLine.FindFirst() then begin
            gManualItenJnlLine."Qty. (Calculated)" += QtyCal;
            gManualItenJnlLine."Qty. (Phys. Inventory)" += QtyCal;
            gManualItenJnlLine.Quantity := 0;
            gManualItenJnlLine.Validate("Qty. (Calculated)");
            gManualItenJnlLine.Validate("Qty. (Phys. Inventory)");

            gItemLedgerEntry.Reset();
            gItemLedgerEntry.SetRange("Item No.", pILE."Item No.");
            gItemLedgerEntry.SetFilter("Posting Date", '<=%1', postingDateFill);
            if gItemLedgerEntry.FindSet() then begin
                repeat
                    gItemLedgerEntry.CalcFields("Cost Amount (Actual)");
                    costAmount += gItemLedgerEntry."Cost Amount (Actual)";
                until gItemLedgerEntry.Next() = 0;
            end;
            gManualItenJnlLine.Validate(Amount, costAmount);
            gManualItenJnlLine.Modify();

            gManualItenJnlLine.Modify();
        end else begin
            gManualItenJnlLine.Init();
            gManualItenJnlLine."Journal Template Name" := gInvSetup."Manual Phy Inv Template Name";
            gManualItenJnlLine."Journal Batch Name" := CurrentJnlBatchName;

            gManualItenJnlLine."Line No." := lastLineNo;
            gManualItenJnlLine."Item No." := pILE."Item No.";
            gManualItenJnlLine."Posting Date" := postingDateFill;
            gManualItenJnlLine."Location Code" := pILE."Location Code";
            gManualItenJnlLine."Bin Code" := '';
            gManualItenJnlLine."Qty. (Calculated)" := QtyCal;
            gManualItenJnlLine."Qty. (Phys. Inventory)" := QtyCal;
            gManualItenJnlLine.Quantity := 0;

            if gManualItenJnlLine.Insert() then begin
                gItemRec.Reset();
                gItemRec.SetRange("No.", pILE."Item No.");
                if gItemRec.FindFirst() then begin
                    gManualItenJnlLine."Description" := gItemRec.Description;
                    gManualItenJnlLine."Item Ref. No." := gItemRec."REFERENCE ID";
                end;
                gManualItenJnlLine.Validate(Quantity, (gManualItenJnlLine."Qty. (Phys. Inventory)" - gManualItenJnlLine."Qty. (Calculated)"));

                if gManualItenJnlLine.Quantity < 0 then
                    gManualItenJnlLine."Entry Type" := gManualItenJnlLine."Entry Type"::"Negative Adjmt."
                else
                    gManualItenJnlLine."Entry Type" := gManualItenJnlLine."Entry Type"::"Positive Adjmt.";

                gManualItenJnlLine.Validate(Amount, costAmount);

                //VK Code Comment
                // ILE.Reset();
                // ILE.SetCurrentKey(ILE."Item No.", ILE."Posting Date");
                // ILE.SetAscending("Posting Date", false);
                // ILE.SetRange(ILE."Item No.", gManualItenJnlLine."Item No.");
                // ILE.SetFilter(ILE."Posting Date", '..%1', gManualItenJnlLine."Posting Date");
                // if ILE.FindFirst() then begin
                //     repeat
                //         SumQty += ILE.Quantity;
                //     until ile.Next() = 0;
                // end;
                //VK Code Comment
                gManualItenJnlLine.Validate("Unit Cost", unitcost);//gManualItenJnlLine.Amount / sumQty
                gManualItenJnlLine.Modify();
            end;
        end;
    end;

    trigger OnInitReport()
    begin
        gInvSetup.Get();
        GeneralLedgerSetup.Get();
        gInvSetup.TestField("Manual Phy Inv Template Name");
        // if CurrentJnlBatchName = '' then
        //     Error('No Batch selected!');

    end;

    procedure SetCurrentJnlBatchName(Name: Code[10])
    begin
        CurrentJnlBatchName := Name;
    end;

    var
        gBin: Record Bin;
        gLocation: Record Location;

        gItem: Record Item;
        LocationFill: Text;
        BinCodeFill: Text;
        itemNoFill: Text;
        postingDateFill: Date;
        ItemCategoryFill: Text;
        BusinessAreaFill: Text;
        PackedItemFill: Text;
        GeneralLedgerSetup: Record "General Ledger Setup";
        gWarehouseEntry: Record "Warehouse Entry";
        gItemLedgerEntry: Record "Item Ledger Entry";
        gItemJnlLine: Record "Item Journal Line";

        gManualItenJnlLine: Record "Manual Item Journal Line";

        gItemRec: Record Item;
        gInvSetup: Record "Inventory Setup";
        WStotalqty: Decimal;
        ILEtotalqty: Decimal;
        CurrentJnlBatchName: Code[10];
}
