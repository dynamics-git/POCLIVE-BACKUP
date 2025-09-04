codeunit 50408 "QC Management"
{
    Permissions = TableData "Item Ledger Entry" = rm, TableData "Reservation Entry" = rimd, TableData "Action Message Entry" = rid;

    procedure CloseReservEntryTracking(ReservEntry: Record "Reservation Entry")
    var
        ReservEntry3: Record "Reservation Entry";
        LastEntryNo: Integer;
        Text33000250: Label 'Reservation Status should be Reservation or Tracking';
    begin
        IF (ReservEntry."Reservation Status" = ReservEntry."Reservation Status"::Reservation) OR
           (ReservEntry."Reservation Status" = ReservEntry."Reservation Status"::Tracking)
        THEN BEGIN
            ReservEntry3.LOCKTABLE;
            IF ReservEntry3.FIND('+') THEN
                LastEntryNo := ReservEntry3."Entry No.";
            ReservEntry3.GET(ReservEntry."Entry No.", NOT ReservEntry.Positive);
            IF (ReservEntry3."Lot No." <> '') OR (ReservEntry3."Serial No." <> '') OR
               (ReservEntry."Lot No." <> '') OR (ReservEntry."Serial No." <> '')
            THEN BEGIN
                ReservEntry."Reservation Status" := ReservEntry."Reservation Status"::Surplus;
                ReservEntry3."Reservation Status" := ReservEntry3."Reservation Status"::Surplus;
                ReservEntry.MODIFY;
                ReservEntry3.DELETE;
                ReservEntry3."Entry No." := LastEntryNo + 1;
                ReservEntry3.INSERT;
                TempSurplusEntry.DELETEALL;
                UpdateTempSurplusEntry(ReservEntry);
                UpdateTempSurplusEntry(ReservEntry3);
                ReservationEngineMgt.UpdateOrderTracking(TempSurplusEntry);
            END ELSE
                ReservationEngineMgt.CloseReservEntry(ReservEntry, TRUE, FALSE);
        END ELSE
            ERROR(Text33000250);
    end;

    procedure UpdateTempSurplusEntry(VAR ReservEntry: Record "Reservation Entry")
    begin
        IF ReservEntry."Reservation Status" <> ReservEntry."Reservation Status"::Surplus THEN
            EXIT;
        IF ReservEntry."Quantity (Base)" = 0 THEN
            EXIT;
        TempSurplusEntry := ReservEntry;
        IF NOT TempSurplusEntry.INSERT THEN
            TempSurplusEntry.MODIFY;
    end;
    //Item Jnl.-Post Line----------Start-------CU-22-------
    //RunWithCheck
    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Item Jnl.-Post Line", 'OnAfterPrepareItem', '', false, false)]
    local procedure OnAfterPrepareItem(VAR ItemJnlLineToPost: Record "Item Journal Line")
    var
        InvSetup: Record "Inventory Setup";
        PostItemJnlLine: Boolean; //aadya
    begin
        InvSetup.GET;
        IF InvSetup."Activate QC" THEN BEGIN
            IF ItemJnlLineToPost."Quality Ledger Entry No." <> 0 THEN
                PostItemJnlLine := TRUE;
        END;
    end;
    //Post Jnl Split Line
    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Item Jnl.-Post Line", 'OnPostSplitJnlLineOnBeforeSplitJnlLine', '', false, false)]
    local procedure OnPostSplitJnlLineOnBeforeSplitJnlLine(var ItemJournalLineToPost: Record "Item Journal Line")
    var
        PostItemJnlLine: Boolean;//AR
    begin
        //QC ++
        if ItemJournalLineToPost."Quality Ledger Entry No." <> 0 then
            PostItemJnlLine := true;
        //QC --
    end;

    //PostOutput

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Item Jnl.-Post Line", 'OnBeforePostItemJnlLine', '', true, true)]
    local procedure "Item Jnl.-Post Line_OnBeforePostItemJnlLine"
    (
        var ItemJournalLine: Record "Item Journal Line";
        CalledFromAdjustment: Boolean;
        CalledFromInvtPutawayPick: Boolean;
        var ItemRegister: Record "Item Register";
        var ItemLedgEntryNo: Integer;
        var ValueEntryNo: Integer;
        var ItemApplnEntryNo: Integer
    )
    var
        InvSetup: Record "Inventory Setup";
    begin
        with ItemJournalLine do begin
            case True OF
                "Entry Type" = "Entry Type"::Output:
                    begin
                        InvSetup.GET;
                        IF InvSetup."Activate QC" THEN BEGIN
                            IF NOT "After Inspection" THEN;
                            // CreateInspectionDataSheets;
                            //Commit(); NOt Require // MR 05052024
                        END;
                    end;
            end;
        END;
    end;
    /*  [EventSubscriber(ObjectType::Codeunit, Codeunit::"Item Jnl.-Post Line", 'OnAfterPostItemJnlLine', '', false, false)]
     local procedure OnAfterPostItemJnlLine(VAR ItemJournalLine: Record "Item Journal Line"; ItemLedgerEntry: Record "Item Ledger Entry")
     var
         InvSetup: Record "Inventory Setup";
     begin
         with ItemJournalLine do begin
             case True OF
                 "Entry Type" = "Entry Type"::Output:
                     begin
                         InvSetup.GET;
                         IF InvSetup."Activate QC" THEN BEGIN
                             IF NOT "After Inspection" THEN
                                 CreateInspectionDataSheets;
                         END;
                     end;
             end;
         END;
     end; */ //for POC MR

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Item Jnl.-Post Line", 'OnPostOutputOnBeforeCreateWhseJnlLine', '', false, false)]
    local procedure OnPostOutputOnBeforeCreateWhseJnlLine(var ItemJournalLine: Record "Item Journal Line"; var PostWhseJnlLine: Boolean)
    var
        InspectJnlLine: Codeunit "Inspection Jnl.-Post Line";
    begin
        InspectJnlLine.CheckPostProdOrderOutput(ItemJournalLine);
    end;

    //Apply Item Ledger Entry
    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Item Jnl.-Post Line", 'OnAfterApplyItemLedgEntrySetFilters', '', false, false)]
    local procedure OnAfterApplyItemLedgEntrySetFilters(VAR ItemLedgerEntry2: Record "Item Ledger Entry"; ItemLedgerEntry: Record "Item Ledger Entry")
    var
        ItemJnlLine: Record "Item Journal Line";
    begin

        // ExcludeQualityItems(ItemLedgerEntry2, ItemLedgerEntry.Positive, ItemJnlLine); //MR

    end;
    //procedure ExcludeQualityItems(VAR ItemLedgEntry2 : Record "Item Ledger Entry";Inbound : Boolean)
    procedure ExcludeQualityItems(VAR ItemLedgEntry2: Record "Item Ledger Entry"; Inbound: Boolean; ItemJnlLine: Record "Item Journal Line")
    var
        AcceptedQty: Decimal;
        Text33000250: Label 'Outbound Quantity is more than Quantity Accepted.';
        Text33000251: Label 'Negative inventory is not allowed if the item is QC Enabled.';
        QualityItemLedgEntry: Record "Quality Item Ledger Entry";
        Item: Record Item;
    begin
        IF ItemLedgEntry2.FIND('-') THEN
            REPEAT
                IF NOT QualityItemLedgEntry.GET(ItemLedgEntry2."Entry No.") THEN BEGIN
                    ItemLedgEntry2.MARK(TRUE);
                    AcceptedQty := AcceptedQty + ItemLedgEntry2."Remaining Quantity";
                END;
            UNTIL ItemLedgEntry2.NEXT = 0;
        ItemLedgEntry2.MARKEDONLY(TRUE);
        Item.Get(ItemLedgEntry2."Item No.");
        IF (NOT Inbound) AND (Item."QC Enabled") THEN
            IF NOT ItemLedgEntry2.FIND('-') THEN
                ERROR(Text33000251)
            ELSE
                IF AcceptedQty < ItemJnlLine.Quantity THEN
                    ERROR(Text33000250);
    end;

    procedure UpdateReworkComponents(QtyBase: Decimal; var ItemJnlLine: Record "Item Journal Line")
    var
        ProdOrderInspectComponents: Record "Rework Component";
    begin
        IF ProdOrderInspectComponents.GET(ProdOrderInspectComponents.Status::Released, ItemJnlLine."Order No.",
           ItemJnlLine."Order Line No.", ItemJnlLine."Inspection Receipt No.", ItemJnlLine."Prod. Order Comp. Line No.")
        THEN BEGIN
            ProdOrderInspectComponents."Quantity Consumed" := ProdOrderInspectComponents."Quantity Consumed" + QtyBase;
            ProdOrderInspectComponents."Remaining Quantity" := ProdOrderInspectComponents."Expected Quantity" -
            ProdOrderInspectComponents."Quantity Consumed";
            ProdOrderInspectComponents.MODIFY;
        END;
    end;
    //Item Jnl.-Post Line----------end----CU-22----------

    //Sales-Post----------Start-------CU-80-------
    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Sales-Post", 'OnBeforeReturnRcptLineInsert', '', false, false)]
    local procedure OnBeforeReturnRcptLineInsert(VAR ReturnRcptLine: Record "Return Receipt Line"; ReturnRcptHeader: Record "Return Receipt Header"; SalesLine: Record "Sales Line"; CommitIsSuppressed: Boolean)
    var
        InvSetup: Record "Inventory Setup";
    begin
        // SROQC1.0
        InvSetup.GET;
        IF InvSetup."Activate QC" THEN
            QualityInspection(ReturnRcptLine, ReturnRcptHeader, SalesLine);
        // SROQC1.0
    end;

    procedure QualityInspection(VAR ReturnRcptLine: Record "Return Receipt Line"; var ReturnRcptHeader: Record "Return Receipt Header"; var xSalesLine: Record "Sales Line")
    var
        InspectDataSheets: Codeunit "Inspection Data Sheets";
    begin
        IF (ReturnRcptLine.Type = ReturnRcptLine.Type::Item) AND
           (xSalesLine."Document Type" = xSalesLine."Document Type"::"Return Order")
           AND (ReturnRcptLine."QC Enabled") AND (ReturnRcptLine.Quantity <> 0) THEN BEGIN
            IF xSalesLine."Qty. Sending To Quality(R)" = 0 THEN
                InspectDataSheets.CreateReturnOrderIDS(ReturnRcptHeader, ReturnRcptLine);
        END;
    end;
    //Sales-Post-----------End--------CU-80-------
    //Purch.-Post----------Start-------CU-80-------
    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Purch.-Post", 'OnBeforePurchRcptLineInsert', '', false, false)]
    local procedure OnBeforePurchRcptLineInsert(VAR PurchRcptLine: Record "Purch. Rcpt. Line"; VAR PurchRcptHeader: Record "Purch. Rcpt. Header"; VAR PurchLine: Record "Purchase Line")
    var
        InvSetup: Record "Inventory Setup";
        PurchHeader: Record "Purchase Header";
    begin
        InvSetup.GET;
        IF InvSetup."Activate QC" THEN begin
            PurchHeader.GET(PurchLine."Document Type", PurchLine."Document No.");
            QualityCheckInspect(PurchRcptLine, PurchHeader, PurchRcptHeader, PurchLine);
        end;
    end;

    procedure QualityCheckInspect(VAR PurchRcptLinePar: Record "Purch. Rcpt. Line"; VAR PurchHeader: Record "Purchase Header"; VAR PurchRcptHeader: Record "Purch. Rcpt. Header"; VAR xPurchLine: Record "Purchase Line")
    var
        PurchRcptLine3: Record "Purch. Rcpt. Line";
        InspectDataSheets: Codeunit "Inspection Data Sheets";
        Text33000250: Label 'Reservation Status should be Reservation or Tracking';
    begin
        IF xPurchLine."Quality Before Receipt" THEN BEGIN
            xPurchLine.CALCFIELDS("Quantity Accepted");
            IF xPurchLine."Quantity Accepted" < xPurchLine."Qty. to Receive" + xPurchLine."Quantity Received" THEN
                ERROR(Text33000250, xPurchLine."Document No.", xPurchLine."Line No.");
            EXIT;
        END ELSE
            IF (PurchRcptLinePar.Type = PurchRcptLinePar.Type::Item) AND
               PurchRcptLinePar."QC Enabled" AND (PurchRcptLinePar.Quantity <> 0)
   THEN BEGIN
                IF xPurchLine."Qty. Sending to Quality(R)" = 0 THEN
                    InspectDataSheets."CreatePur.LineInspectDataSheet"(PurchRcptHeader, PurchRcptLinePar)
                ELSE BEGIN
                    PurchRcptLine3 := PurchRcptLinePar;
                    PurchRcptLine3.Quantity := xPurchLine."Qty. Sending to Quality(R)";
                    InspectDataSheets."CreatePur.LineInspectDataSheet"(PurchRcptHeader, PurchRcptLine3);
                    IF PurchRcptLinePar.Quantity <> xPurchLine."Qty. Sending to Quality(R)" THEN BEGIN
                        PurchRcptLine3.Quantity := PurchRcptLinePar.Quantity - xPurchLine."Qty. Sending to Quality(R)";
                        InspectDataSheets.CreatePurchOrderInspectDS(PurchHeader)
                    END
                END
            END;
    end;
    //Purch.-Post-----------End--------CU-80-------
    //Calculate Prod. Order----------Start-------CU-99000773-------
    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Calculate Prod. Order", 'OnAfterTransferRoutingLine', '', false, false)]
    local procedure OnAfterTransferRoutingLine(VAR ProdOrderLine: Record "Prod. Order Line"; VAR RoutingLine: Record "Routing Line"; VAR ProdOrderRoutingLine: Record "Prod. Order Routing Line")
    begin
        ProdOrderRoutingLine."Sub Assembly" := RoutingLine."Sub Assembly";
        ProdOrderRoutingLine."Sub Assembly Description" := RoutingLine."Sub Assembly Description";
        ProdOrderRoutingLine."QC Enabled" := RoutingLine."QC Enabled";
        ProdOrderRoutingLine."Spec ID" := RoutingLine."Spec ID";
        ProdOrderRoutingLine.Quantity := RoutingLine."Qty. Produced" * ProdOrderLine.Quantity;
        ProdOrderRoutingLine."Qty. to Produce" := RoutingLine."Qty. Produced" * ProdOrderLine.Quantity;
        ProdOrderRoutingLine."Sub Assembly UOM Code" := RoutingLine."Sub Assembly UOM Code";
    end;
    //Calculate Prod. Order-----------End--------CU-99000773-------
    //Inventory Profile Offsetting----------Start--CU99000854------------
    //TransItemLedgEntryToProfile(VAR InventoryProfile : Record "Inventory Profile";VAR Item : Record Item)
    [EventSubscriber(ObjectType::Table, 32, 'OnAfterFilterLinesWithItemToPlan', '', false, false)]
    local procedure OnAfterFilterLinesWithItemToPlan(VAR ItemLedgerEntry: Record "Item Ledger Entry"; VAR Item: Record Item)
    var
        QualityItemLedgerEntry: Record "Quality Item Ledger Entry";
    begin
        //Exclude Rejected Qty. from MRP calculations
        QualityItemLedgerEntry.Reset();
        QualityItemLedgerEntry.SETRANGE(QualityItemLedgerEntry."Entry No.", ItemLedgerEntry."Entry No.");
        QualityItemLedgerEntry.SETFILTER("Inspection Status", 'Rejected');
        IF QualityItemLedgerEntry.FIND('-') THEN BEGIN
            ItemLedgerEntry.SetRange("Entry No.", 0);
        END;
    end;
    //Inventory Profile Offsetting-----------End--CU99000854-------------
    var
        ReservationEngineMgt: Codeunit "Reservation Engine Mgt.";
        TempSurplusEntry: Record "Reservation Entry";
}