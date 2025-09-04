report 50408 "Calc.Inspect Consumption"
{
    // version QC1.00

    //  Software Technologies
    // -----------------------------------------
    // Project : Quality Control Addon
    // QC1.00.00
    // No. Sign          Dev     Date            Description
    // --------------------------------------------------------------------------
    // 01  QC1.00.00     GB   07-20-09  New Report.

    Caption = 'Calc. Consumption';
    ProcessingOnly = true;

    dataset
    {
        dataitem("Production Order"; "Production Order")
        {
            DataItemTableView = SORTING(Status, "No.") WHERE(Status = CONST(Released));
            RequestFilterFields = "No.";
            dataitem("Rework Component"; "Rework Component")
            {
                DataItemLink = Status = FIELD(Status), "Prod. Order No." = FIELD("No.");
                RequestFilterFields = "Item No.";

                trigger OnAfterGetRecord();
                var
                    NeededQty: Decimal;
                begin
                    Window.UPDATE(2, "Item No.");

                    CLEAR(ItemJnlLine);
                    Item.GET("Item No.");
                    UnitOfMeasConv := UOMMgt.GetQtyPerUnitOfMeasure(Item, "Unit of Measure Code");
                    ProdOrderLine.GET(Status, "Prod. Order No.", "Prod. Order Line No.");

                    NeededQty := "Rework Component"."Expected Quantity";

                    if NeededQty <> 0 then begin
                        if LocationCode <> '' then
                            CreateConsumpJnlLine(LocationCode, '', NeededQty)
                        else
                            CreateConsumpJnlLine("Location Code", "Bin Code", NeededQty);
                        LastItemJnlLine := ItemJnlLine;
                    end;
                end;

                trigger OnPreDataItem();
                begin
                    //SETFILTER("Flushing Method",'<>%1&<>%2',"Flushing Method"::Backward,"Flushing Method"::"Pick + Backward");
                end;
            }

            trigger OnAfterGetRecord();
            begin
                Window.UPDATE(1, "No.");
            end;

            trigger OnPreDataItem();
            begin
                ItemJnlLine.SETRANGE("Journal Template Name", ToTemplateName);
                ItemJnlLine.SETRANGE("Journal Batch Name", ToBatchName);
                if ItemJnlLine.FIND('+') then
                    NextConsumpJnlLineNo := ItemJnlLine."Line No." + 10000
                else
                    NextConsumpJnlLineNo := 10000;

                Window.OPEN(
                  Text000 +
                  Text001 +
                  Text002 +
                  Text003);
            end;
        }
    }

    requestpage
    {

        layout
        {
        }

        actions
        {
        }
    }

    labels
    {
    }

    var
        Text000: Label 'Calculating consumption...\\';
        Text001: Label 'Prod. Order No.   #1##########\';
        Text002: Label 'Item No.          #2##########\';
        Text003: Label 'Quantity          #3##########';
        Item: Record Item;
        ProdOrderLine: Record "Prod. Order Line";
        ItemJnlLine: Record "Item Journal Line";
        LastItemJnlLine: Record "Item Journal Line";
        UOMMgt: Codeunit "Unit of Measure Management";
        Window: Dialog;
        PostingDate: Date;
        CalcBasedOn: Option "Actual Output","Expected Output";
        UnitOfMeasConv: Decimal;
        LocationCode: Code[10];
        ToTemplateName: Code[10];
        ToBatchName: Code[10];
        NextConsumpJnlLineNo: Integer;

    procedure InitializeRequest(NewPostingDate: Date; NewCalcBasedOn: Option);
    begin
        PostingDate := NewPostingDate;
        CalcBasedOn := NewCalcBasedOn;
    end;

    local procedure CreateConsumpJnlLine(LocationCode: Code[10]; BinCode: Code[20]; QtyToPost: Decimal);
    var
        ItemTrackingMgt: Codeunit "Item Tracking Management";
    begin
        Window.UPDATE(3, QtyToPost);

        if (ItemJnlLine."Item No." = "Rework Component"."Item No.") and
           (LocationCode = ItemJnlLine."Location Code") and
           (BinCode = ItemJnlLine."Bin Code")
        then begin
            if Item."Rounding Precision" > 0 then
                ItemJnlLine.VALIDATE(Quantity, ItemJnlLine.Quantity + ROUND(QtyToPost, Item."Rounding Precision", '>'))
            else
                ItemJnlLine.VALIDATE(Quantity, ItemJnlLine.Quantity + ROUND(QtyToPost, 0.00001));
            ItemJnlLine."After Inspection" := true;
            ItemJnlLine.MODIFY;
        end else begin
            ItemJnlLine.INIT;
            ItemJnlLine."Journal Template Name" := ToTemplateName;
            ItemJnlLine."Journal Batch Name" := ToBatchName;
            ItemJnlLine.SetUpNewLine(LastItemJnlLine);
            ItemJnlLine."Line No." := NextConsumpJnlLineNo;

            ItemJnlLine.VALIDATE("Entry Type", ItemJnlLine."Entry Type"::Consumption);
            ItemJnlLine.VALIDATE("Order No.", "Rework Component"."Prod. Order No.");
            ItemJnlLine.VALIDATE("Source No.", ProdOrderLine."Item No.");
            ItemJnlLine.VALIDATE("Posting Date", PostingDate);
            ItemJnlLine.VALIDATE("Item No.", "Rework Component"."Item No.");
            ItemJnlLine.VALIDATE("Unit of Measure Code", "Rework Component"."Unit of Measure Code");
            ItemJnlLine.Description := "Rework Component".Description;
            if Item."Rounding Precision" > 0 then
                ItemJnlLine.VALIDATE(Quantity, ROUND(QtyToPost, Item."Rounding Precision", '>'))
            else
                ItemJnlLine.VALIDATE(Quantity, ROUND(QtyToPost, 0.00001));
            ItemJnlLine.VALIDATE("Location Code", LocationCode);
            if BinCode <> '' then
                ItemJnlLine.VALIDATE("Bin Code", BinCode);
            ItemJnlLine."Variant Code" := "Rework Component"."Variant Code";
            ItemJnlLine."Order Line No." :=
              "Rework Component"."Prod. Order Line No.";
            ItemJnlLine.VALIDATE("Prod. Order Comp. Line No.", "Rework Component"."Line No.");
            ItemJnlLine."After Inspection" := true;
            ItemJnlLine."Inspection Receipt No." := "Rework Component"."Inspection Receipt No.";
            ItemJnlLine.INSERT;
        end;

        NextConsumpJnlLineNo := NextConsumpJnlLineNo + 10000;
    end;

    procedure SetTemplateAndBatchName(TemplateName: Code[10]; BatchName: Code[10]);
    begin
        ToTemplateName := TemplateName;
        ToBatchName := BatchName;
    end;
}

