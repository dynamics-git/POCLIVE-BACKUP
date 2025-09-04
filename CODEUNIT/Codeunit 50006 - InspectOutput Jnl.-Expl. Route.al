codeunit 50406 "InspectOutput Jnl.-Expl. Route"
{
    // version QC1.00

    //  Software Technologies
    // -----------------------------------------
    // Project : Quality Control Addon
    // QC1.00.00
    // No. Sign          Dev     Date            Description
    // --------------------------------------------------------------------------
    // 01  QC1.00.00     GB   07-20-09  New CodeUnit.

    Permissions = TableData "Item Journal Line" = imd,
                  TableData "Prod. Order Line" = r,
                  TableData "Prod. Order Routing Line" = r;
    TableNo = "Item Journal Line";

    trigger OnRun();
    var
        ProdOrderLine: Record "Prod. Order Line";
        ProdOrderRtngLine: Record "Rework Routing Line";
        ItemJnlLine: Record "Item Journal Line";
        CostCalcMgt: Codeunit "Cost Calculation Management";
        NextLineNo: Integer;
        LineSpacing: Integer;
        BaseQtyToPost: Decimal;
    begin
        if "Order No." = '' then
            exit;

        ProdOrderLine.RESET;
        ProdOrderLine.SETRANGE(Status, ProdOrderLine.Status::Released);
        ProdOrderLine.SETRANGE("Prod. Order No.", "Order No.");
        if "Order Line No." <> 0 then
            ProdOrderLine.SETRANGE("Line No.", "Order Line No.");
        if "Item No." <> '' then
            ProdOrderLine.SETRANGE("Item No.", "Item No.");
        if "Routing Reference No." <> 0 then
            ProdOrderLine.SETRANGE("Routing Reference No.", "Routing Reference No.");
        if "Routing No." <> '' then
            ProdOrderLine.SETRANGE("Routing No.", "Routing No.");

        ProdOrderRtngLine.SETRANGE(Status, ProdOrderRtngLine.Status::Released);
        ProdOrderRtngLine.SETRANGE("Prod. Order No.", "Order No.");
        if "Operation No." <> '' then
            ProdOrderRtngLine.SETRANGE("Operation No.", "Operation No.");
        ProdOrderRtngLine.SETFILTER("Routing Status", '<> %1', ProdOrderRtngLine."Routing Status"::Finished);

        "Order Line No." := 0;
        "Item No." := '';
        "Routing Reference No." := 0;
        "Routing No." := '';

        ItemJnlLine := Rec;

        ItemJnlLine.SETRANGE("Journal Template Name", "Journal Template Name");
        ItemJnlLine.SETRANGE("Journal Batch Name", "Journal Batch Name");
        if ItemJnlLine.FIND('>') then begin
            LineSpacing :=
              (ItemJnlLine."Line No." - "Line No.") div
              (1 + ProdOrderLine.COUNT * ProdOrderRtngLine.COUNT);
            if LineSpacing = 0 then
                ERROR(Text000);
        end else
            LineSpacing := 10000;

        NextLineNo := "Line No.";

        if not ProdOrderLine.FIND('-') then
            ERROR(Text001);

        repeat
            ProdOrderRtngLine.SETRANGE("Routing No.", ProdOrderLine."Routing No.");
            ProdOrderRtngLine.SETRANGE("Routing Reference No.", ProdOrderLine."Routing Reference No.");
            if ProdOrderRtngLine.FIND('-') then begin
                repeat
                    InsertOutputJnlLine(
                      Rec, NextLineNo, LineSpacing,
                      ProdOrderLine."Line No.",
                      ProdOrderLine."Item No.",
                      ProdOrderLine."Variant Code",
                      ProdOrderLine."Location Code",
                      ProdOrderLine."Bin Code",
                      ProdOrderLine."Routing No.", ProdOrderLine."Routing Reference No.",
                      ProdOrderRtngLine."Operation No.",
                      ProdOrderLine."Unit of Measure Code",
                      BaseQtyToPost / ProdOrderLine."Qty. per Unit of Measure", ProdOrderRtngLine."Inspection Receipt No.");
                until ProdOrderRtngLine.NEXT = 0;
            end else
                if ProdOrderLine."Remaining Quantity" > 0 then begin
                    InsertOutputJnlLine(
                      Rec, NextLineNo, LineSpacing,
                      ProdOrderLine."Line No.",
                      ProdOrderLine."Item No.",
                      ProdOrderLine."Variant Code",
                      ProdOrderLine."Location Code",
                      ProdOrderLine."Bin Code",
                      ProdOrderLine."Routing No.", ProdOrderLine."Routing Reference No.", '',
                      ProdOrderLine."Unit of Measure Code",
                      ProdOrderLine."Remaining Quantity", ProdOrderRtngLine."Inspection Receipt No.");
                end;
        until ProdOrderLine.NEXT = 0;

        DELETE;
    end;

    var
        Text000: Label 'There are not enough free line numbers to explode the route.';
        Text001: Label 'There is nothing to explode.';
        LastItemJnlLine: Record "Item Journal Line";

    procedure InsertOutputJnlLine(ItemJnlLine: Record "Item Journal Line"; var NextLineNo: Integer; var LineSpacing: Integer; ProdOrderLineNo: Integer; ItemNo: Code[20]; VariantCode: Code[10]; LocationCode: Code[10]; BinCode: Code[20]; RoutingNo: Code[20]; RoutingRefNo: Integer; OperationNo: Code[10]; UnitOfMeasureCode: Code[10]; QtyToPost: Decimal; InspectReceiptNo: Code[20]);
    begin
        NextLineNo := NextLineNo + LineSpacing;

        ItemJnlLine."Line No." := NextLineNo;
        ItemJnlLine.VALIDATE("Entry Type", ItemJnlLine."Entry Type"::Output);
        ItemJnlLine.VALIDATE("Order Line No.", ProdOrderLineNo);
        ItemJnlLine.VALIDATE("Item No.", ItemNo);
        ItemJnlLine.VALIDATE("Variant Code", VariantCode);
        ItemJnlLine.VALIDATE("Location Code", LocationCode);
        if BinCode <> '' then
            ItemJnlLine.VALIDATE("Bin Code", BinCode);
        ItemJnlLine.VALIDATE("Routing No.", RoutingNo);
        ItemJnlLine.VALIDATE("Routing Reference No.", RoutingRefNo);
        ItemJnlLine.VALIDATE("Operation No.", OperationNo);
        ItemJnlLine.VALIDATE("Unit of Measure Code", UnitOfMeasureCode);
        ItemJnlLine.VALIDATE("Setup Time", 0);
        ItemJnlLine.VALIDATE("Run Time", 0);
        ItemJnlLine.VALIDATE("Output Quantity", 0);
        ItemJnlLine."After Inspection" := true;
        ItemJnlLine."Inspection Receipt No." := InspectReceiptNo;
        ItemJnlLine.INSERT;

        LastItemJnlLine := ItemJnlLine;
    end;
}

