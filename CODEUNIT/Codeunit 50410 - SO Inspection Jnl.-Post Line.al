codeunit 50410 "SO Inspection Jnl.-Post Line"
{

    Permissions = TableData "Sales Shipment Line" = rimd;
    TableNo = "Inspection Receipt Header";

    trigger OnRun();
    begin
        InspectReceiptCheckLine.RunCheck(Rec);
        QualityLedgerEntry.RESET;
        QualityLedgerEntry.LOCKTABLE;
        if QualityLedgerEntry.FIND('+') then
            QualityLedgerEntryNo := QualityLedgerEntry."Entry No."
        else
            QualityLedgerEntryNo := 0;
        InitQualityLedger(Rec);

        if ("Item Tracking Exists") and ("Source Type" = "Source Type"::"Out Bound") and (not "Quality Before Shipment") then begin

            //SROQC1.0 With item tracking
            if ("Posted Sales Return Order  No." <> '') and ("Item Tracking Exists") then
                InsertQCItemTrackingLedgerRO
                (DATABASE::"Return Receipt Line", 0, "Posted Sales Return Order  No.", '', 0, "Sales Return Order Line No"
                                              , Rec)
            else
                InsertQCItemTrackingLedger(DATABASE::"Sales Shipment Line", 0, "Shipment No.", '', 0, "Sales Line No", Rec)
            //END ELSE IF  ("Item Tracking Exists") AND ("Source Type" = "Source Type" :: Transfer) THEN BEGIN//UDHOQC
        end else
            InsertQualityLedgerEntry(Rec);
        if "Source Type" = "Source Type"::"Out Bound" then begin
            if not "Quality Before Shipment" then begin

                // SOQC1.0 >>
                if "Sales Return Order No." = '' then;
                // SOQC1.0 >>
                // UpdateSalesShipmentLine(Rec);
            end else
                // UpdateWhseReceipts(Rec);
                UpdateWhseReceipts(Rec);
            InsertItemCustomerRating(Rec);
        end;
        UpdateInspectAcptLevels(Rec);
        "Posted By" := USERID;
        "Posted Date" := TODAY;
        "Posted Time" := TIME;
        Status := Status::"True";
        MODIFY;
    end;

    var
        TEXT000: Label 'Total Quatity should be equal to Quantity Received.';
        QualityLedgerEntry: Record "Quality Ledger Entry";
        QualityItemLedgEntry: Record "Quality Item Ledger Entry";
        ItemApplnEntry: Record "Item Application Entry";
        DeliveryChalan: Record "Delivery/Receipt Entry";
        ItemJnlLine: Record "Item Journal Line";
        InspectDataSheets: Codeunit "Inspection Data Sheets";
        ItemJnlPostLine: Codeunit "Item Jnl.-Post Line";
        InspectReceiptCheckLine: Codeunit "SO Inspection Jnl.-Check Line";
        QualityLedgerEntryNo: Integer;
        Text001: Label 'Output Quantity should be less than the Quality Accepted.';
        RemainQty: Decimal;
        QtyToApply: Decimal;
        Text002: Label 'Do you want to send the material back to Vendor/Works?';
        Text003: Label 'Do you want to receive the reworked material back?';
        Text004: Label 'Material is transferred to Vendor successfully.';
        Text005: Label 'Material is received back from Vendor successfully.';
        DimMgt: Codeunit DimensionManagement;

    procedure InsertQualityLedgerEntry(InspectReceipt: Record "Inspection Receipt Header");
    begin
        if InspectReceipt."Qty. Accepted" <> 0 then begin
            if InspectReceipt."Rework Level" = 0 then
                QualityLedgerEntry."Out bound Item Ledg. Entry No." := InspectReceipt."Item Ledger Entry No."
            else
                QualityLedgerEntry."Out bound Item Ledg. Entry No." := InspectReceipt."DC Outbound Ledger Entry.";
            QualityLedgerEntryNo := QualityLedgerEntryNo + 1;
            QualityLedgerEntry."Entry No." := QualityLedgerEntryNo;
            QualityLedgerEntry."Entry Type" := QualityLedgerEntry."Entry Type"::Accepted;
            QualityLedgerEntry.Quantity := InspectReceipt."Qty. Accepted";
            QualityLedgerEntry."Remaining Quantity" := InspectReceipt."Qty. Accepted";
            QualityLedgerEntry."Operation No." := InspectReceipt."Operation No.";
            QualityLedgerEntry.INSERT;
            if (InspectReceipt."Source Type" = InspectReceipt."Source Type"::"Out Bound") and
               (not InspectReceipt."Quality Before Shipment")
            then
                UpdateItemLedgerEntry(QualityLedgerEntry, false);
        end;
        if InspectReceipt."Qty. Rejected" <> 0 then begin
            if InspectReceipt."Rework Level" = 0 then
                QualityLedgerEntry."Out bound Item Ledg. Entry No." := InspectReceipt."Item Ledger Entry No."
            else
                QualityLedgerEntry."Out bound Item Ledg. Entry No." := InspectReceipt."DC Outbound Ledger Entry.";

            QualityLedgerEntryNo := QualityLedgerEntryNo + 1;
            QualityLedgerEntry."Entry No." := QualityLedgerEntryNo;
            QualityLedgerEntry."Entry Type" := QualityLedgerEntry."Entry Type"::Reject;
            QualityLedgerEntry.Quantity := InspectReceipt."Qty. Rejected";
            QualityLedgerEntry."Remaining Quantity" := InspectReceipt."Qty. Rejected";
            QualityLedgerEntry."Operation No." := InspectReceipt."Operation No.";
            QualityLedgerEntry.INSERT;
            if (InspectReceipt."Source Type" = InspectReceipt."Source Type"::"Out Bound") and
               (not InspectReceipt."Quality Before Shipment")
            then
                UpdateItemLedgerEntry(QualityLedgerEntry, false);
        end;
        if InspectReceipt."Qty. Accepted Under Deviation" <> 0 then begin
            if InspectReceipt."Rework Level" = 0 then
                QualityLedgerEntry."Out bound Item Ledg. Entry No." := InspectReceipt."Item Ledger Entry No."
            else
                QualityLedgerEntry."Out bound Item Ledg. Entry No." := InspectReceipt."DC Outbound Ledger Entry.";
            QualityLedgerEntryNo := QualityLedgerEntryNo + 1;
            QualityLedgerEntry."Entry No." := QualityLedgerEntryNo;
            QualityLedgerEntry."Entry Type" := QualityLedgerEntry."Entry Type"::Accepted;
            QualityLedgerEntry.Quantity := InspectReceipt."Qty. Accepted Under Deviation";
            QualityLedgerEntry."Remaining Quantity" := InspectReceipt."Qty. Accepted Under Deviation";
            QualityLedgerEntry."Accepted Under Dev. Reason" := InspectReceipt."Qty. Accepted UD Reason";
            QualityLedgerEntry."Reason Description" := InspectReceipt."Reason Description";
            QualityLedgerEntry."Operation No." := InspectReceipt."Operation No.";
            QualityLedgerEntry.INSERT;
            if (InspectReceipt."Source Type" = InspectReceipt."Source Type"::"Out Bound") and
               (not InspectReceipt."Quality Before Shipment")
            then
                UpdateItemLedgerEntry(QualityLedgerEntry, false);
        end;
        QualityLedgerEntry."In bound Item Ledger Entry No." := InspectReceipt."Item Ledger Entry No.";
        QualityLedgerEntry."Item Ledger Entry No." := InspectReceipt."Item Ledger Entry No.";
        UpdateParentInspectionReceipt(InspectReceipt);
        if InspectReceipt."Qty. Rework" <> 0 then begin
            QualityLedgerEntryNo := QualityLedgerEntryNo + 1;
            QualityLedgerEntry."Entry No." := QualityLedgerEntryNo;
            QualityLedgerEntry."Entry Type" := QualityLedgerEntry."Entry Type"::Rework;
            QualityLedgerEntry.Open := true;
            QualityLedgerEntry.Quantity := InspectReceipt."Qty. Rework";
            QualityLedgerEntry."Remaining Quantity" := InspectReceipt."Qty. Rework";
            QualityLedgerEntry."Accepted Under Dev. Reason" := '';
            QualityLedgerEntry."Reason Description" := '';
            QualityLedgerEntry."Operation No." := InspectReceipt."Operation No.";
            QualityLedgerEntry.INSERT;
        end;
    end;

    procedure InitQualityLedger(var InspectReceipt: Record "Inspection Receipt Header");
    begin
        QualityLedgerEntry.INIT;
        QualityLedgerEntry."Item No." := InspectReceipt."Item No.";
        QualityLedgerEntry."Sub Assembly Code" := InspectReceipt."Sub Assembly Code";
        QualityLedgerEntry."Posting Date" := InspectReceipt."Posting Date";

        if InspectReceipt."Source Type" = InspectReceipt."Source Type"::"Out Bound" then
            QualityLedgerEntry."Source No." := InspectReceipt."Order No."
        else
            QualityLedgerEntry."Source No." := InspectReceipt."Shipment No.";
        QualityLedgerEntry."Source Type" := InspectReceipt."Source Type";
        QualityLedgerEntry."Unit of Measure Code" := InspectReceipt."Unit of Measure Code";
        if InspectReceipt."Source Type" = InspectReceipt."Source Type"::"Out Bound" then begin
            //SROQC1.0 >>
            if InspectReceipt."Sales Return Order No." <> '' then begin
                QualityLedgerEntry."Sales Line No" := InspectReceipt."Sales Return Order Line No";
                QualityLedgerEntry."Order No." := InspectReceipt."Sales Return Order No.";
                QualityLedgerEntry."Posted Return Order No" := InspectReceipt."Posted Sales Return Order  No.";
            end else begin
                QualityLedgerEntry."Order No." := InspectReceipt."Order No.";
                QualityLedgerEntry."Order Line No." := InspectReceipt."Sales Line No";
                QualityLedgerEntry."Sales Line No" := InspectReceipt."Sales Line No";
            end;
            //SROQC1.0 <<

        end else begin
            QualityLedgerEntry."Order No." := InspectReceipt."Prod. Order No.";
            QualityLedgerEntry."Order Line No." := InspectReceipt."Prod. Order Line";
        end;

        QualityLedgerEntry."Document No." := InspectReceipt."No.";
        QualityLedgerEntry."Location Code" := InspectReceipt."Location Code";
        QualityLedgerEntry."New Location Code" := InspectReceipt."New Location Code";
        QualityLedgerEntry."Lot No." := InspectReceipt."Lot No.";
        QualityLedgerEntry."Item Ledger Entry No." := InspectReceipt."Item Ledger Entry No.";
        QualityLedgerEntry."Vendor No." := InspectReceipt."Vendor No.";
        QualityLedgerEntry."Rework Level" := InspectReceipt."Rework Level";
        QualityLedgerEntry."Rework Reference No." := InspectReceipt."Rework Reference No.";
        QualityLedgerEntry."Unit of Measure Code" := InspectReceipt."Unit of Measure Code";
        QualityLedgerEntry."Qty. per Unit of Measure" := InspectReceipt."Qty. per Unit of Measure";
    end;

    procedure UpdateItemLedgerEntry(QualityLedgEntry2: Record "Quality Ledger Entry"; ItemTrackingExists: Boolean);
    var
        ItemApplnEntry: Record "Item Application Entry";
        InsRcpt: Record "Inspection Receipt Header";
    begin
        ItemJnlLine.SETRANGE(ItemJnlLine."Journal Template Name", 'RECLASS');
        ItemJnlLine.SETRANGE(ItemJnlLine."Journal Batch Name", 'DEFAULT');
        if ItemJnlLine.FIND('-') then
            ItemJnlLine.DELETEALL;
        ItemJnlLine.RESET;
        ItemJnlLine.INIT;
        ItemJnlLine."Journal Template Name" := 'RECLASS';
        ItemJnlLine."Journal Batch Name" := 'DEFAULT';
        ItemJnlLine."Posting Date" := WORKDATE;
        ItemJnlLine."Document Date" := WORKDATE;
        ItemJnlLine."Document No." := QualityLedgEntry2."Document No.";
        ItemJnlLine."Line No." := ItemReclassLineNo;
        ItemJnlLine."Entry Type" := ItemJnlLine."Entry Type"::Transfer;
        ItemJnlLine.VALIDATE("Item No.", QualityLedgEntry2."Item No.");
        if QualityLedgEntry2."Unit of Measure Code" <> '' then
            ItemJnlLine.VALIDATE("Unit of Measure Code", QualityLedgEntry2."Unit of Measure Code");
        if QualityLedgEntry2."Rework Level" = 0 then begin
            ItemJnlLine.VALIDATE(Quantity, QualityLedgEntry2."Remaining Quantity");
            if QualityLedgEntry2."Location Code" <> '' then
                ItemJnlLine.VALIDATE("Location Code", QualityLedgEntry2."Location Code");
            //02 <<
            if QualityLedgEntry2."Entry Type" <> QualityLedgEntry2."Entry Type"::Accepted then
                //02 >>
                if QualityLedgEntry2."New Location Code" <> '' then
                    ItemJnlLine.VALIDATE("New Location Code", QualityLedgEntry2."New Location Code");
            ItemJnlLine.VALIDATE("Applies-to Entry", QualityLedgerEntry."In bound Item Ledger Entry No.");
            ItemJnlLine."Quality Ledger Entry No." := QualityLedgEntry2."Entry No.";
            //NAV2013
            if InsRcpt.GET(QualityLedgEntry2."Document No.") then;
            ItemJnlLine."Dimension Set ID" := InsRcpt."Dimension Set ID";
            ItemJnlLine."New Dimension Set ID" := InsRcpt."Dimension Set ID";
            //NAV2013

            ItemJnlLine.INSERT;

            //NAV2013>>
            /*
            TempJnlLineDim.DELETEALL;
            TempDocDim.RESET;
            TempDocDim.SETRANGE("Table ID",DATABASE::"Purchase Line");
            TempDocDim.SETRANGE("Line No.",InsRcpt."Purch Line No");
            TempDocDim.SETRANGE("Document No.",InsRcpt."Order No.");
            IF TempDocDim.FIND('-') THEN
              REPEAT
                DimMgt.CopyDocDimToJnlLineDim(TempDocDim,TempJnlLineDim);
              UNTIL TempDocDim.NEXT=0;
            IF TempJnlLineDim.FIND('-') THEN BEGIN
              REPEAT
                TempJnlLineDim."New Dimension Value Code" := TempJnlLineDim."Dimension Value Code";
                TempJnlLineDim.MODIFY;
              UNTIL TempJnlLineDim.NEXT = 0;
              ItemJnlPostLine.RunWithCheck(ItemJnlLine,TempJnlLineDim);
            END ELSE
               CODEUNIT.RUN(CODEUNIT::"Item Jnl.-Post",ItemJnlLine);
             */
            //NAV2013<<
            ItemJnlPostLine.RunWithCheck(ItemJnlLine);
            //NAV2013<<

            if (QualityLedgerEntry."Entry Type" = QualityLedgerEntry."Entry Type"::Accepted) or
               (QualityLedgerEntry."Entry Type" = QualityLedgerEntry."Entry Type"::Reject)
            then begin
                ItemApplnEntry.SETRANGE("Transferred-from Entry No.", QualityLedgEntry2."Out bound Item Ledg. Entry No.");
                if ItemApplnEntry.FIND('+') then
                    QualityLedgerEntry."Item Ledger Entry No." := ItemApplnEntry."Outbound Item Entry No.";
            end;
            UpdateQualityItemLedgEntry;
        end else begin
            QualityItemLedgEntry.SETRANGE("Entry No.", QualityLedgEntry2."Out bound Item Ledg. Entry No.");
            RemainQty := QualityLedgEntry2.Quantity;
            if QualityItemLedgEntry.FIND('-') then
                repeat
                    if RemainQty < QualityItemLedgEntry."Remaining Quantity" then
                        QtyToApply := RemainQty
                    else
                        QtyToApply := QualityItemLedgEntry."Remaining Quantity";
                    RemainQty := RemainQty - QtyToApply;
                    if QtyToApply <> 0 then begin
                        ItemJnlLine.SETRANGE(ItemJnlLine."Journal Template Name", 'RECLASS');
                        ItemJnlLine.SETRANGE(ItemJnlLine."Journal Batch Name", 'DEFAULT');
                        if ItemJnlLine.FIND('-') then
                            ItemJnlLine.DELETEALL;
                        ItemJnlLine.RESET;
                        ItemJnlLine.INIT;
                        ItemJnlLine."Journal Template Name" := 'RECLASS';
                        ItemJnlLine."Journal Batch Name" := 'DEFAULT';
                        ItemJnlLine."Posting Date" := WORKDATE;
                        ItemJnlLine."Document Date" := WORKDATE;
                        ItemJnlLine."Document No." := QualityLedgEntry2."Document No.";
                        ItemJnlLine."Line No." := ItemReclassLineNo;
                        ItemJnlLine."Entry Type" := ItemJnlLine."Entry Type"::Transfer;
                        ItemJnlLine.VALIDATE("Item No.", QualityLedgEntry2."Item No.");
                        ItemJnlLine."Applies-to Entry" := QualityItemLedgEntry."Entry No.";
                        ItemJnlLine.VALIDATE(Quantity, QtyToApply);
                        ItemJnlLine.VALIDATE("Location Code", QualityLedgEntry2."Location Code");
                        ItemJnlLine.VALIDATE("New Location Code", QualityLedgEntry2."Location Code");
                        ItemJnlLine.VALIDATE("Applies-to Entry", QualityItemLedgEntry."Entry No.");
                        ItemJnlLine."Quality Ledger Entry No." := QualityLedgEntry2."Entry No.";
                        QualityLedgerEntry."In bound Item Ledger Entry No." := QualityItemLedgEntry."Entry No.";
                        //NAV2013>>
                        if InsRcpt.GET(QualityLedgEntry2."Document No.") then;
                        ItemJnlLine."Dimension Set ID" := InsRcpt."Dimension Set ID";
                        ItemJnlLine."New Dimension Set ID" := InsRcpt."Dimension Set ID";
                        //NAV2013>>

                        ItemJnlLine.INSERT;

                        //NAV2013>>
                        /*
                        TempJnlLineDim.DELETEALL;
                        TempDocDim.RESET;
                        TempDocDim.SETRANGE("Table ID",DATABASE::"Purchase Line");
                        TempDocDim.SETRANGE("Line No.",InsRcpt."Purch Line No");
                        TempDocDim.SETRANGE("Document No.",InsRcpt."Order No.");
                        IF TempDocDim.FIND('-') THEN
                          REPEAT
                            DimMgt.CopyDocDimToJnlLineDim(TempDocDim,TempJnlLineDim);
                          UNTIL TempDocDim.NEXT=0;
                        IF TempJnlLineDim.FIND('-') THEN BEGIN
                          REPEAT
                            TempJnlLineDim."New Dimension Value Code" := TempJnlLineDim."Dimension Value Code";
                            TempJnlLineDim.MODIFY;
                          UNTIL TempJnlLineDim.NEXT = 0;
                          ItemJnlPostLine.RunWithCheck(ItemJnlLine,TempJnlLineDim);
                        END ELSE
                           CODEUNIT.RUN(CODEUNIT::"Item Jnl.-Post",ItemJnlLine);
                         */
                        //NAV2013<<
                        ItemJnlPostLine.RunWithCheck(ItemJnlLine);
                        //NAV2013<<

                        if (QualityLedgerEntry."Entry Type" = QualityLedgerEntry."Entry Type"::Accepted) or
                           (QualityLedgerEntry."Entry Type" = QualityLedgerEntry."Entry Type"::Reject)
                        then begin
                            ItemApplnEntry.SETRANGE("Transferred-from Entry No.", QualityLedgerEntry."Out bound Item Ledg. Entry No.");
                            if ItemApplnEntry.FIND('+') then
                                QualityLedgerEntry."Item Ledger Entry No." := ItemApplnEntry."Outbound Item Entry No.";
                        end;
                        UpdateQualityItemLedgEntry;
                    end;
                until QualityItemLedgEntry.NEXT = 0;
        end;
        QualityLedgerEntry.Open := false;
        QualityLedgerEntry."Remaining Quantity" := 0;
        QualityLedgerEntry.MODIFY;

    end;

    procedure UpdateParentInspectionReceipt(InspectReceipt: Record "Inspection Receipt Header");
    var
        ParentInspectionReceipt: Record "Inspection Receipt Header";
        QualityLedgEntry2: Record "Quality Ledger Entry";
        ProdOrderInspectComp: Record "Rework Component";
        ProdOrderInspectRtng: Record "Rework Routing Line";
    begin
        if ParentInspectionReceipt.GET(InspectReceipt."Rework Reference No.") then begin
            ParentInspectionReceipt."Rework Completed" := true;
            ParentInspectionReceipt.MODIFY;
            if InspectReceipt."In Process" then begin
                ProdOrderInspectComp.SETRANGE(Status, ProdOrderInspectComp.Status::Released);
                ProdOrderInspectComp.SETRANGE("Prod. Order No.", InspectReceipt."Prod. Order No.");
                ProdOrderInspectComp.SETRANGE("Prod. Order Line No.", InspectReceipt."Prod. Order Line");
                ProdOrderInspectComp.SETRANGE("Inspection Receipt No.", InspectReceipt."Rework Reference No.");
                ProdOrderInspectComp.MODIFYALL("Rework Completed", true);
                ProdOrderInspectRtng.SETRANGE("Routing Status", ProdOrderInspectRtng."Routing Status"::"In Progress");
                ProdOrderInspectRtng.SETRANGE("Prod. Order No.", InspectReceipt."Prod. Order No.");
                ProdOrderInspectRtng.SETRANGE("Routing Reference No.", InspectReceipt."Routing Reference No.");
                ProdOrderInspectRtng.SETRANGE("Routing No.", InspectReceipt."Routing No.");
                ProdOrderInspectRtng.SETRANGE("Inspection Receipt No.", InspectReceipt."Rework Reference No.");
                ProdOrderInspectRtng.MODIFYALL("Routing Status", ProdOrderInspectRtng."Routing Status"::Finished);
            end;
        end;

        if not InspectReceipt."Item Tracking Exists" then begin
            QualityLedgEntry2.SETRANGE("Document No.", InspectReceipt."Rework Reference No.");
            QualityLedgEntry2.SETRANGE("Entry Type", QualityLedgEntry2."Entry Type"::Rework);
            QualityLedgEntry2.SETRANGE(Open, true);
            if QualityLedgEntry2.FIND('-') then begin
                QualityLedgEntry2."Remaining Quantity" := QualityLedgEntry2."Remaining Quantity" - InspectReceipt.Quantity;
                if QualityLedgEntry2."Remaining Quantity" = 0 then
                    QualityLedgEntry2.Open := false;
                if QualityItemLedgEntry.GET(InspectReceipt."DC Outbound Ledger Entry.") then begin
                    QualityItemLedgEntry."Quality Ledger Entry No." := QualityLedgerEntry."Entry No.";
                    QualityItemLedgEntry.Rework := true;
                    QualityItemLedgEntry.Accept := false;
                    QualityItemLedgEntry.MODIFY;
                end;
                QualityLedgEntry2.MODIFY;
            end;
        end;
    end;

    procedure UpdateParentQualityLedgEntry(RoutingReferenceNo: Code[20]);
    var
        QualityLedgEntry2: Record "Quality Ledger Entry";
    begin
        QualityLedgEntry2.SETRANGE("Item Ledger Entry No.", QualityLedgerEntry."Item Ledger Entry No.");
        QualityLedgEntry2.SETRANGE("Document No.", RoutingReferenceNo);
        if QualityLedgEntry2.FIND('-') then begin
            QualityLedgEntry2."Remaining Quantity" := 0;
            QualityLedgEntry2.Open := false;
            QualityLedgEntry2.MODIFY;
        end;
    end;

    procedure UpdateInspectRoutingComponents();
    begin
    end;

    procedure UpdateQualityItemLedgEntry();
    var
        QualityItemLedgEntry: Record "Quality Item Ledger Entry";
        ItemLedgEntry: Record "Item Ledger Entry";
    begin
        with QualityLedgerEntry do begin
            case "Entry Type" of
                "Entry Type"::Reject:
                    begin
                        ItemLedgEntry.GET(QualityLedgerEntry."Item Ledger Entry No.");
                        QualityItemLedgEntry.TRANSFERFIELDS(ItemLedgEntry);
                        QualityItemLedgEntry."Inspection Status" := QualityItemLedgEntry."Inspection Status"::Rejected;
                        QualityItemLedgEntry."Quality Ledger Entry No." := QualityLedgerEntry."Entry No.";
                        QualityItemLedgEntry.Reject := true;
                        QualityItemLedgEntry.Accept := false;
                        QualityItemLedgEntry.INSERT;
                    end;
                "Entry Type"::Rework, "Entry Type"::Reworked:
                    exit;
            end;
            QualityItemLedgEntry."Quality Ledger Entry No." := QualityLedgerEntry."Entry No.";
            QualityItemLedgEntry.GET(QualityLedgerEntry."In bound Item Ledger Entry No.");
            if QualityLedgerEntry."Rework Reference No." = '' then begin
                QualityItemLedgEntry."Remaining Quantity" := QualityItemLedgEntry."Remaining Quantity" - QualityLedgerEntry.Quantity;
                QualityItemLedgEntry.Accept := false;
                QualityItemLedgEntry.Rework := true;
            end else begin
                QualityItemLedgEntry."Remaining Quantity" := QualityItemLedgEntry."Remaining Quantity" - QtyToApply;
                QualityItemLedgEntry.Accept := false;
                QualityItemLedgEntry.Rework := true;
            end;
            if QualityItemLedgEntry."Remaining Quantity" = 0 then
                QualityItemLedgEntry.DELETE
            else
                QualityItemLedgEntry.MODIFY;
        end;
    end;

    procedure UpdateWhseShipment(InspectReceipt2: Record "Inspection Receipt Header");
    var
        WhseShipmentLine: Record "Warehouse Shipment Line";
    begin
        WhseShipmentLine.RESET;
        WhseShipmentLine.SETRANGE("Source Type", 37);
        WhseShipmentLine.SETRANGE("Source Subtype", 1);
        WhseShipmentLine.SETRANGE("Source Document", WhseShipmentLine."Source Document"::"Sales Order");
        WhseShipmentLine.SETRANGE("Source No.", InspectReceipt2."Order No.");
        WhseShipmentLine.SETRANGE("Source Line No.", InspectReceipt2."Sales Line No");
        if WhseShipmentLine.FIND('-') then begin
            WhseShipmentLine."Quantity Accepted" := WhseShipmentLine."Quantity Accepted" +
            InspectReceipt2."Qty. Accepted" + InspectReceipt2."Qty. Accepted Under Deviation";
            if InspectReceipt2."Rework Level" = 0 then
                WhseShipmentLine."Quantity Rework" := WhseShipmentLine."Quantity Rework" + InspectReceipt2."Qty. Rework"
            else
                WhseShipmentLine."Quantity Rework" := WhseShipmentLine."Quantity Rework" - InspectReceipt2.Quantity +
                                                     InspectReceipt2."Qty. Rework";
            WhseShipmentLine."Quantity Rejected" := WhseShipmentLine."Quantity Rejected" + InspectReceipt2."Qty. Rejected";
            WhseShipmentLine.MODIFY;
        end;
    end;

    procedure UpdateWhseReceipts(InspectReceipt2: Record "Inspection Receipt Header");
    var
        WhseReceiptLine: Record "Warehouse Receipt Line";
    begin
        WhseReceiptLine.RESET;
        WhseReceiptLine.SETRANGE("Source Type", 39);
        WhseReceiptLine.SETRANGE("Source Subtype", 1);
        WhseReceiptLine.SETRANGE("Source Document", WhseReceiptLine."Source Document"::"Purchase Order");
        WhseReceiptLine.SETRANGE("Source No.", InspectReceipt2."Order No.");
        WhseReceiptLine.SETRANGE("Source Line No.", InspectReceipt2."Purch Line No");
        if WhseReceiptLine.FIND('-') then begin
            WhseReceiptLine."Quantity Accepted" := WhseReceiptLine."Quantity Accepted" +
            InspectReceipt2."Qty. Accepted" + InspectReceipt2."Qty. Accepted Under Deviation";
            if InspectReceipt2."Rework Level" = 0 then
                WhseReceiptLine."Quantity Rework" := WhseReceiptLine."Quantity Rework" + InspectReceipt2."Qty. Rework"
            else
                WhseReceiptLine."Quantity Rework" := WhseReceiptLine."Quantity Rework" - InspectReceipt2.Quantity +
                                                     InspectReceipt2."Qty. Rework";
            WhseReceiptLine."Quantity Rejected" := WhseReceiptLine."Quantity Rejected" + InspectReceipt2."Qty. Rejected";
            WhseReceiptLine.MODIFY;
        end;
    end;

    procedure UpdateSalesShipmentLine(InspectReceipt2: Record "Inspection Receipt Header");
    var
        SalesShipmentLine: Record "Sales Shipment Line";
    begin
        SalesShipmentLine.RESET;
        SalesShipmentLine.SETRANGE("Document No.", InspectReceipt2."Shipment No.");
        SalesShipmentLine.SETRANGE("Line No.", InspectReceipt2."Sales Line No");
        SalesShipmentLine.FIND('-');
        SalesShipmentLine."Quantity Accepted" += InspectReceipt2."Qty. Accepted" + InspectReceipt2."Qty. Accepted Under Deviation";
        SalesShipmentLine."Quantity Rework" := InspectReceipt2."Qty. Rework";
        SalesShipmentLine."Quantity Rejected" += InspectReceipt2."Qty. Rejected";
        SalesShipmentLine.MODIFY;
        UpdatePostedWhseReceipts(InspectReceipt2);
    end;

    procedure UpdatePostedWhseReceipts(InspectReceipt2: Record "Inspection Receipt Header");
    var
        PostWReceiptLine: Record "Posted Whse. Shipment Line";
    begin
        PostWReceiptLine.RESET;
        PostWReceiptLine.SETRANGE("Source Document", PostWReceiptLine."Source Document"::"Sales Order");
        PostWReceiptLine.SETRANGE("Posted Source No.", InspectReceipt2."Shipment No.");
        PostWReceiptLine.SETRANGE("Source Line No.", InspectReceipt2."Sales Line No");
        if PostWReceiptLine.FIND('-') then begin
            PostWReceiptLine."Quantity Accepted" += InspectReceipt2."Qty. Accepted" + InspectReceipt2."Qty. Accepted Under Deviation";
            PostWReceiptLine."Quantity Rework" := InspectReceipt2."Qty. Rework";
            PostWReceiptLine."Quantity Rejected" += InspectReceipt2."Qty. Rejected";
            PostWReceiptLine.MODIFY;
            UpdateWhsePick(PostWReceiptLine);
        end;
    end;

    procedure UpdateWhsePick(PostWReceiptLine2: Record "Posted Whse. Shipment Line");
    var
        WhseActivityLIne: Record "Warehouse Activity Line";
        TempWhseActivityLine1: Record "Warehouse Activity Line" temporary;
        TempWhseActivityLine2: Record "Warehouse Activity Line" temporary;
    begin
        WhseActivityLIne.RESET;
        WhseActivityLIne.SETRANGE("Whse. Document Type", WhseActivityLIne."Whse. Document Type"::Shipment);
        WhseActivityLIne.SETRANGE(WhseActivityLIne."Whse. Document No.", PostWReceiptLine2."No.");
        WhseActivityLIne.SETRANGE("Whse. Document Line No.", PostWReceiptLine2."Line No.");
        if WhseActivityLIne.FIND('-') then begin
            if WhseActivityLIne.COUNT = 1 then begin
                WhseActivityLIne."Quantity Accepted" := WhseActivityLIne."Quantity Accepted" + PostWReceiptLine2."Quantity Accepted";
                WhseActivityLIne."Quantity Rework" := WhseActivityLIne."Quantity Rework" + PostWReceiptLine2."Quantity Rework";
                WhseActivityLIne."Quantity Rejected" := WhseActivityLIne."Quantity Rejected" + PostWReceiptLine2."Quantity Rejected";
                WhseActivityLIne.MODIFY;
                exit
            end else begin
                repeat
                    if WhseActivityLIne."Cross-Dock Information" = WhseActivityLIne."Cross-Dock Information"::"Cross-Dock Items" then
                        TempWhseActivityLine1 := WhseActivityLIne
                    else
                        TempWhseActivityLine2 := WhseActivityLIne;
                until WhseActivityLIne.NEXT = 0;

                if TempWhseActivityLine1.Quantity <= PostWReceiptLine2."Quantity Accepted" then begin
                    TempWhseActivityLine1."Quantity Accepted" := TempWhseActivityLine1.Quantity;
                    TempWhseActivityLine2."Quantity Accepted" := PostWReceiptLine2."Quantity Accepted" - TempWhseActivityLine1.Quantity;
                end else
                    TempWhseActivityLine1."Quantity Accepted" := PostWReceiptLine2."Quantity Accepted";

                if TempWhseActivityLine2.Quantity <= PostWReceiptLine2."Quantity Rejected" then begin
                    TempWhseActivityLine2."Quantity Rejected" := TempWhseActivityLine2.Quantity;
                    TempWhseActivityLine1."Quantity Rejected" := PostWReceiptLine2."Quantity Rejected" - TempWhseActivityLine2.Quantity;
                end else
                    TempWhseActivityLine2."Quantity Rejected" := PostWReceiptLine2."Quantity Rejected";

                TempWhseActivityLine1."Quantity Rework" := TempWhseActivityLine1.Quantity - TempWhseActivityLine1."Quantity Accepted" -
                                                           TempWhseActivityLine1."Quantity Rejected";
                TempWhseActivityLine2."Quantity Rework" := TempWhseActivityLine2.Quantity - TempWhseActivityLine2."Quantity Accepted" -
                                                           TempWhseActivityLine2."Quantity Rejected";


                if WhseActivityLIne."Cross-Dock Information" = WhseActivityLIne."Cross-Dock Information"::"Cross-Dock Items" then begin
                    WhseActivityLIne := TempWhseActivityLine1;
                    WhseActivityLIne.MODIFY;
                end else begin
                    WhseActivityLIne := TempWhseActivityLine2;
                    WhseActivityLIne.MODIFY;
                end;
            end;
        end;
    end;

    procedure CallPostedItemTrackingForm(Type: Integer; Subtype: Integer; ID: Code[20]; BatchName: Code[10]; ProdOrderLine: Integer; RefNo: Integer; var InspectReceipt2: Record "Inspection Receipt Header") OK: Boolean;
    var
        ItemEntryRelation: Record "Item Entry Relation";
        QualityItemLedgEntry: Record "Quality Item Ledger Entry";
        TempItemLedgEntry1: Record "Quality Item Ledger Entry" temporary;
        SignFactor: Integer;
    begin
        ItemEntryRelation.SETCURRENTKEY("Source ID", "Source Type");
        ItemEntryRelation.SETRANGE("Source Type", Type);
        ItemEntryRelation.SETRANGE("Source Subtype", Subtype);
        ItemEntryRelation.SETRANGE("Source ID", ID);
        ItemEntryRelation.SETRANGE("Source Batch Name", BatchName);
        ItemEntryRelation.SETRANGE("Source Prod. Order Line", ProdOrderLine);
        ItemEntryRelation.SETRANGE("Source Ref. No.", RefNo);
        //New Change <<
        //ItemEntryRelation.SETRANGE("Lot No.",InspectReceipt2."Lot No.");
        ItemEntryRelation.SETRANGE("Lot No.", InspectReceipt2."Lot No.");
        //New Change >>
        TempItemLedgEntry1.DELETEALL;
        if ItemEntryRelation.FIND('-') then begin
            SignFactor := TableSignFactor(Type);
            if InspectReceipt2.Status = InspectReceipt2.Status::"false" then begin
                if InspectReceipt2."Rework Level" = 0 then begin
                    repeat
                        if QualityItemLedgEntry.GET(ItemEntryRelation."Item Entry No.") then begin
                            if (QualityItemLedgEntry."Inspection Status" = QualityItemLedgEntry."Inspection Status"::"Under Inspection") then begin
                                TempItemLedgEntry1 := QualityItemLedgEntry;
                                TempItemLedgEntry1.INSERT;
                            end;
                        end;
                    until ItemEntryRelation.NEXT = 0;
                    PAGE.RUNMODAL(PAGE::"Inspection Item Tracking Lines", TempItemLedgEntry1)
                end else begin
                    if InspectReceipt2."Serial No." = '' then begin
                        QualityItemLedgEntry.SETRANGE("Lot No.", InspectReceipt2."Lot No.");
                        if QualityItemLedgEntry.FIND('-') then begin
                            TempItemLedgEntry1 := QualityItemLedgEntry;
                            TempItemLedgEntry1.INSERT;
                        end;
                    end else begin
                        QualityItemLedgEntry.SETRANGE("Serial No.", InspectReceipt2."Serial No.");
                        if QualityItemLedgEntry.FIND('-') then begin
                            TempItemLedgEntry1 := QualityItemLedgEntry;
                            TempItemLedgEntry1.INSERT;
                        end
                    end;
                    PAGE.RUNMODAL(PAGE::"Inspection Item Tracking Lines", TempItemLedgEntry1);
                end;
                InspectReceipt2."Qty. Accepted" := 0;
                InspectReceipt2."Qty. Rejected" := 0;
                InspectReceipt2."Qty. Rework" := 0;
                InspectReceipt2."Qty. Accepted Under Deviation" := 0;
                if TempItemLedgEntry1.FIND('-') then
                    repeat
                        if TempItemLedgEntry1.Accept then
                            InspectReceipt2."Qty. Accepted" := InspectReceipt2."Qty. Accepted" + TempItemLedgEntry1.Quantity;
                        if TempItemLedgEntry1.Reject then
                            InspectReceipt2."Qty. Rejected" := InspectReceipt2."Qty. Rejected" + TempItemLedgEntry1.Quantity;
                        if TempItemLedgEntry1.Rework then
                            InspectReceipt2."Qty. Rework" := InspectReceipt2."Qty. Rework" + TempItemLedgEntry1.Quantity;
                        if TempItemLedgEntry1."Accept Under Deviation" then
                            InspectReceipt2."Qty. Accepted Under Deviation" := InspectReceipt2."Qty. Accepted Under Deviation" +
                                                                               TempItemLedgEntry1.Quantity;
                        QualityItemLedgEntry.COPY(TempItemLedgEntry1);
                        QualityItemLedgEntry.MODIFY;
                    until TempItemLedgEntry1.NEXT = 0;
                InspectReceipt2.MODIFY;
                exit(true);
            end else begin
                if InspectReceipt2."Rework Level" = 0 then begin
                    QualityItemLedgEntry.SETRANGE("Document No.", InspectReceipt2."Receipt No.");
                    QualityItemLedgEntry.SETRANGE("Lot No.", InspectReceipt2."Lot No."); //ADSK (For filtering the Reworked Lot Lines)
                    if QualityItemLedgEntry.FIND('-') then
                        repeat
                            if QualityItemLedgEntry.Rework then begin
                                TempItemLedgEntry1 := QualityItemLedgEntry;
                                TempItemLedgEntry1.INSERT;
                            end;
                        until QualityItemLedgEntry.NEXT = 0;
                    PAGE.RUNMODAL(PAGE::"Inspection Item Tracking Lines", TempItemLedgEntry1);
                end else begin
                    if InspectReceipt2."Serial No." = '' then begin
                        QualityItemLedgEntry.SETRANGE("Lot No.", InspectReceipt2."Lot No.");
                        if QualityItemLedgEntry.FIND('-') then begin
                            TempItemLedgEntry1 := QualityItemLedgEntry;
                            TempItemLedgEntry1.INSERT;
                        end;
                    end else begin
                        QualityItemLedgEntry.SETRANGE("Serial No.", InspectReceipt2."Serial No.");
                        if QualityItemLedgEntry.FIND('-') then begin
                            TempItemLedgEntry1 := QualityItemLedgEntry;
                            TempItemLedgEntry1.INSERT;
                        end;
                    end;
                    PAGE.RUNMODAL(PAGE::"Inspection Item Tracking Lines", TempItemLedgEntry1);
                end;
                InspectReceipt2."Qty. to Vendor(Rework)" := 0;
                if TempItemLedgEntry1.FIND('-') then
                    repeat
                        if TempItemLedgEntry1."Sending to Rework" then
                            InspectReceipt2."Qty. to Vendor(Rework)" := InspectReceipt2."Qty. to Vendor(Rework)" + TempItemLedgEntry1.Quantity;
                        QualityItemLedgEntry.COPY(TempItemLedgEntry1);
                        QualityItemLedgEntry.MODIFY;
                    until TempItemLedgEntry1.NEXT = 0;
                InspectReceipt2.MODIFY;
            end;
            exit(true);
        end else
            exit(false);
    end;

    procedure UpdateInspectAcptLevels(InspectRcpt: Record "Inspection Receipt Header");
    var
        InspectRcptLevel: Record "IR Acceptance Levels";
    begin
        InspectRcptLevel.SETRANGE("Inspection Receipt No.", InspectRcpt."No.");
        InspectRcptLevel.MODIFYALL(Status, true);
    end;

    procedure InsertQCItemTrackingLedger(Type: Integer; Subtype: Integer; ID: Code[20]; BatchName: Code[10]; ProdOrderLine: Integer; RefNo: Integer; var InspectReceipt2: Record "Inspection Receipt Header");
    var
        ItemEntryRelation: Record "Item Entry Relation";
        QualityItemLedgEntry: Record "Quality Item Ledger Entry";
    begin
        ItemEntryRelation.SETCURRENTKEY("Source ID", "Source Type");
        ItemEntryRelation.SETRANGE("Source Type", Type);
        ItemEntryRelation.SETRANGE("Source Subtype", Subtype);
        ItemEntryRelation.SETRANGE("Source ID", ID);
        ItemEntryRelation.SETRANGE("Source Batch Name", BatchName);
        ItemEntryRelation.SETRANGE("Source Prod. Order Line", ProdOrderLine);
        ItemEntryRelation.SETRANGE("Source Ref. No.", RefNo);
        ItemEntryRelation.SETRANGE("Lot No.", InspectReceipt2."Lot No.");
        if InspectReceipt2."Rework Level" = 0 then begin
            if ItemEntryRelation.FIND('-') then begin
                repeat
                    if QualityItemLedgEntry.GET(ItemEntryRelation."Item Entry No.") and
                       (QualityItemLedgEntry."Inspection Status" = QualityItemLedgEntry."Inspection Status"::"Under Inspection")
                    then begin
                        if (QualityItemLedgEntry.Accept) or (QualityItemLedgEntry."Accept Under Deviation") then begin
                            QualityLedgerEntry.Quantity := QualityItemLedgEntry."Remaining Quantity";
                            QualityLedgerEntry."Remaining Quantity" := 0;
                            QualityLedgerEntry.Open := false;
                            QualityLedgerEntry."Serial No." := QualityItemLedgEntry."Serial No.";
                            QualityLedgerEntry."Lot No." := QualityItemLedgEntry."Lot No.";
                            QualityLedgerEntry."Item Ledger Entry No." := QualityItemLedgEntry."Entry No.";
                            if QualityItemLedgEntry."Accept Under Deviation" then begin
                                QualityLedgerEntry."Accepted Under Dev. Reason" := InspectReceipt2."Qty. Accepted UD Reason";
                                QualityLedgerEntry."Reason Description" := InspectReceipt2."Reason Description";
                            end;
                            QualityLedgerEntryNo := QualityLedgerEntryNo + 1;
                            QualityLedgerEntry."Entry No." := QualityLedgerEntryNo;
                            QualityLedgerEntry."Entry Type" := QualityLedgerEntry."Entry Type"::Accepted;
                            QualityItemLedgEntry."Quality Ledger Entry No." := QualityLedgerEntry."Entry No.";
                            QualityLedgerEntry.INSERT;
                            QualityItemLedgEntry.DELETE;
                        end;
                        if QualityItemLedgEntry.Reject then begin
                            QualityLedgerEntry.Quantity := QualityItemLedgEntry."Remaining Quantity";
                            QualityLedgerEntry."Remaining Quantity" := 0;
                            QualityLedgerEntry.Open := false;
                            QualityLedgerEntry."Serial No." := QualityItemLedgEntry."Serial No.";
                            QualityLedgerEntry."Lot No." := QualityItemLedgEntry."Lot No.";
                            QualityLedgerEntry."Item Ledger Entry No." := QualityItemLedgEntry."Entry No.";
                            QualityLedgerEntryNo := QualityLedgerEntryNo + 1;
                            QualityLedgerEntry."Entry No." := QualityLedgerEntryNo;
                            QualityLedgerEntry."Entry Type" := QualityLedgerEntry."Entry Type"::Reject;
                            QualityItemLedgEntry."Inspection Status" := QualityItemLedgEntry."Inspection Status"::Rejected;
                            QualityItemLedgEntry."Quality Ledger Entry No." := QualityLedgerEntry."Entry No.";
                            QualityLedgerEntry."Accepted Under Dev. Reason" := '';
                            QualityLedgerEntry."Reason Description" := '';
                            QualityLedgerEntry.INSERT;
                            QualityItemLedgEntry.MODIFY;
                        end;
                        if QualityItemLedgEntry.Rework then begin
                            QualityLedgerEntry.Quantity := QualityItemLedgEntry."Remaining Quantity";
                            QualityLedgerEntry."Remaining Quantity" := QualityItemLedgEntry."Remaining Quantity";
                            QualityLedgerEntry."Item Ledger Entry No." := QualityItemLedgEntry."Entry No.";
                            QualityLedgerEntry.Open := true;
                            QualityLedgerEntryNo := QualityLedgerEntryNo + 1;
                            QualityLedgerEntry."Serial No." := QualityItemLedgEntry."Serial No.";
                            QualityLedgerEntry."Lot No." := QualityItemLedgEntry."Lot No.";
                            QualityLedgerEntry."Entry No." := QualityLedgerEntryNo;
                            QualityLedgerEntry."Entry Type" := QualityLedgerEntry."Entry Type"::Rework;
                            QualityLedgerEntry."Accepted Under Dev. Reason" := '';
                            QualityLedgerEntry."Reason Description" := '';
                            QualityLedgerEntry.INSERT;
                        end;
                    end;
                until ItemEntryRelation.NEXT = 0;
            end;
        end else begin
            if InspectReceipt2."Serial No." = '' then
                QualityItemLedgEntry.SETRANGE("Lot No.", InspectReceipt2."Lot No.")
            else
                QualityItemLedgEntry.SETRANGE("Serial No.", InspectReceipt2."Serial No.");
            if QualityItemLedgEntry.FIND('-') then begin
                if (QualityItemLedgEntry.Accept) or (QualityItemLedgEntry."Accept Under Deviation") then begin
                    QualityLedgerEntry.Quantity := QualityItemLedgEntry."Remaining Quantity";
                    QualityLedgerEntry."Remaining Quantity" := 0;
                    QualityLedgerEntry.Open := false;
                    QualityLedgerEntry."Serial No." := QualityItemLedgEntry."Serial No.";
                    QualityLedgerEntry."Lot No." := QualityItemLedgEntry."Lot No.";
                    QualityLedgerEntry."Item Ledger Entry No." := QualityItemLedgEntry."Entry No.";
                    if QualityItemLedgEntry."Accept Under Deviation" then begin
                        QualityLedgerEntry."Accepted Under Dev. Reason" := InspectReceipt2."Qty. Accepted UD Reason";
                        QualityLedgerEntry."Reason Description" := InspectReceipt2."Reason Description";
                    end;
                    QualityLedgerEntryNo := QualityLedgerEntryNo + 1;
                    QualityLedgerEntry."Entry No." := QualityLedgerEntryNo;
                    QualityLedgerEntry."Entry Type" := QualityLedgerEntry."Entry Type"::Accepted;
                    QualityItemLedgEntry."Quality Ledger Entry No." := QualityLedgerEntry."Entry No.";
                    QualityLedgerEntry.INSERT;
                    QualityItemLedgEntry.DELETE;
                end;
                if QualityItemLedgEntry.Reject then begin
                    QualityLedgerEntry.Quantity := QualityItemLedgEntry."Remaining Quantity";
                    QualityLedgerEntry."Remaining Quantity" := 0;
                    QualityLedgerEntry.Open := false;
                    QualityLedgerEntry."Serial No." := QualityItemLedgEntry."Serial No.";
                    QualityLedgerEntry."Lot No." := QualityItemLedgEntry."Lot No.";
                    QualityLedgerEntry."Item Ledger Entry No." := QualityItemLedgEntry."Entry No.";
                    QualityLedgerEntryNo := QualityLedgerEntryNo + 1;
                    QualityLedgerEntry."Entry No." := QualityLedgerEntryNo;
                    QualityLedgerEntry."Entry Type" := QualityLedgerEntry."Entry Type"::Reject;
                    QualityItemLedgEntry."Inspection Status" := QualityItemLedgEntry."Inspection Status"::Rejected;
                    QualityItemLedgEntry."Quality Ledger Entry No." := QualityLedgerEntry."Entry No.";
                    QualityLedgerEntry."Accepted Under Dev. Reason" := '';
                    QualityLedgerEntry."Reason Description" := '';
                    QualityLedgerEntry.INSERT;
                    QualityItemLedgEntry."Document No." := InspectReceipt2."No.";
                    QualityItemLedgEntry.MODIFY;
                end;
                if QualityItemLedgEntry.Rework then begin
                    QualityLedgerEntry.Quantity := QualityItemLedgEntry."Remaining Quantity";
                    QualityLedgerEntry."Remaining Quantity" := QualityItemLedgEntry."Remaining Quantity";
                    QualityLedgerEntry."Item Ledger Entry No." := QualityItemLedgEntry."Entry No.";
                    QualityLedgerEntry.Open := true;
                    QualityLedgerEntryNo := QualityLedgerEntryNo + 1;
                    QualityLedgerEntry."Serial No." := QualityItemLedgEntry."Serial No.";
                    QualityLedgerEntry."Lot No." := QualityItemLedgEntry."Lot No.";
                    QualityLedgerEntry."Entry No." := QualityLedgerEntryNo;
                    QualityLedgerEntry."Entry Type" := QualityLedgerEntry."Entry Type"::Rework;
                    QualityLedgerEntry."Accepted Under Dev. Reason" := '';
                    QualityLedgerEntry."Reason Description" := '';
                    QualityLedgerEntry.INSERT;
                    QualityItemLedgEntry."Document No." := InspectReceipt2."No.";
                    QualityItemLedgEntry.MODIFY;
                end;
            end;
            if InspectReceipt2."Rework Reference No." <> '0' then
                UpdateParentQualityLedgEntry(InspectReceipt2."Rework Reference No.");
        end;
    end;

    local procedure AddTempRecordToSet(var TempItemLedgEntry: Record "Item Ledger Entry" temporary; SignFactor: Integer);
    var
        TempItemLedgEntry2: Record "Item Ledger Entry" temporary;
    begin
        if SignFactor <> 1 then begin
            TempItemLedgEntry.Quantity *= SignFactor;
            TempItemLedgEntry."Remaining Quantity" *= SignFactor;
            TempItemLedgEntry."Invoiced Quantity" *= SignFactor;
        end;
        TempItemLedgEntry2 := TempItemLedgEntry;
        TempItemLedgEntry.RESET;
        TempItemLedgEntry.SETRANGE("Serial No.", TempItemLedgEntry2."Serial No.");
        TempItemLedgEntry.SETRANGE("Lot No.", TempItemLedgEntry2."Lot No.");
        TempItemLedgEntry.SETRANGE("Warranty Date", TempItemLedgEntry2."Warranty Date");
        TempItemLedgEntry.SETRANGE("Expiration Date", TempItemLedgEntry2."Expiration Date");
        TempItemLedgEntry.SETRANGE("Lot No.", TempItemLedgEntry2."Lot No.");
        if TempItemLedgEntry.FIND('-') then begin
            TempItemLedgEntry.Quantity += TempItemLedgEntry2.Quantity;
            TempItemLedgEntry."Remaining Quantity" += TempItemLedgEntry2."Remaining Quantity";
            TempItemLedgEntry."Invoiced Quantity" += TempItemLedgEntry2."Invoiced Quantity";
            TempItemLedgEntry.MODIFY;
        end else begin
            TempItemLedgEntry.INSERT;
        end;
        TempItemLedgEntry.RESET;
    end;

    local procedure TableSignFactor(TableNo: Integer): Integer;
    begin
        if TableNo in [
          DATABASE::"Sales Line",
          DATABASE::"Sales Shipment Line",
          DATABASE::"Sales Invoice Line",
          DATABASE::"Purch. Cr. Memo Line",
          DATABASE::"Prod. Order Component",
          DATABASE::"Transfer Shipment Line",
          DATABASE::"Return Shipment Line",
          DATABASE::"Planning Component"]
        then
            exit(-1)
        else
            exit(1);
    end;

    procedure CopyQRItemstoReturnOrder(PurchHeader: Record "Purchase Header"; DocumentType: Option Quote,"Order",Invoice,"Credit Memo","Blanket Order","Return Order");
    var
        PurchLine: Record "Purchase Line";
        QualityItemLedgEntry: Record "Quality Item Ledger Entry";
        QualityLedgEntry3: Record "Quality Ledger Entry";
        LineNo: Integer;
    begin
        PurchLine.SETRANGE("Document Type", PurchLine."Document Type"::"Return Order");
        PurchLine.SETRANGE("Document No.", PurchHeader."No.");
        if PurchLine.FIND('+') then
            LineNo := PurchLine."Line No."
        else
            LineNo := 0;
        QualityItemLedgEntry.SETRANGE(Open, true);
        QualityItemLedgEntry.SETRANGE("Inspection Status", QualityItemLedgEntry."Inspection Status"::Rejected);
        if QualityItemLedgEntry.FIND('-') then begin
            repeat
                LineNo := LineNo + 10000;
                QualityLedgEntry3.GET(QualityItemLedgEntry."Quality Ledger Entry No.");
                if QualityLedgEntry3."Vendor No." = PurchHeader."Buy-from Vendor No." then begin
                    PurchLine.INIT;
                    PurchLine."Document Type" := PurchLine."Document Type"::"Return Order";
                    PurchLine."Document No." := PurchHeader."No.";
                    PurchLine."Line No." := LineNo;
                    PurchLine.VALIDATE(Type, PurchLine.Type::Item);
                    PurchLine.VALIDATE("No.", QualityItemLedgEntry."Item No.");
                    PurchLine.VALIDATE("Location Code", QualityItemLedgEntry."Location Code");
                    PurchLine.VALIDATE(PurchLine.Quantity, QualityItemLedgEntry."Remaining Quantity");
                    PurchLine.VALIDATE("Appl.-to Item Entry", QualityItemLedgEntry."Entry No.");
                    PurchLine.INSERT(true);
                end;
            until QualityItemLedgEntry.NEXT = 0;
        end;
    end;

    procedure CopyQRItemstoCreditMemo(PurchHeader: Record "Purchase Header"; DocumentType: Option Quote,"Order",Invoice,"Credit Memo","Blanket Order","Return Order");
    var
        PurchLine: Record "Purchase Line";
        QualityItemLedgEntry: Record "Quality Item Ledger Entry";
        QualityLedgEntry3: Record "Quality Ledger Entry";
        LineNo: Integer;
    begin
        PurchLine.SETRANGE("Document Type", PurchLine."Document Type"::"Credit Memo");
        PurchLine.SETRANGE("Document No.", PurchHeader."No.");
        if PurchLine.FIND('+') then
            LineNo := PurchLine."Line No."
        else
            LineNo := 0;
        QualityItemLedgEntry.SETRANGE(Open, true);
        QualityItemLedgEntry.SETRANGE("Inspection Status", QualityItemLedgEntry."Inspection Status"::Rejected);
        if QualityItemLedgEntry.FIND('-') then begin
            repeat
                LineNo := LineNo + 10000;
                QualityLedgEntry3.GET(QualityItemLedgEntry."Quality Ledger Entry No.");
                if QualityLedgEntry3."Vendor No." = PurchHeader."Buy-from Vendor No." then begin
                    PurchLine.INIT;
                    PurchLine."Document Type" := PurchLine."Document Type"::"Credit Memo";
                    PurchLine."Document No." := PurchHeader."No.";
                    PurchLine."Line No." := LineNo;
                    PurchLine.VALIDATE(Type, PurchLine.Type::Item);
                    PurchLine.VALIDATE("No.", QualityItemLedgEntry."Item No.");
                    PurchLine.VALIDATE("Location Code", QualityItemLedgEntry."Location Code");
                    PurchLine.VALIDATE(PurchLine.Quantity, QualityItemLedgEntry."Remaining Quantity");
                    PurchLine.VALIDATE("Appl.-to Item Entry", QualityItemLedgEntry."Entry No.");
                    PurchLine.INSERT(true);
                end;
            until QualityItemLedgEntry.NEXT = 0;
        end;
    end;

    procedure CheckPostProdOrderOutput(ItemJnlLine: Record "Item Journal Line");
    var
        QualityLedgEntry2: Record "Quality Ledger Entry";
        ProdOrderLine2: Record "Prod. Order Line";
        QtyApplied: Decimal;
        PrevQtyApplied: Decimal;
    begin
        if ProdOrderLine2.GET(ProdOrderLine2.Status::Released, ItemJnlLine."Order No.", ItemJnlLine."Order Line No.") then
            if not ProdOrderLine2."WIP QC Enabled" then
                exit;
        QtyApplied := 0;
        PrevQtyApplied := 0;
        QualityLedgEntry2.SETCURRENTKEY("Order No.", "Order Line No.", "Source Type", "Entry Type", Open);
        QualityLedgEntry2.SETRANGE("Order No.", ItemJnlLine."Order No.");
        QualityLedgEntry2.SETRANGE("Order Line No.", ItemJnlLine."Order Line No.");
        QualityLedgEntry2.SETRANGE("Source Type", QualityLedgEntry2."Source Type"::WIP);
        QualityLedgEntry2.SETFILTER("Entry Type", 'Accepted|Reject');
        QualityLedgEntry2.SETRANGE(Open, true);
        QualityLedgEntry2.CALCSUMS(QualityLedgEntry2."Remaining Quantity");
        ProdOrderLine2.CALCFIELDS("Quantity Accepted", "Quantity Rejected");
        if ItemJnlLine."Output Quantity" > ((ProdOrderLine2."Quantity Accepted" + ProdOrderLine2."Quantity Rejected")
                                           - ProdOrderLine2."Finished Quantity")
        then
            ERROR(Text001);
        if QualityLedgEntry2.FIND('-') then
            repeat
                QtyApplied := QtyApplied + QualityLedgEntry2."Remaining Quantity";
                if QtyApplied <= ItemJnlLine."Output Quantity" then begin
                    QualityLedgEntry2."Remaining Quantity" := 0;
                    QualityLedgEntry2.Open := false;
                    QualityLedgEntry2.MODIFY;
                end else begin
                    QualityLedgEntry2."Remaining Quantity" := QualityLedgEntry2."Remaining Quantity" -
                                                              (ItemJnlLine."Output Quantity" - PrevQtyApplied);
                    QualityLedgEntry2.MODIFY;
                    QtyApplied := ItemJnlLine."Output Quantity";
                end;
                if QtyApplied = ItemJnlLine."Output Quantity" then
                    exit;
                PrevQtyApplied := QtyApplied;
            until QualityLedgEntry2.NEXT = 0;
    end;

    procedure InsertItemCustomerRating(InspectReceipt: Record "Inspection Receipt Header");
    var
        ItemCustomerRating: Record "Customer Rating";
    begin
        if InspectReceipt."Customer No." = '' then
            exit;
        if not ItemCustomerRating.GET(InspectReceipt."Item No.", InspectReceipt."Vendor No.") then begin
            ItemCustomerRating.INIT;
            ItemCustomerRating."Item No." := InspectReceipt."Item No.";
            ItemCustomerRating."Customer No." := InspectReceipt."Customer No.";
            IF NOT ItemCustomerRating.INSERT then
                ItemCustomerRating.Modify();
        end;
    end;

    procedure FillReworkItemJnlLineAndPost(var InspectRcpt: Record "Inspection Receipt Header");
    var
        ItemJnlLine: Record "Item Journal Line";
        ItemJnlPostLine: Codeunit "Item Jnl.-Post Line";
        Vendor: Record Vendor;
        QualityItemLedgEntry: Record "Quality Item Ledger Entry";
        ItemLedgEntry: Record "Item Ledger Entry";
        ItemApplnEntry: Record "Item Application Entry";
        QualityLedgEntry2: Record "Quality Ledger Entry";
        DeliveryChalan: Record "Delivery/Receipt Entry";
        DelryChalanNo: Integer;
        i: Integer;
    begin
        if not CONFIRM(Text002, true) then
            exit;
        with InspectRcpt do begin
            if DeliveryChalan.FIND('+') then
                DelryChalanNo := DeliveryChalan."Entry No."
            else
                DelryChalanNo := 0;
            if "Source Type" = "Source Type"::"In Bound" then begin
                Vendor.GET("Vendor No.");
                Vendor.TESTFIELD(Vendor."Rework Location");
            end;
            if (InspectRcpt."Source Type" = "Source Type"::"In Bound") and (not InspectRcpt."Quality Before Receipt") and
               (InspectRcpt."Qty. to Vendor(Rework)" <> 0)
            then begin
                if InspectRcpt."Rework Level" = 0 then begin
                    ItemJnlLine.SETRANGE(ItemJnlLine."Journal Template Name", 'RECLASS');
                    ItemJnlLine.SETRANGE(ItemJnlLine."Journal Batch Name", 'DEFAULT');
                    if ItemJnlLine.FIND('-') then
                        ItemJnlLine.DELETEALL;
                    ItemJnlLine.RESET;
                    ItemJnlLine.INIT;
                    ItemJnlLine."Journal Template Name" := 'RECLASS';
                    ItemJnlLine."Journal Batch Name" := 'DEFAULT';
                    ItemJnlLine."Posting Date" := WORKDATE;
                    ItemJnlLine."Document Date" := WORKDATE;
                    ItemJnlLine."Document No." := "No.";
                    ItemJnlLine."Line No." := ItemReclassLineNo;
                    ItemJnlLine."Entry Type" := ItemJnlLine."Entry Type"::Transfer;
                    ItemJnlLine.VALIDATE("Item No.", "Item No.");
                    ItemJnlLine.VALIDATE(ItemJnlLine."Unit of Measure Code", InspectRcpt."Unit of Measure Code");
                    ItemJnlLine.VALIDATE(Quantity, "Qty. to Vendor(Rework)");
                    if "Location Code" <> '' then
                        ItemJnlLine.VALIDATE("Location Code", "Location Code");
                    ItemJnlLine.VALIDATE("New Location Code", Vendor."Rework Location");
                    ItemJnlLine.VALIDATE("Applies-to Entry", "Item Ledger Entry No.");
                    ItemJnlLine."Quality Ledger Entry No." := "Item Ledger Entry No.";
                    //NAV2013>>
                    ItemJnlLine."Dimension Set ID" := InspectRcpt."Dimension Set ID";
                    ItemJnlLine."New Dimension Set ID" := InspectRcpt."Dimension Set ID";
                    //NAV2013>>
                    ItemJnlLine.INSERT;
                    //NAV2013>>
                    /*
                    TempJnlLineDim.DELETEALL;
                    TempDocDim.RESET;
                    TempDocDim.SETRANGE("Table ID",DATABASE::"Purchase Line");
                    TempDocDim.SETRANGE("Line No.",InspectRcpt."Purch Line No");
                    TempDocDim.SETRANGE("Document No.",InspectRcpt."Order No.");
                    IF TempDocDim.FIND('-') THEN
                      REPEAT
                        DimMgt.CopyDocDimToJnlLineDim(TempDocDim,TempJnlLineDim);
                      UNTIL TempDocDim.NEXT=0;
                    IF TempJnlLineDim.FIND('-') THEN BEGIN
                      REPEAT
                        TempJnlLineDim."New Dimension Value Code" := TempJnlLineDim."Dimension Value Code";
                        TempJnlLineDim.MODIFY;
                      UNTIL TempJnlLineDim.NEXT = 0;
                      ItemJnlPostLine.RunWithCheck(ItemJnlLine,TempJnlLineDim);
                    END ELSE
                      */

                    //NAV2013<<
                    ItemJnlPostLine.RUN(ItemJnlLine);
                    //NAV2013<<
                    QualityItemLedgEntry.GET("Item Ledger Entry No.");
                    QualityItemLedgEntry."Remaining Quantity" := QualityItemLedgEntry."Remaining Quantity" - "Qty. to Vendor(Rework)";
                    if QualityItemLedgEntry."Remaining Quantity" = 0 then
                        QualityItemLedgEntry.DELETE
                    else
                        QualityItemLedgEntry.MODIFY;
                    ItemApplnEntry.SETRANGE("Transferred-from Entry No.", "Item Ledger Entry No.");
                    if ItemApplnEntry.FIND('+') then;
                    ItemLedgEntry.GET(ItemApplnEntry."Outbound Item Entry No.");
                    QualityItemLedgEntry.TRANSFERFIELDS(ItemLedgEntry);
                    QualityItemLedgEntry."Sent for Rework" := true;
                    QualityItemLedgEntry.Accept := false;
                    QualityItemLedgEntry.INSERT;
                end else begin
                    RemainQty := "Qty. to Vendor(Rework)";
                    QualityItemLedgEntry.SETRANGE("Document No.", "Rework Reference No.");
                    QualityItemLedgEntry.SETRANGE("Inspection Status", QualityItemLedgEntry."Inspection Status"::"Under Inspection");
                    QualityItemLedgEntry.SETRANGE("Sent for Rework", false);
                    if QualityItemLedgEntry.FIND('-') then
                        repeat
                            if RemainQty <= QualityItemLedgEntry."Remaining Quantity" then
                                QtyToApply := RemainQty
                            else
                                QtyToApply := QualityItemLedgEntry."Remaining Quantity";
                            RemainQty := RemainQty - QtyToApply;
                            if QtyToApply <> 0 then begin
                                ItemJnlLine.SETRANGE(ItemJnlLine."Journal Template Name", 'RECLASS');
                                ItemJnlLine.SETRANGE(ItemJnlLine."Journal Batch Name", 'DEFAULT');
                                if ItemJnlLine.FIND('-') then
                                    ItemJnlLine.DELETEALL;
                                ItemJnlLine.RESET;
                                ItemJnlLine.INIT;
                                ItemJnlLine."Journal Template Name" := 'RECLASS';
                                ItemJnlLine."Journal Batch Name" := 'DEFAULT';
                                ItemJnlLine."Posting Date" := WORKDATE;
                                ItemJnlLine."Document Date" := WORKDATE;
                                ItemJnlLine."Document No." := "No.";
                                ItemJnlLine."Line No." := ItemReclassLineNo;
                                ItemJnlLine."Entry Type" := ItemJnlLine."Entry Type"::Transfer;
                                ItemJnlLine.VALIDATE("Item No.", "Item No.");
                                ItemJnlLine.VALIDATE(Quantity, QtyToApply);
                                ItemJnlLine.VALIDATE("Location Code", "Location Code");
                                ItemJnlLine.VALIDATE("New Location Code", Vendor."Rework Location");
                                ItemJnlLine.VALIDATE("Applies-to Entry", QualityItemLedgEntry."Entry No.");
                                ItemJnlLine."Quality Ledger Entry No." := QualityItemLedgEntry."Entry No.";
                                //NAV2013<<
                                ItemJnlLine."Dimension Set ID" := InspectRcpt."Dimension Set ID";
                                ItemJnlLine."New Dimension Set ID" := InspectRcpt."Dimension Set ID";
                                //NAV2013<<
                                ItemJnlLine.INSERT;
                                //NAV2013>>
                                /*
                                TempJnlLineDim.DELETEALL;
                                TempDocDim.RESET;
                                TempDocDim.SETRANGE("Table ID",DATABASE::"Purchase Line");
                                TempDocDim.SETRANGE("Line No.",InspectRcpt."Purch Line No");
                                TempDocDim.SETRANGE("Document No.",InspectRcpt."Order No.");
                                IF TempDocDim.FIND('-') THEN
                                  REPEAT
                                    DimMgt.CopyDocDimToJnlLineDim(TempDocDim,TempJnlLineDim);
                                  UNTIL TempDocDim.NEXT=0;
                                IF TempJnlLineDim.FIND('-') THEN BEGIN
                                  REPEAT
                                    TempJnlLineDim."New Dimension Value Code" := TempJnlLineDim."Dimension Value Code";
                                    TempJnlLineDim.MODIFY;
                                  UNTIL TempJnlLineDim.NEXT = 0;
                                  ItemJnlPostLine.RunWithCheck(ItemJnlLine,TempJnlLineDim);
                                END ELSE
                                  */
                                //NAV2013<<
                                ItemJnlPostLine.RUN(ItemJnlLine);
                                //NAV2013<<
                                QualityItemLedgEntry."Remaining Quantity" := QualityItemLedgEntry."Remaining Quantity" - QtyToApply;
                                if QualityItemLedgEntry."Remaining Quantity" = 0 then
                                    QualityItemLedgEntry.DELETE
                                else
                                    QualityItemLedgEntry.MODIFY;
                                ItemApplnEntry.SETRANGE("Transferred-from Entry No.", QualityItemLedgEntry."Entry No.");
                                if ItemApplnEntry.FIND('+') then;
                                ItemLedgEntry.GET(ItemApplnEntry."Outbound Item Entry No.");
                                QualityItemLedgEntry.TRANSFERFIELDS(ItemLedgEntry);
                                QualityItemLedgEntry."Sent for Rework" := true;
                                QualityItemLedgEntry.Accept := false;
                                QualityItemLedgEntry.INSERT;
                            end;
                            i := i + 1;
                        until QualityItemLedgEntry.NEXT = 0;
                end;
            end;
            if "Qty. to Vendor(Rework)" <> 0 then begin
                DelryChalanNo := DeliveryChalan."Entry No." + 1;
                QualityLedgEntry2.SETRANGE("Document No.", "No.");
                QualityLedgEntry2.SETFILTER("Entry Type", '=%1', QualityLedgEntry2."Entry Type"::Rework);
                QualityLedgEntry2.FIND('-');
                DeliveryChalan.INIT;
                DeliveryChalan.TRANSFERFIELDS(QualityLedgEntry2);
                DeliveryChalan."Entry No." := DelryChalanNo;
                DeliveryChalan.Quantity := "Qty. to Vendor(Rework)";
                DeliveryChalan."Remaining Quantity" := "Qty. to Vendor(Rework)";
                DeliveryChalan."Outbound Item Ledger Entry No." := QualityItemLedgEntry."Entry No.";
                DeliveryChalan.INSERT;
            end;
            if "Qty. to Vendor(Rejected)" <> 0 then begin
                DelryChalanNo := DeliveryChalan."Entry No." + 1;
                QualityLedgEntry2.SETRANGE("Document No.", "No.");
                QualityLedgEntry2.SETFILTER("Entry Type", '=%1', QualityLedgEntry2."Entry Type"::Reject);
                QualityLedgEntry2.FIND('-');
                DeliveryChalan.INIT;
                DeliveryChalan.TRANSFERFIELDS(QualityLedgEntry2);
                DeliveryChalan."Entry No." := DelryChalanNo;
                DeliveryChalan.Quantity := "Qty. to Vendor(Rejected)";
                DeliveryChalan."Remaining Quantity" := 0;
                DeliveryChalan.INSERT;
            end;
            "Qty. sent to Vendor(Rejected)" := "Qty. sent to Vendor(Rejected)" + "Qty. to Vendor(Rejected)";
            "Qty. to Vendor(Rejected)" := 0;
            "Qty. sent to Vendor(Rework)" := "Qty. sent to Vendor(Rework)" + "Qty. to Vendor(Rework)";
            "Qty. to Vendor(Rework)" := 0;
        end;

    end;

    procedure ReceiveReworkAndPost(var InspectRcpt: Record "Inspection Receipt Header");
    var
        ItemJnlLine: Record "Item Journal Line";
        Vendor: Record Vendor;
        ItemLedgEntry: Record "Item Ledger Entry";
        QualityLedgEntry2: Record "Quality Ledger Entry";
        DeliveryChalan2: Record "Delivery/Receipt Entry";
        ItemJnlPostLine: Codeunit "Item Jnl.-Post Line";
        DelryChalanNo: Integer;
        DeliveryChalan3: Record "Delivery/Receipt Entry";
    begin
        if not CONFIRM(Text003, true) then
            exit;

        with InspectRcpt do begin
            if DeliveryChalan.FIND('+') then
                DelryChalanNo := DeliveryChalan."Entry No." + 1
            else
                DelryChalanNo := 1;
            TESTFIELD("Qty. to Receive(Rework)");
            RemainQty := "Qty. to Receive(Rework)";
            DeliveryChalan.RESET;
            if DeliveryChalan.GET(InspectRcpt."Rework Reference Document No.") then begin
                DeliveryChalan2.INIT;
                DeliveryChalan2.TRANSFERFIELDS(DeliveryChalan);
                DeliveryChalan2."Entry No." := DelryChalanNo;
                DeliveryChalan2."Applies-to Entry" := InspectRcpt."Rework Reference Document No.";
                DeliveryChalan2."Posting Date" := WORKDATE;
                DeliveryChalan2."Document Type" := DeliveryChalan2."Document Type"::"In Bound";
                DeliveryChalan2.Quantity := RemainQty;
                DeliveryChalan2."Remaining Quantity" := 0;
                DeliveryChalan2.Open := false;
                DeliveryChalan2.Positive := true;
                DeliveryChalan2.INSERT;
                if RemainQty > 0 then begin
                    if RemainQty < DeliveryChalan."Remaining Quantity" then begin
                        DeliveryChalan."Remaining Quantity" := DeliveryChalan."Remaining Quantity" - RemainQty;
                        RemainQty := 0
                    end else begin
                        RemainQty := RemainQty - DeliveryChalan."Remaining Quantity";
                        DeliveryChalan."Remaining Quantity" := 0;
                        DeliveryChalan.Open := false;
                    end;
                    DeliveryChalan.MODIFY;
                end;
                if ("Source Type" = "Source Type"::"In Bound") and (not "Quality Before Receipt") then
                    ReceiptRework(InspectRcpt);
                if DeliveryChalan.FIND('+') then
                    InspectRcpt."DC Outbound Ledger Entry." := DeliveryChalan."outbound Item Ledger Entry No.";
                InspectRcpt.MODIFY;
                InspectDataSheets.CreateReworkInspectDataSheets(InspectRcpt);
                "Qty. Received(Rework)" := "Qty. Received(Rework)" + "Qty. to Receive(Rework)";
                "Qty. to Receive(Rework)" := 0;
            end;
        end;
    end;

    procedure ReceiptRework(InspectRcpt: Record "Inspection Receipt Header");
    var
        ItemLedgEntry: Record "Item Ledger Entry";
        QualityItemLedgEntry2: Record "Quality Item Ledger Entry";
        DeliveryChalan3: Record "Delivery/Receipt Entry";
        DeliveryChalan: Record "Delivery/Receipt Entry";
    begin
        RemainQty := InspectRcpt."Qty. to Receive(Rework)";
        if DeliveryChalan3.GET(InspectRcpt."Rework Reference Document No.") then
            if QualityItemLedgEntry.GET(DeliveryChalan3."Outbound Item Ledger Entry No.") then begin
                if RemainQty <= QualityItemLedgEntry."Remaining Quantity" then
                    QtyToApply := RemainQty
                else
                    QtyToApply := QualityItemLedgEntry."Remaining Quantity";
                RemainQty := RemainQty - QtyToApply;
                if QtyToApply <> 0 then begin
                    ItemJnlLine.SETRANGE(ItemJnlLine."Journal Template Name", 'RECLASS');
                    ItemJnlLine.SETRANGE(ItemJnlLine."Journal Batch Name", 'DEFAULT');
                    if ItemJnlLine.FIND('-') then
                        ItemJnlLine.DELETEALL;
                    ItemJnlLine.RESET;
                    ItemJnlLine.INIT;
                    ItemJnlLine."Journal Template Name" := 'RECLASS';
                    ItemJnlLine."Journal Batch Name" := 'DEFAULT';
                    ItemJnlLine."Posting Date" := WORKDATE;
                    ItemJnlLine."Document Date" := WORKDATE;
                    ItemJnlLine."Document No." := InspectRcpt."No.";
                    ItemJnlLine."Line No." := 10000;
                    ItemJnlLine."Entry Type" := ItemJnlLine."Entry Type"::Transfer;
                    ItemJnlLine.VALIDATE("Item No.", InspectRcpt."Item No.");
                    ItemJnlLine.VALIDATE(Quantity, QtyToApply);
                    if DeliveryChalan3."New Location Code" <> '' then
                        ItemJnlLine.VALIDATE("Location Code", DeliveryChalan3."New Location Code");
                    if DeliveryChalan3."Location Code" <> '' then
                        ItemJnlLine.VALIDATE("New Location Code", DeliveryChalan3."Location Code");
                    ItemJnlLine.VALIDATE("Applies-to Entry", QualityItemLedgEntry."Entry No.");
                    ItemJnlLine."Quality Ledger Entry No." := QualityItemLedgEntry."Entry No.";
                    ItemJnlLine."External Document No." := InspectRcpt."External Document No.";
                    //NAV2013>>
                    ItemJnlLine."Dimension Set ID" := InspectRcpt."Dimension Set ID";
                    ItemJnlLine."New Dimension Set ID" := InspectRcpt."Dimension Set ID";
                    //NAV2013>>
                    ItemJnlLine.INSERT;

                    //NAV2013>>
                    /*
                    TempJnlLineDim.DELETEALL;

                    TempDocDim.RESET;
                    TempDocDim.SETRANGE("Table ID",DATABASE::"Purchase Line");
                    TempDocDim.SETRANGE("Line No.",InspectRcpt."Purch Line No");
                    TempDocDim.SETRANGE("Document No.",InspectRcpt."Order No.");
                    IF TempDocDim.FIND('-') THEN
                      REPEAT
                        DimMgt.CopyDocDimToJnlLineDim(TempDocDim,TempJnlLineDim);
                      UNTIL TempDocDim.NEXT=0;
                    IF TempJnlLineDim.FIND('-') THEN BEGIN
                      REPEAT
                        TempJnlLineDim."New Dimension Value Code" := TempJnlLineDim."Dimension Value Code";
                        TempJnlLineDim.MODIFY;
                      UNTIL TempJnlLineDim.NEXT = 0;
                      ItemJnlPostLine.RunWithCheck(ItemJnlLine,TempJnlLineDim);
                    END ELSE
                      CODEUNIT.RUN(CODEUNIT::"Item Jnl.-Post",ItemJnlLine);
                    *///NAV2013<<


                    ItemJnlPostLine.RUN(ItemJnlLine); //NAV2013<<
                    ItemApplnEntry.SETRANGE("Transferred-from Entry No.", QualityItemLedgEntry."Entry No.");
                    if ItemApplnEntry.FIND('+') then;
                    ItemLedgEntry.GET(ItemApplnEntry."Outbound Item Entry No.");
                    QualityItemLedgEntry2.TRANSFERFIELDS(ItemLedgEntry);
                    QualityItemLedgEntry2."Sent for Rework" := false;
                    QualityItemLedgEntry2.Accept := false;//Aadya
                    QualityItemLedgEntry2.INSERT;
                    if DeliveryChalan.FIND('+') then begin
                        DeliveryChalan."Outbound Item Ledger Entry No." := ItemApplnEntry."Outbound Item Entry No.";
                        DeliveryChalan.MODIFY;
                    end;
                    QualityItemLedgEntry."Remaining Quantity" := QualityItemLedgEntry."Remaining Quantity" - QtyToApply;
                    if QualityItemLedgEntry."Remaining Quantity" = 0 then
                        QualityItemLedgEntry.DELETE
                    else
                        QualityItemLedgEntry.MODIFY;
                end;
            end;

    end;

    procedure ItemReclassLineNo(): Integer;
    var
        ItemJnlLine2: Record "Item Journal Line";
    begin
        ItemJnlLine2.SETRANGE(ItemJnlLine2."Journal Template Name", 'RECLASS');
        ItemJnlLine2.SETRANGE(ItemJnlLine2."Journal Batch Name", 'DEFAULT');
        if ItemJnlLine2.FIND('+') then
            exit(ItemJnlLine2."Line No." + 10000)
        else
            exit(10000);
    end;

    procedure UpdateSentBackToVendor(var InspectRcptHeader: Record "Inspection Receipt Header");
    var
        QualityItemLedgerEntry: Record "Quality Item Ledger Entry";
        ItemLedgEntry: Record "Item Ledger Entry";
        Vend: Record Vendor;
        QualityLedgEntry2: Record "Quality Ledger Entry";
        DeliveryChalan: Record "Delivery/Receipt Entry";
        DelryChalanNo: Integer;
        idx: Integer;
    begin
        if not CONFIRM(Text002, true) then
            exit;
        with InspectRcptHeader do begin
            if DeliveryChalan.FIND('+') then
                DelryChalanNo := DeliveryChalan."Entry No."
            else
                DelryChalanNo := 0;
            if InspectRcptHeader."Rework Level" = 0 then
                QualityItemLedgerEntry.SETRANGE("Document No.", "Receipt No.")
            else
                QualityItemLedgerEntry.SETRANGE("Document No.", InspectRcptHeader."No.");
            QualityItemLedgerEntry.SETRANGE("Sending to Rework", true);
            if QualityItemLedgerEntry.FIND('-') then
                repeat
                    if Vend.GET(InspectRcptHeader."Vendor No.") then begin
                        Vend.TESTFIELD(Vend."Rework Location");
                        QualityItemLedgerEntry."Location Code" := Vend."Rework Location"; //NAV2013<<
                    end;
                    QualityItemLedgerEntry."Sending to Rework" := false;
                    QualityItemLedgerEntry.Rework := false;
                    QualityItemLedgerEntry."Sent for Rework" := true;
                    QualityItemLedgerEntry.MODIFY;
                    if "Qty. to Vendor(Rework)" <> 0 then begin
                        QualityLedgEntry2.SETRANGE("Item Ledger Entry No.", QualityItemLedgerEntry."Entry No.");
                        if QualityLedgEntry2.FIND('-') then begin
                            DelryChalanNo := DeliveryChalan."Entry No." + 1;
                            DeliveryChalan.INIT;
                            DeliveryChalan.TRANSFERFIELDS(QualityLedgEntry2);
                            DeliveryChalan."Document No." := InspectRcptHeader."No.";
                            DeliveryChalan.Open := true;
                            DeliveryChalan."Entry No." := DelryChalanNo;
                            DelryChalanNo := DelryChalanNo + 1;
                            DeliveryChalan.Quantity := QualityLedgEntry2.Quantity;
                            DeliveryChalan."Remaining Quantity" := QualityLedgEntry2.Quantity;
                            DeliveryChalan."Outbound Item Ledger Entry No." := QualityItemLedgerEntry."Entry No.";
                            DeliveryChalan.INSERT;
                        end;
                    end;
                    if "Qty. to Vendor(Rejected)" <> 0 then begin
                        DelryChalanNo := DeliveryChalan."Entry No." + 1;
                        QualityLedgEntry2.SETRANGE("Document No.", "No.");
                        QualityLedgEntry2.SETFILTER("Entry Type", '=%1', QualityLedgEntry2."Entry Type"::Reject);
                        QualityLedgEntry2.FIND('-');
                        DeliveryChalan.INIT;
                        DeliveryChalan.TRANSFERFIELDS(QualityLedgEntry2);
                        DeliveryChalan."Entry No." := DelryChalanNo;
                        DeliveryChalan.Quantity := "Qty. to Vendor(Rejected)";
                        DeliveryChalan."Remaining Quantity" := 0;
                        DeliveryChalan.INSERT;
                    end;
                until QualityItemLedgerEntry.NEXT = 0;
            "Qty. sent to Vendor(Rework)" := "Qty. sent to Vendor(Rework)" + "Qty. to Vendor(Rework)";
            "Qty. to Vendor(Rework)" := 0;
            MESSAGE(Text004);
        end;
    end;

    procedure UpdateReceiveRework(var InspectRcptHeader: Record "Inspection Receipt Header");
    var
        QualityItemLedgerEntry: Record "Quality Item Ledger Entry";
        ItemLedgEntry: Record "Item Ledger Entry";
        Vend: Record Vendor;
        QualityLedgEntry2: Record "Quality Ledger Entry";
        DeliveryChalan: Record "Delivery/Receipt Entry";
        DeliveryChalan2: Record "Delivery/Receipt Entry";
        DelryChalanNo: Integer;
    begin
        if not CONFIRM(Text003, true) then
            exit;
        with InspectRcptHeader do begin
            TESTFIELD("Qty. to Receive(Rework)");
            RemainQty := "Qty. to Receive(Rework)";
            if DeliveryChalan.FIND('+') then
                DelryChalanNo := DeliveryChalan."Entry No." + 1
            else
                DelryChalanNo := 1;
            if DeliveryChalan.GET("Rework Reference Document No.") then begin
                if QualityItemLedgerEntry.GET(DeliveryChalan."Item Ledger Entry No.") then begin
                    if Vend.GET("Vendor No.") then
                        QualityItemLedgerEntry."Location Code" := "Location Code";
                    QualityItemLedgerEntry."Sent for Rework" := false;
                    QualityItemLedgerEntry.Accept := true;
                    QualityItemLedgerEntry.MODIFY;
                end;
                DeliveryChalan2.INIT;
                DeliveryChalan2.TRANSFERFIELDS(DeliveryChalan);
                DeliveryChalan2."Entry No." := DelryChalanNo;
                DeliveryChalan2."Applies-to Entry" := "Rework Reference Document No.";
                DeliveryChalan2."Posting Date" := WORKDATE;
                DeliveryChalan2."Document Type" := DeliveryChalan2."Document Type"::"In Bound";
                DeliveryChalan2.Quantity := RemainQty;
                DeliveryChalan2."Remaining Quantity" := 0;
                DeliveryChalan2.Open := false;
                DeliveryChalan2.Positive := true;
                DeliveryChalan2.INSERT;
                if RemainQty > 0 then begin
                    if RemainQty < DeliveryChalan."Remaining Quantity" then begin
                        DeliveryChalan."Remaining Quantity" := DeliveryChalan."Remaining Quantity" - RemainQty;
                        RemainQty := 0
                    end else begin
                        RemainQty := RemainQty - DeliveryChalan."Remaining Quantity";
                        DeliveryChalan."Remaining Quantity" := 0;
                        DeliveryChalan.Open := false;
                    end;
                    DeliveryChalan.MODIFY;
                end;
                if ("Source Type" = "Source Type"::"In Bound") and (not "Quality Before Receipt") then
                    InspectDataSheets.CreateReworkInspectDataSheets(InspectRcptHeader);
                "Qty. Received(Rework)" := "Qty. Received(Rework)" + "Qty. to Receive(Rework)";
                "Qty. to Receive(Rework)" := 0;
            end;
            MESSAGE(Text005);
        end;
    end;

    procedure "--SROQC1.0--"();
    begin
    end;

    procedure InsertQCItemTrackingLedgerRO(Type: Integer; Subtype: Integer; ID: Code[20]; BatchName: Code[10]; ProdOrderLine: Integer; RefNo: Integer; var InspectReceipt2: Record "Inspection Receipt Header");
    var
        ItemEntryRelation: Record "Item Entry Relation";
        QualityItemLedgEntry: Record "Quality Item Ledger Entry";
    begin
        ItemEntryRelation.SETCURRENTKEY("Source ID", "Source Type");
        ItemEntryRelation.SETRANGE("Source Type", Type);
        ItemEntryRelation.SETRANGE("Source Subtype", Subtype);
        ItemEntryRelation.SETRANGE("Source ID", ID);
        ItemEntryRelation.SETRANGE("Source Batch Name", BatchName);
        ItemEntryRelation.SETRANGE("Source Prod. Order Line", ProdOrderLine);
        ItemEntryRelation.SETRANGE("Source Ref. No.", RefNo);
        ItemEntryRelation.SETRANGE("Lot No.", InspectReceipt2."Lot No.");
        if InspectReceipt2."Rework Level" = 0 then begin
            if ItemEntryRelation.FIND('-') then begin
                repeat
                    if QualityItemLedgEntry.GET(ItemEntryRelation."Item Entry No.") and
                      (QualityItemLedgEntry."Inspection Status" = QualityItemLedgEntry."Inspection Status"::"Under Inspection") then begin
                        if (QualityItemLedgEntry.Accept) or (QualityItemLedgEntry."Accept Under Deviation") then begin
                            QualityLedgerEntry.Quantity := QualityItemLedgEntry."Remaining Quantity";
                            QualityLedgerEntry."Remaining Quantity" := 0;
                            QualityLedgerEntry.Open := false;
                            QualityLedgerEntry."Serial No." := QualityItemLedgEntry."Serial No.";
                            QualityLedgerEntry."Lot No." := QualityItemLedgEntry."Lot No.";
                            QualityLedgerEntry."Item Ledger Entry No." := QualityItemLedgEntry."Entry No.";
                            if QualityItemLedgEntry."Accept Under Deviation" then begin
                                QualityLedgerEntry."Accepted Under Dev. Reason" := InspectReceipt2."Qty. Accepted UD Reason";
                                QualityLedgerEntry."Reason Description" := InspectReceipt2."Reason Description";
                            end;
                            QualityLedgerEntryNo := QualityLedgerEntryNo + 1;
                            QualityLedgerEntry."Entry No." := QualityLedgerEntryNo;
                            QualityLedgerEntry."Entry Type" := QualityLedgerEntry."Entry Type"::Accepted;
                            QualityItemLedgEntry."Quality Ledger Entry No." := QualityLedgerEntry."Entry No.";
                            QualityLedgerEntry.INSERT;
                            QualityItemLedgEntry.DELETE;
                        end;
                        if QualityItemLedgEntry.Reject then begin
                            QualityLedgerEntry.Quantity := QualityItemLedgEntry."Remaining Quantity";
                            QualityLedgerEntry."Remaining Quantity" := 0;
                            QualityLedgerEntry.Open := false;
                            QualityLedgerEntry."Serial No." := QualityItemLedgEntry."Serial No.";
                            QualityLedgerEntry."Lot No." := QualityItemLedgEntry."Lot No.";
                            QualityLedgerEntry."Item Ledger Entry No." := QualityItemLedgEntry."Entry No.";
                            QualityLedgerEntryNo := QualityLedgerEntryNo + 1;
                            QualityLedgerEntry."Entry No." := QualityLedgerEntryNo;
                            QualityLedgerEntry."Entry Type" := QualityLedgerEntry."Entry Type"::Reject;
                            QualityItemLedgEntry."Inspection Status" := QualityItemLedgEntry."Inspection Status"::Rejected;
                            QualityItemLedgEntry."Quality Ledger Entry No." := QualityLedgerEntry."Entry No.";
                            QualityLedgerEntry."Accepted Under Dev. Reason" := '';
                            QualityLedgerEntry."Reason Description" := '';
                            QualityLedgerEntry.INSERT;
                            QualityItemLedgEntry.MODIFY;
                        end;
                        if QualityItemLedgEntry.Rework then begin
                            QualityLedgerEntry.Quantity := QualityItemLedgEntry."Remaining Quantity";
                            QualityLedgerEntry."Remaining Quantity" := QualityItemLedgEntry."Remaining Quantity";
                            QualityLedgerEntry."Item Ledger Entry No." := QualityItemLedgEntry."Entry No.";
                            QualityLedgerEntry.Open := true;
                            QualityLedgerEntryNo := QualityLedgerEntryNo + 1;
                            QualityLedgerEntry."Serial No." := QualityItemLedgEntry."Serial No.";
                            QualityLedgerEntry."Lot No." := QualityItemLedgEntry."Lot No.";
                            QualityLedgerEntry."Entry No." := QualityLedgerEntryNo;
                            QualityLedgerEntry."Entry Type" := QualityLedgerEntry."Entry Type"::Rework;
                            QualityLedgerEntry."Accepted Under Dev. Reason" := '';
                            QualityLedgerEntry."Reason Description" := '';
                            QualityLedgerEntry.INSERT;
                        end;
                    end;
                until ItemEntryRelation.NEXT = 0;
            end;
        end;
    end;

    procedure CallPostedItemTrackingFormRO(Type: Integer; Subtype: Integer; ID: Code[20]; BatchName: Code[10]; ProdOrderLine: Integer; RefNo: Integer; var InspectReceipt2: Record "Inspection Receipt Header") OK: Boolean;
    var
        ItemEntryRelation: Record "Item Entry Relation";
        QualityItemLedgEntry: Record "Quality Item Ledger Entry";
        TempItemLedgEntry1: Record "Quality Item Ledger Entry" temporary;
        SignFactor: Integer;
    begin
        ItemEntryRelation.SETCURRENTKEY("Source ID", "Source Type");
        ItemEntryRelation.SETRANGE("Source Type", Type);
        ItemEntryRelation.SETRANGE("Source Subtype", Subtype);
        ItemEntryRelation.SETRANGE("Source ID", ID);
        ItemEntryRelation.SETRANGE("Source Batch Name", BatchName);
        ItemEntryRelation.SETRANGE("Source Prod. Order Line", ProdOrderLine);
        ItemEntryRelation.SETRANGE("Source Ref. No.", RefNo);
        ItemEntryRelation.SETRANGE("Lot No.", InspectReceipt2."Lot No.");
        TempItemLedgEntry1.DELETEALL;
        if ItemEntryRelation.FIND('-') then begin
            SignFactor := TableSignFactor(Type);
            if InspectReceipt2.Status = InspectReceipt2.Status::"False" then begin
                if InspectReceipt2."Rework Level" = 0 then begin
                    repeat
                        if QualityItemLedgEntry.GET(ItemEntryRelation."Item Entry No.") then begin
                            if (QualityItemLedgEntry."Inspection Status" = QualityItemLedgEntry."Inspection Status"::"Under Inspection") then begin
                                TempItemLedgEntry1 := QualityItemLedgEntry;
                                TempItemLedgEntry1.INSERT;
                            end;
                        end;
                    until ItemEntryRelation.NEXT = 0;
                    PAGE.RUNMODAL(PAGE::"Inspection Item Tracking Lines", TempItemLedgEntry1)
                end else begin
                    if InspectReceipt2."Serial No." = '' then begin
                        QualityItemLedgEntry.SETRANGE("Lot No.", InspectReceipt2."Lot No.");
                        if QualityItemLedgEntry.FIND('-') then begin
                            TempItemLedgEntry1 := QualityItemLedgEntry;
                            TempItemLedgEntry1.INSERT;
                        end;
                    end
                    else begin
                        QualityItemLedgEntry.SETRANGE("Serial No.", InspectReceipt2."Serial No.");
                        if QualityItemLedgEntry.FIND('-') then begin
                            TempItemLedgEntry1 := QualityItemLedgEntry;
                            TempItemLedgEntry1.INSERT;
                        end
                    end;
                    PAGE.RUNMODAL(PAGE::"Inspection Item Tracking Lines", TempItemLedgEntry1);
                end;
                InspectReceipt2."Qty. Accepted" := 0;
                InspectReceipt2."Qty. Rejected" := 0;
                InspectReceipt2."Qty. Rework" := 0;
                InspectReceipt2."Qty. Accepted Under Deviation" := 0;
                if TempItemLedgEntry1.FIND('-') then
                    repeat
                        if TempItemLedgEntry1.Accept then
                            InspectReceipt2."Qty. Accepted" := InspectReceipt2."Qty. Accepted" + TempItemLedgEntry1.Quantity;
                        if TempItemLedgEntry1.Reject then
                            InspectReceipt2."Qty. Rejected" := InspectReceipt2."Qty. Rejected" + TempItemLedgEntry1.Quantity;
                        if TempItemLedgEntry1.Rework then
                            InspectReceipt2."Qty. Rework" := InspectReceipt2."Qty. Rework" + TempItemLedgEntry1.Quantity;
                        if TempItemLedgEntry1."Accept Under Deviation" then
                            InspectReceipt2."Qty. Accepted Under Deviation" := InspectReceipt2."Qty. Accepted Under Deviation" +
                                                                               TempItemLedgEntry1.Quantity;
                        QualityItemLedgEntry.COPY(TempItemLedgEntry1);
                        QualityItemLedgEntry.MODIFY;
                    until TempItemLedgEntry1.NEXT = 0;
                InspectReceipt2.MODIFY;
                exit(true);
            end else begin
                if InspectReceipt2."Rework Level" = 0 then begin
                    QualityItemLedgEntry.SETRANGE("Document No.", InspectReceipt2."Receipt No.");
                    if QualityItemLedgEntry.FIND('-') then
                        repeat
                            if QualityItemLedgEntry.Rework then begin
                                TempItemLedgEntry1 := QualityItemLedgEntry;
                                TempItemLedgEntry1.INSERT;
                            end;
                        until QualityItemLedgEntry.NEXT = 0;
                    PAGE.RUNMODAL(PAGE::"Inspection Item Tracking Lines", TempItemLedgEntry1);
                end;
            end;
            exit(true);
        end else
            exit(false);
    end;

    procedure "--HOQC1.0--"();
    begin
    end;

    procedure UpdateQILE(var InspectionReceiptHeader: Record "Inspection Receipt Header");
    var
        InspectRcptLevel: Record "IR Acceptance Levels";
    begin
        //InspectReceiptCheckLine.RunCheck(Rec);


        QualityLedgerEntry.RESET;
        QualityLedgerEntry.LOCKTABLE;
        if QualityLedgerEntry.FIND('+') then
            QualityLedgerEntryNo := QualityLedgerEntry."Entry No."
        else
            QualityLedgerEntryNo := 0;
        InitQLE(InspectionReceiptHeader);

        InsertQLE(InspectionReceiptHeader);
        COMMIT;
        //UpdateInspectAcptLevels(InspectionReceiptHeader);
        InspectRcptLevel.RESET;
        InspectRcptLevel.SETRANGE("Inspection Receipt No.", InspectionReceiptHeader."No.");
        InspectRcptLevel.MODIFYALL(Status, true);

        InspectionReceiptHeader."Posted By" := USERID;
        InspectionReceiptHeader."Posted Date" := TODAY;
        InspectionReceiptHeader."Posted Time" := TIME;
        InspectionReceiptHeader.Status := InspectionReceiptHeader.Status::"True";
        //InspectionReceiptHeader."IR Posted By":=USERID;-CAL
        InspectionReceiptHeader.MODIFY;
    end;

    procedure InitQLE(var InspectReceipt: Record "Inspection Receipt Header");
    begin
        QualityLedgerEntry.INIT;
        QualityLedgerEntry."Sub Assembly Code" := InspectReceipt."Sub Assembly Code";
        QualityLedgerEntry."Posting Date" := InspectReceipt."Posting Date";

        //SROQC1.0 >>
        QualityLedgerEntry."Source No." := InspectReceipt."Receipt No.";
        QualityLedgerEntry."Source Type" := InspectReceipt."Source Type";
        QualityLedgerEntry."Unit of Measure Code" := InspectReceipt."Unit of Measure Code";
        if InspectReceipt."Source Type" = InspectReceipt."Source Type"::"Out Bound" then begin
            if InspectReceipt."Sales Return Order No." <> '' then begin
                QualityLedgerEntry."Sales Line No" := InspectReceipt."Sales Return Order Line No";
                QualityLedgerEntry."Order No." := InspectReceipt."Sales Return Order No.";
                QualityLedgerEntry."Posted Return Order No" := InspectReceipt."Posted Sales Return Order  No.";
            end else begin
                QualityLedgerEntry."Order No." := InspectReceipt."Order No.";
                QualityLedgerEntry."Order Line No." := InspectReceipt."Sales Line No";
            end;
            //SROQC1.0 <<

        end else begin
            QualityLedgerEntry."Order No." := InspectReceipt."Prod. Order No.";
            QualityLedgerEntry."Order Line No." := InspectReceipt."Prod. Order Line";
        end;

        QualityLedgerEntry."Document No." := InspectReceipt."No.";
        QualityLedgerEntry."Location Code" := InspectReceipt."Location Code";
        QualityLedgerEntry."New Location Code" := InspectReceipt."New Location Code";
        QualityLedgerEntry."Lot No." := InspectReceipt."Lot No.";
        QualityLedgerEntry."Item Ledger Entry No." := InspectReceipt."Item Ledger Entry No.";
        QualityLedgerEntry."Vendor No." := InspectReceipt."Vendor No.";
        QualityLedgerEntry."Rework Level" := InspectReceipt."Rework Level";
        QualityLedgerEntry."Rework Reference No." := InspectReceipt."Rework Reference No.";
        QualityLedgerEntry."Unit of Measure Code" := InspectReceipt."Unit of Measure Code";
        QualityLedgerEntry."Qty. per Unit of Measure" := InspectReceipt."Qty. per Unit of Measure";
    end;

    procedure InsertQLE(var InspectReceipt: Record "Inspection Receipt Header");
    begin
        if InspectReceipt."Qty. Accepted" <> 0 then begin
            if InspectReceipt."Rework Level" = 0 then
                QualityLedgerEntry."In bound Item Ledger Entry No." := InspectReceipt."Item Ledger Entry No."
            else
                QualityLedgerEntry."Out bound Item Ledg. Entry No." := InspectReceipt."DC Outbound Ledger Entry.";
            QualityLedgerEntryNo := QualityLedgerEntryNo + 1;
            QualityLedgerEntry."Entry No." := QualityLedgerEntryNo;
            QualityLedgerEntry."Entry Type" := QualityLedgerEntry."Entry Type"::Accepted;
            QualityLedgerEntry."Operation No." := InspectReceipt."Operation No.";
            QualityLedgerEntry.INSERT;
        end;
        if InspectReceipt."Qty. Rejected" <> 0 then begin
            if InspectReceipt."Rework Level" = 0 then
                QualityLedgerEntry."Out bound Item Ledg. Entry No." := InspectReceipt."Item Ledger Entry No."
            else
                QualityLedgerEntry."Out bound Item Ledg. Entry No." := InspectReceipt."DC Outbound Ledger Entry.";
            QualityLedgerEntryNo := QualityLedgerEntryNo + 1;
            QualityLedgerEntry."Entry No." := QualityLedgerEntryNo;
            QualityLedgerEntry."Entry Type" := QualityLedgerEntry."Entry Type"::Reject;
            QualityLedgerEntry.Quantity := InspectReceipt."Qty. Rejected";
            QualityLedgerEntry."Remaining Quantity" := InspectReceipt."Qty. Rejected";
            QualityLedgerEntry."Operation No." := InspectReceipt."Operation No.";
            QualityLedgerEntry.INSERT;
        end;
        if InspectReceipt."Qty. Accepted Under Deviation" <> 0 then begin
            if InspectReceipt."Rework Level" = 0 then
                QualityLedgerEntry."Out bound Item Ledg. Entry No." := InspectReceipt."Item Ledger Entry No."
            else
                QualityLedgerEntry."Out bound Item Ledg. Entry No." := InspectReceipt."DC Outbound Ledger Entry.";
            QualityLedgerEntryNo := QualityLedgerEntryNo + 1;
            QualityLedgerEntry."Entry No." := QualityLedgerEntryNo;
            QualityLedgerEntry."Entry Type" := QualityLedgerEntry."Entry Type"::Accepted;
            QualityLedgerEntry.Quantity := InspectReceipt."Qty. Accepted Under Deviation";
            QualityLedgerEntry."Remaining Quantity" := InspectReceipt."Qty. Accepted Under Deviation";
            QualityLedgerEntry."Accepted Under Dev. Reason" := InspectReceipt."Qty. Accepted UD Reason";
            QualityLedgerEntry."Reason Description" := InspectReceipt."Reason Description";
            QualityLedgerEntry."Operation No." := InspectReceipt."Operation No.";
            QualityLedgerEntry.INSERT;
        end;
        QualityLedgerEntry."In bound Item Ledger Entry No." := InspectReceipt."Item Ledger Entry No.";
        QualityLedgerEntry."Item Ledger Entry No." := InspectReceipt."Item Ledger Entry No.";
        UpdateParentIR(InspectReceipt);
        if InspectReceipt."Qty. Rework" <> 0 then begin
            QualityLedgerEntryNo := QualityLedgerEntryNo + 1;
            QualityLedgerEntry."Entry No." := QualityLedgerEntryNo;
            QualityLedgerEntry."Entry Type" := QualityLedgerEntry."Entry Type"::Rework;
            QualityLedgerEntry.Open := true;
            QualityLedgerEntry.Quantity := InspectReceipt."Qty. Rework";
            QualityLedgerEntry."Remaining Quantity" := InspectReceipt."Qty. Rework";
            QualityLedgerEntry."Accepted Under Dev. Reason" := '';
            QualityLedgerEntry."Reason Description" := '';
            QualityLedgerEntry."Operation No." := InspectReceipt."Operation No.";
            QualityLedgerEntry.INSERT;
        end;
    end;

    procedure UpdateParentIR(InspectReceipt: Record "Inspection Receipt Header");
    var
        ParentInspectionReceipt: Record "Inspection Receipt Header";
        QualityLedgEntry2: Record "Quality Ledger Entry";
        ProdOrderInspectComp: Record "Rework Component";
        ProdOrderInspectRtng: Record "Rework Routing Line";
    begin
        if ParentInspectionReceipt.GET(InspectReceipt."Rework Reference No.") then begin
            ParentInspectionReceipt."Rework Completed" := true;
            ParentInspectionReceipt.MODIFY;
            if InspectReceipt."In Process" then begin

                ProdOrderInspectComp.SETRANGE(Status, ProdOrderInspectComp.Status::Released);
                ProdOrderInspectComp.SETRANGE("Prod. Order No.", InspectReceipt."Prod. Order No.");
                ProdOrderInspectComp.SETRANGE("Prod. Order Line No.", InspectReceipt."Prod. Order Line");
                ProdOrderInspectComp.SETRANGE("Inspection Receipt No.", InspectReceipt."Rework Reference No.");
                ProdOrderInspectComp.MODIFYALL("Rework Completed", true);

                ProdOrderInspectRtng.SETRANGE("Routing Status", ProdOrderInspectRtng."Routing Status"::"In Progress");
                ProdOrderInspectRtng.SETRANGE("Prod. Order No.", InspectReceipt."Prod. Order No.");
                ProdOrderInspectRtng.SETRANGE("Routing Reference No.", InspectReceipt."Routing Reference No.");
                ProdOrderInspectRtng.SETRANGE("Routing No.", InspectReceipt."Routing No.");
                ProdOrderInspectRtng.SETRANGE("Inspection Receipt No.", InspectReceipt."Rework Reference No.");
                ProdOrderInspectRtng.MODIFYALL("Routing Status", ProdOrderInspectRtng."Routing Status"::Finished);

            end;
        end;

        if not InspectReceipt."Item Tracking Exists" then begin
            QualityLedgEntry2.SETRANGE("Document No.", InspectReceipt."Rework Reference No.");
            QualityLedgEntry2.SETRANGE("Entry Type", QualityLedgEntry2."Entry Type"::Rework);
            QualityLedgEntry2.SETRANGE(Open, true);
            if QualityLedgEntry2.FIND('-') then begin
                //    QualityLedgEntry2."Remaining Quantity" :=QualityLedgEntry2."Remaining Quantity" - Grades2.Quantity;
                if QualityLedgEntry2."Remaining Quantity" = 0 then
                    QualityLedgEntry2.Open := false;
                if QualityItemLedgEntry.GET(InspectReceipt."DC Outbound Ledger Entry.") then begin
                    QualityItemLedgEntry."Quality Ledger Entry No." := QualityLedgerEntry."Entry No.";
                    QualityItemLedgEntry.Rework := true;
                    QualityItemLedgEntry.Accept := false;
                    QualityItemLedgEntry.MODIFY;
                end;
                QualityLedgEntry2.MODIFY;
            end;
        end;
    end;

    procedure InsertQCItemTrackingLedgerTOTe(Type: Integer; Subtype: Integer; ID: Code[20]; BatchName: Code[10]; ProdOrderLine: Integer; RefNo: Integer; var InspectReceipt2: Record "Inspection Receipt Header");
    var
        ItemEntryRelation: Record "Item Entry Relation";
        QualityItemLedgEntry: Record "Quality Item Ledger Entry";
    begin
        ItemEntryRelation.SETCURRENTKEY("Source ID", "Source Type");
        ItemEntryRelation.SETRANGE("Source Type", Type);
        ItemEntryRelation.SETRANGE("Source Subtype", Subtype);
        ItemEntryRelation.SETRANGE("Source ID", ID);
        ItemEntryRelation.SETRANGE("Source Batch Name", BatchName);
        ItemEntryRelation.SETRANGE("Source Prod. Order Line", ProdOrderLine);
        ItemEntryRelation.SETRANGE("Source Ref. No.", RefNo);
        ItemEntryRelation.SETRANGE("Lot No.", InspectReceipt2."Lot No.");
        if InspectReceipt2."Rework Level" = 0 then begin
            if ItemEntryRelation.FIND('-') then begin
                repeat
                    if QualityItemLedgEntry.GET(ItemEntryRelation."Item Entry No.") and
                      (QualityItemLedgEntry."Inspection Status" = QualityItemLedgEntry."Inspection Status"::"Under Inspection") then begin
                        if (QualityItemLedgEntry.Accept) or (QualityItemLedgEntry."Accept Under Deviation") then begin
                            QualityLedgerEntry.Quantity := QualityItemLedgEntry."Remaining Quantity";
                            QualityLedgerEntry."Remaining Quantity" := 0;
                            QualityLedgerEntry.Open := false;
                            QualityLedgerEntry."Serial No." := QualityItemLedgEntry."Serial No.";
                            QualityLedgerEntry."Lot No." := QualityItemLedgEntry."Lot No.";
                            QualityLedgerEntry."Item Ledger Entry No." := QualityItemLedgEntry."Entry No.";
                            if QualityItemLedgEntry."Accept Under Deviation" then begin
                                QualityLedgerEntry."Accepted Under Dev. Reason" := InspectReceipt2."Qty. Accepted UD Reason";
                                QualityLedgerEntry."Reason Description" := InspectReceipt2."Reason Description";
                            end;
                            QualityLedgerEntryNo := QualityLedgerEntryNo + 1;
                            QualityLedgerEntry."Entry No." := QualityLedgerEntryNo;
                            QualityLedgerEntry."Entry Type" := QualityLedgerEntry."Entry Type"::Accepted;
                            QualityItemLedgEntry."Quality Ledger Entry No." := QualityLedgerEntry."Entry No.";
                            QualityLedgerEntry.INSERT;
                            QualityItemLedgEntry.DELETE;
                        end;
                        if QualityItemLedgEntry.Reject then begin
                            QualityLedgerEntry.Quantity := QualityItemLedgEntry."Remaining Quantity";
                            QualityLedgerEntry."Remaining Quantity" := 0;
                            QualityLedgerEntry.Open := false;
                            QualityLedgerEntry."Serial No." := QualityItemLedgEntry."Serial No.";
                            QualityLedgerEntry."Lot No." := QualityItemLedgEntry."Lot No.";
                            QualityLedgerEntry."Item Ledger Entry No." := QualityItemLedgEntry."Entry No.";
                            QualityLedgerEntryNo := QualityLedgerEntryNo + 1;
                            QualityLedgerEntry."Entry No." := QualityLedgerEntryNo;
                            QualityLedgerEntry."Entry Type" := QualityLedgerEntry."Entry Type"::Reject;
                            QualityItemLedgEntry."Inspection Status" := QualityItemLedgEntry."Inspection Status"::Rejected;
                            QualityItemLedgEntry."Quality Ledger Entry No." := QualityLedgerEntry."Entry No.";
                            QualityLedgerEntry."Accepted Under Dev. Reason" := '';
                            QualityLedgerEntry."Reason Description" := '';
                            QualityLedgerEntry.INSERT;
                            //          QualityItemLedgEntry.MODIFY;//UdHO QC
                            QualityItemLedgEntry.DELETE;//UdHO QC
                        end;
                        if QualityItemLedgEntry.Rework then begin
                            QualityLedgerEntry.Quantity := QualityItemLedgEntry."Remaining Quantity";
                            QualityLedgerEntry."Remaining Quantity" := QualityItemLedgEntry."Remaining Quantity";
                            QualityLedgerEntry."Item Ledger Entry No." := QualityItemLedgEntry."Entry No.";
                            QualityLedgerEntry.Open := true;
                            QualityLedgerEntryNo := QualityLedgerEntryNo + 1;
                            QualityLedgerEntry."Serial No." := QualityItemLedgEntry."Serial No.";
                            QualityLedgerEntry."Lot No." := QualityItemLedgEntry."Lot No.";
                            QualityLedgerEntry."Entry No." := QualityLedgerEntryNo;
                            QualityLedgerEntry."Entry Type" := QualityLedgerEntry."Entry Type"::Rework;
                            QualityLedgerEntry."Accepted Under Dev. Reason" := '';
                            QualityLedgerEntry."Reason Description" := '';
                            QualityLedgerEntry.INSERT;
                        end;
                    end;
                until ItemEntryRelation.NEXT = 0;
            end else begin
                //uday
                //If item tracking is not there and applied for multiple entries
                QualityItemLedgEntry.RESET;
                QualityItemLedgEntry.SETRANGE("Item No.", InspectReceipt2."Item No.");
                if QualityItemLedgEntry.FINDFIRST then
                    repeat
                        if (QualityItemLedgEntry."Inspection Status" = QualityItemLedgEntry."Inspection Status"::"Under Inspection") then begin
                            if (QualityItemLedgEntry.Accept) or (QualityItemLedgEntry."Accept Under Deviation") then begin
                                QualityLedgerEntry.Quantity := QualityItemLedgEntry."Remaining Quantity";
                                QualityLedgerEntry."Remaining Quantity" := 0;
                                QualityLedgerEntry.Open := false;
                                QualityLedgerEntry."Serial No." := QualityItemLedgEntry."Serial No.";
                                QualityLedgerEntry."Lot No." := QualityItemLedgEntry."Lot No.";
                                QualityLedgerEntry."Item Ledger Entry No." := QualityItemLedgEntry."Entry No.";
                                if QualityItemLedgEntry."Accept Under Deviation" then begin
                                    QualityLedgerEntry."Accepted Under Dev. Reason" := InspectReceipt2."Qty. Accepted UD Reason";
                                    QualityLedgerEntry."Reason Description" := InspectReceipt2."Reason Description";
                                end;
                                QualityLedgerEntryNo := QualityLedgerEntryNo + 1;
                                QualityLedgerEntry."Entry No." := QualityLedgerEntryNo;
                                QualityLedgerEntry."Entry Type" := QualityLedgerEntry."Entry Type"::Accepted;
                                QualityItemLedgEntry."Quality Ledger Entry No." := QualityLedgerEntry."Entry No.";
                                QualityLedgerEntry.INSERT;
                                QualityItemLedgEntry.DELETE;
                            end;
                            if QualityItemLedgEntry.Reject then begin
                                QualityLedgerEntry.Quantity := QualityItemLedgEntry."Remaining Quantity";
                                QualityLedgerEntry."Remaining Quantity" := 0;
                                QualityLedgerEntry.Open := false;
                                QualityLedgerEntry."Serial No." := QualityItemLedgEntry."Serial No.";
                                QualityLedgerEntry."Lot No." := QualityItemLedgEntry."Lot No.";
                                QualityLedgerEntry."Item Ledger Entry No." := QualityItemLedgEntry."Entry No.";
                                QualityLedgerEntryNo := QualityLedgerEntryNo + 1;
                                QualityLedgerEntry."Entry No." := QualityLedgerEntryNo;
                                QualityLedgerEntry."Entry Type" := QualityLedgerEntry."Entry Type"::Reject;
                                QualityItemLedgEntry."Inspection Status" := QualityItemLedgEntry."Inspection Status"::Rejected;
                                QualityItemLedgEntry."Quality Ledger Entry No." := QualityLedgerEntry."Entry No.";
                                QualityLedgerEntry."Accepted Under Dev. Reason" := '';
                                QualityLedgerEntry."Reason Description" := '';
                                QualityLedgerEntry.INSERT;
                                QualityItemLedgEntry.DELETE;
                            end;
                            if QualityItemLedgEntry.Rework then begin
                                QualityLedgerEntry.Quantity := QualityItemLedgEntry."Remaining Quantity";
                                QualityLedgerEntry."Remaining Quantity" := QualityItemLedgEntry."Remaining Quantity";
                                QualityLedgerEntry."Item Ledger Entry No." := QualityItemLedgEntry."Entry No.";
                                QualityLedgerEntry.Open := true;
                                QualityLedgerEntryNo := QualityLedgerEntryNo + 1;
                                QualityLedgerEntry."Serial No." := QualityItemLedgEntry."Serial No.";
                                QualityLedgerEntry."Lot No." := QualityItemLedgEntry."Lot No.";
                                QualityLedgerEntry."Entry No." := QualityLedgerEntryNo;
                                QualityLedgerEntry."Entry Type" := QualityLedgerEntry."Entry Type"::Rework;
                                QualityLedgerEntry."Accepted Under Dev. Reason" := '';
                                QualityLedgerEntry."Reason Description" := '';
                                QualityLedgerEntry.INSERT;
                            end;
                        end;
                    until QualityItemLedgEntry.NEXT = 0;
            end
        end else begin
            if InspectReceipt2."Serial No." = '' then
                QualityItemLedgEntry.SETRANGE("Lot No.", InspectReceipt2."Lot No.")
            else
                QualityItemLedgEntry.SETRANGE("Serial No.", InspectReceipt2."Serial No.");
            if QualityItemLedgEntry.FIND('-') then begin
                if (QualityItemLedgEntry.Accept) or (QualityItemLedgEntry."Accept Under Deviation") then begin
                    QualityLedgerEntry.Quantity := QualityItemLedgEntry."Remaining Quantity";
                    QualityLedgerEntry."Remaining Quantity" := 0;
                    QualityLedgerEntry.Open := false;
                    QualityLedgerEntry."Serial No." := QualityItemLedgEntry."Serial No.";
                    QualityLedgerEntry."Lot No." := QualityItemLedgEntry."Lot No.";
                    QualityLedgerEntry."Item Ledger Entry No." := QualityItemLedgEntry."Entry No.";
                    if QualityItemLedgEntry."Accept Under Deviation" then begin
                        QualityLedgerEntry."Accepted Under Dev. Reason" := InspectReceipt2."Qty. Accepted UD Reason";
                        QualityLedgerEntry."Reason Description" := InspectReceipt2."Reason Description";
                    end;
                    QualityLedgerEntryNo := QualityLedgerEntryNo + 1;
                    QualityLedgerEntry."Entry No." := QualityLedgerEntryNo;
                    QualityLedgerEntry."Entry Type" := QualityLedgerEntry."Entry Type"::Accepted;
                    QualityItemLedgEntry."Quality Ledger Entry No." := QualityLedgerEntry."Entry No.";
                    QualityLedgerEntry.INSERT;
                    QualityItemLedgEntry.DELETE;
                end;
                if QualityItemLedgEntry.Reject then begin
                    QualityLedgerEntry.Quantity := QualityItemLedgEntry."Remaining Quantity";
                    QualityLedgerEntry."Remaining Quantity" := 0;
                    QualityLedgerEntry.Open := false;
                    QualityLedgerEntry."Serial No." := QualityItemLedgEntry."Serial No.";
                    QualityLedgerEntry."Lot No." := QualityItemLedgEntry."Lot No.";
                    QualityLedgerEntry."Item Ledger Entry No." := QualityItemLedgEntry."Entry No.";
                    QualityLedgerEntryNo := QualityLedgerEntryNo + 1;
                    QualityLedgerEntry."Entry No." := QualityLedgerEntryNo;
                    QualityLedgerEntry."Entry Type" := QualityLedgerEntry."Entry Type"::Reject;
                    QualityItemLedgEntry."Inspection Status" := QualityItemLedgEntry."Inspection Status"::Rejected;
                    QualityItemLedgEntry."Quality Ledger Entry No." := QualityLedgerEntry."Entry No.";
                    QualityLedgerEntry."Accepted Under Dev. Reason" := '';
                    QualityLedgerEntry."Reason Description" := '';
                    QualityLedgerEntry.INSERT;
                    QualityItemLedgEntry."Document No." := InspectReceipt2."No.";
                    //          QualityItemLedgEntry.MODIFY;//UdHO QC
                    QualityItemLedgEntry.DELETE;//UdHO QC

                end;
                if QualityItemLedgEntry.Rework then begin
                    QualityLedgerEntry.Quantity := QualityItemLedgEntry."Remaining Quantity";
                    QualityLedgerEntry."Remaining Quantity" := QualityItemLedgEntry."Remaining Quantity";
                    QualityLedgerEntry."Item Ledger Entry No." := QualityItemLedgEntry."Entry No.";
                    QualityLedgerEntry.Open := true;
                    QualityLedgerEntryNo := QualityLedgerEntryNo + 1;
                    QualityLedgerEntry."Serial No." := QualityItemLedgEntry."Serial No.";
                    QualityLedgerEntry."Lot No." := QualityItemLedgEntry."Lot No.";
                    QualityLedgerEntry."Entry No." := QualityLedgerEntryNo;
                    QualityLedgerEntry."Entry Type" := QualityLedgerEntry."Entry Type"::Rework;
                    QualityLedgerEntry."Accepted Under Dev. Reason" := '';
                    QualityLedgerEntry."Reason Description" := '';
                    QualityLedgerEntry.INSERT;
                    QualityItemLedgEntry."Document No." := InspectReceipt2."No.";
                    //          QualityItemLedgEntry.MODIFY;//UdHO QC
                    QualityItemLedgEntry.DELETE;//UdHO QC
                end;
            end;
            if InspectReceipt2."Rework Reference No." <> '0' then
                UpdateParentQualityLedgEntry(InspectReceipt2."Rework Reference No.");
        end;
    end;
}

