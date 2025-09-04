codeunit 50012 "Transfer To Bin Jnl Mgmt"
{
    procedure PostJournal(var Rec: Record "Transfer To Bin Header")
    var
        ItemRec: Record Item;
        adjustmentType: Text;
        LineQuantity: Decimal;
        journalBatchName: Text;
        journalTemplateName: Text;
        PostedFlag: Boolean;
        PostedTransferToBinHeader: Record "Posted Transfer to bin header";
        TransferTrackingLines: Record "Transfer Item Tracking";
        totalTrackingQty: Decimal;
    begin
        PostedFlag := false;
        PostingDocNo := '';
        SendForPosting := false;
        //TMY / Ayan / Adding posted no series validation
        InvSetup.Get();
        IF InvSetup."Posted Trans. Bin No." = '' then
            Error('Posted Trans. Bin No. missing in inventory setup.');
        InvSetup.TestField("Trans. To Bin Template Name");
        InvSetup.TestField("Trans. To Bin Batch Name");

        TrnsBinLineRec.Reset();
        TrnsBinLineRec.SetRange("Document No.", Rec."No.");
        TrnsBinLineRec.SetRange("Transfer-from code", Rec."Transfer-from Code");
        TrnsBinLineRec.SetFilter("Qty. to Ship", '<>%1', 0);
        If TrnsBinLineRec.FindSet() Then begin
            //checking item tracking qty and any error
            repeat
                //TMY / AYAN / Adding linewise quantity checking  - BUG:339                
                IF (TrnsBinLineRec.Quantity = 0) OR (TrnsBinLineRec."Qty. to Ship" = 0) then
                    Error('Line %1 quantity is zero', TrnsBinLineRec."Line No.");
                //TMY / AYAN / checking qty with tracking line
                //TECSA VK 14.10.2024
                if ItemRec.Get(TrnsBinLineRec."Item No.") and (ItemRec."Item Tracking Code" <> '') then begin
                    //TECSA VK 14.10.2024
                    totalTrackingQty := 0;
                    TransferTrackingLines.Reset();
                    TransferTrackingLines.SetRange("Document No.", TrnsBinLineRec."Document No.");
                    TransferTrackingLines.SetRange("Source Line No.", TrnsBinLineRec."Line No.");
                    TransferTrackingLines.SetFilter("Lot No.", '<>%1', '');
                    IF TransferTrackingLines.FindSet() then begin
                        repeat
                            totalTrackingQty := totalTrackingQty + TransferTrackingLines."Lot Qty";
                        until TransferTrackingLines.Next() = 0;
                        if totalTrackingQty <> TrnsBinLineRec."Qty. to Ship (Base)" then //TMY / AYAN / 231024 / #Bug-375: 1.Item tracking QTY check with QTY to ship (base) instead of QTY to ship.
                            Error('Qunatity to ship not matching with tracking quantity.');
                    end else
                        Error('No Item tracking found!');
                end;

                //TMY / AYAN / 301024 / Issue fix- initing all line
                InitItemJnlLine(TrnsBinLineRec);

            until TrnsBinLineRec.Next() = 0;

            //init item jnl line
            // repeat
            //     InitItemJnlLine(TrnsBinLineRec);
            // until TrnsBinLineRec.Next() = 0;
        end;


        If TrnsBinLineRec.FindSet() Then begin
            TrnsBinLineRec.Reset();
            TrnsBinLineRec.SetRange("Document No.", Rec."No.");
            TrnsBinLineRec.SetRange("Transfer-from code", Rec."Transfer-from Code");
            if CheckBinAvailable(TrnsBinLineRec) and IsBinQtyAvailable then begin
                PostJournalLines(TrnsBinLineRec);
            end else
                Error('The bin does not have enough quantity.');
        end;
    end;

    local procedure InitItemJnlLine(var Rec: Record "Transfer To Bin Line")
    var
        NoSeriesMgmt: Codeunit NoSeriesManagement;
        ItemJnlLineTemp: Record "Item Journal Line";
        lastLineNo: Integer;
        Item: Record Item;
        ItemJournalBatchRec: Record "Item Journal Batch";
        TransferTrackingLines: Record "Transfer Item Tracking";
        ReservationEntry: Record "Reservation Entry";
        ReservationEntry2: Record "Reservation Entry";
        ItemUOM: Record "Item Unit of Measure";
        EntryNo: Integer;
        SourceRefNo: Integer;
        totalTrackingQty: Decimal;
        LotNoList: Text;
        availableBinQty: Decimal;
    begin
        Clear(SourceRefNo);

        ItemJnlLineTemp.Reset();
        ItemJnlLineTemp.SetRange("Journal Template Name", InvSetup."Trans. To Bin Template Name");
        ItemJnlLineTemp.SetRange("Journal Batch Name", InvSetup."Trans. To Bin Batch Name");
        If ItemJnlLineTemp.FindLast() then
            lastLineNo := ItemJnlLineTemp."Line No." + 10000
        else
            lastLineNo := 10000;

        ItemJournalBatchRec.Get(InvSetup."Trans. To Bin Template Name", InvSetup."Trans. To Bin Batch Name");
        Item.Reset();
        Item.SetRange("No.", Rec."Item No.");
        Item.FindFirst();

        TrnsBinHdrRec.Reset();
        TrnsBinHdrRec.SetRange("No.", Rec."Document No.");
        TrnsBinHdrRec.SetRange("Transfer-from Code", Rec."Transfer-from Code");
        TrnsBinHdrRec.FindFirst();

        ItemJournalLine.INIT;
        ItemJournalLine."Journal Template Name" := InvSetup."Trans. To Bin Template Name";
        ItemJournalLine."Journal Batch Name" := InvSetup."Trans. To Bin Batch Name";
        ItemJournalLine."Posting Date" := TrnsBinHdrRec."Posting Date";
        ItemJournalLine."Line No." := lastLineNo;
        SourceRefNo := lastLineNo;

        //TMY / AYAN / 180225 / adding fields for report
        ItemJournalLine."Ref Order No." := TrnsBinHdrRec."Ref Order No.";
        ItemJournalLine."Global Dimension 1 Code" := TrnsBinHdrRec."Global Dimension 1 Code";
        ItemJournalLine."External Doc. No." := TrnsBinHdrRec."External Doc. No.";


        // ItemJournalLine."Document No." := NoSeriesMgmt.GetNextNo(ItemJournalBatchRec."No. Series", today, false);
        ItemJournalLine."Document No." := Rec."Document No.";
        ItemJournalLine."Item No." := Rec."Item No.";
        ItemJournalLine."Order Line No." := rec."Line No.";


        //checking traking qty
        //TECSA VK 14.10.2024
        ItemJournalLine.Validate(Quantity, Rec."Qty. to Ship");
        //Code comment
        // totalTrackingQty := 0;
        // TransferTrackingLines.Reset();
        // TransferTrackingLines.SetRange("Document No.", rec."Document No.");
        // TransferTrackingLines.SetRange("Source Line No.", rec."Line No.");
        // IF TransferTrackingLines.FindSet() then begin
        //     repeat
        //         totalTrackingQty := totalTrackingQty + TransferTrackingLines."Lot Qty";
        //     until TransferTrackingLines.Next() = 0;
        //     if totalTrackingQty = rec."Qty. to Ship" then
        //         ItemJournalLine.Validate(Quantity, Rec."Qty. to Ship")
        //     else
        //         Error('Qunatity to ship not matching with tracking quantity.');
        // end else
        //     Error('No Item tracking found!');
        //TECSA VK 14.10.2024
        // ItemJournalLine.Validate("Quantity (Base)", Rec."Qty. to Ship (Base)");
        ItemJournalLine.Validate("Entry Type", ItemJournalLine."Entry Type"::Transfer);
        ItemJournalLine.Validate("Document Type", ItemJournalLine."Document Type"::" ");
        ItemJournalLine.Validate("Location Code", Rec."Transfer-from Code");

        //checking bin available qty
        if CheckBinAvailable(rec) OR IsBinQtyAvailable then
            ItemJournalLine.Validate("Bin Code", Rec."Transfer-from Bin Code")
        else
            Error('Bin Code available quantity is not enough.');

        ItemJournalLine.Validate("New Bin Code", Rec."Transfer-To Bin Code");
        ItemJournalLine.Validate("Gen. Prod. Posting Group", Item."Gen. Prod. Posting Group");
        ItemJournalLine.Validate(Description, Rec.Description);
        ItemJournalLine.Validate("Unit Cost", Item."Unit Cost");
        ItemJournalLine.Validate("External Document No.", Rec."Document No.");
        IF Item."Base Unit of Measure" = Rec."Base Unit of Measure Code" then
            ItemJournalLine.Validate("Unit of Measure Code", Rec."Unit of Measure")
        Else
            Error('Unit of Measure not matching with item UOM.');
        ItemJournalLine.Validate("Source Code", 'RECLASSJNL');
        IF ItemJournalLine.Insert() then begin
            TransferTrackingLines.Reset();
            TransferTrackingLines.SetRange("Document No.", rec."Document No.");
            TransferTrackingLines.SetRange("Source Line No.", rec."Line No.");
            TransferTrackingLines.SetFilter("Lot No.", '<>%1', '');
            IF TransferTrackingLines.FindSet() then
                repeat
                    if ReservationEntry2.FindLast() then
                        EntryNo := ReservationEntry2."Entry No." + 1
                    else
                        EntryNo := 1;
                    IF (TransferTrackingLines."Lot No." <> '') AND (TransferTrackingLines."Lot Qty" > 0) then begin

                        ReservationEntry.Init();
                        ReservationEntry."Entry No." := EntryNo + 1;
                        ReservationEntry.Validate("Item No.", Rec."Item No.");
                        ReservationEntry.Validate("Location Code", Rec."Transfer-from Code");
                        ReservationEntry.Validate("Source ID", 'RECLASS');
                        ReservationEntry.Validate("Source Ref. No.", SourceRefNo);
                        ReservationEntry.Validate(Positive, false);
                        ReservationEntry.Validate("Source Type", 83);
                        ReservationEntry.Validate("Source Subtype", 4);
                        if CheckBinAvailable(rec) and IsBinQtyAvailable then begin
                            ReservationEntry.Validate("Lot No.", TransferTrackingLines."Lot No.");
                            ReservationEntry.Validate("New Lot No.", TransferTrackingLines."Lot No.");
                        end else
                            Error('The bin for this lot has no quantity.');
                        ReservationEntry."Item Tracking" := ReservationEntry."Item Tracking"::"Lot No.";
                        ReservationEntry.Validate("Reservation Status", ReservationEntry."Reservation Status"::Prospect);
                        ReservationEntry.Validate("Creation Date", WorkDate());
                        if CheckBinAvailable(rec) and IsBinQtyAvailable then begin
                            ReservationEntry.Validate("Quantity (Base)", -TransferTrackingLines."Lot Qty");
                        end else
                            Error('The bin for this lot has no quantity.');
                        ItemUOM.Reset();
                        ItemUOM.SetRange("Item No.", TransferTrackingLines."Item No.");
                        ItemUOM.SetRange(Code, Rec."Unit of Measure");
                        ReservationEntry.Validate(Quantity, -(TransferTrackingLines."Lot Qty" / ItemUOM."Qty. per Unit of Measure"));
                        // ReservationEntry.Validate("Source Batch Name", Rec."Journal Batch Name");
                        ReservationEntry.Validate("Source Batch Name", InvSetup."Trans. To Bin Batch Name");
                        ReservationEntry.Insert();
                    end;
                Until TransferTrackingLines.Next() = 0;
        end;
    end;

    local procedure PostJournalLines(var Rec: Record "Transfer To Bin Line")
    var
        ItemJnlLine: Record "Item Journal Line";
        RecHdr: Record "Transfer To Bin Header";
    begin
        ItemJnlLine.Reset();
        ItemJnlLine.SetRange("Journal Template Name", InvSetup."Trans. To Bin Template Name");
        ItemJnlLine.SetRange("Journal Batch Name", InvSetup."Trans. To Bin Batch Name");
        ItemJnlLine.SetRange("External Document No.", Rec."Document No.");
        If ItemJnlLine.FindSet() then
            repeat
                if CheckBinAvailable(Rec) and IsBinQtyAvailable then begin
                    SendForPosting := true;
                    TrnsBinLineRec := Rec;
                    PostingDocNo := ItemJnlLine."External Document No.";
                    CODEUNIT.RUN(CODEUNIT::"Item Jnl.-Post Batch", ItemJournalLine)
                end else begin
                    SendForPosting := false;
                    Error('The bin for this lot has no quantity.');
                end;

            until ItemJnlLine.Next() = 0;
        IF SendForPosting then begin
            RecHdr.Reset();
            RecHdr.SetRange("No.", rec."Document No.");
            if RecHdr.FindFirst() then begin
                RecHdr.Status := RecHdr.Status::Released;
                RecHdr.Modify();
                OnAfterPostTrasferToBin(RecHdr, rec);
            end;
        end;

    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Item Jnl.-Post Batch", OnAfterPostJnlLines, '', false, false)]
    local procedure "Item Jnl.-Post Batch_OnAfterPostJnlLines"(var ItemJournalBatch: Record "Item Journal Batch"; var ItemJournalLine: Record "Item Journal Line"; ItemRegNo: Integer; WhseRegNo: Integer; var WindowIsOpen: Boolean)
    begin
        Message('Item Journal Posted Successfully.');
    end;

    local procedure OnAfterPostTrasferToBin(var RecHdr: Record "Transfer To Bin Header"; var RecLine: Record "Transfer To Bin Line")
    var
        adjustmentType: Text;
        LineQuantity: Decimal;
        journalBatchName: Text;
        journalTemplateName: Text;
        PostedFlag: Boolean;
        PostedTransferToBinHeader: Record "Posted Transfer to bin header";
        TransferTrackingLines: Record "Transfer Item Tracking";
        totalTrackingQty: Decimal;
        UOM: Record "Item Unit of Measure";
        DeleteOne: Boolean;
    begin
        PostedFlag := false;
        ArchiveTransferToBinDocument(RecHdr, RecLine);
        if RecLine.FindSet() then begin
            repeat
                //handaling line quantity
                UOM.Reset();
                UOm.SetRange("Item No.", RecLine."Item No.");
                UOM.SetRange(Code, RecLine."Unit of Measure");
                if UOM.FindFirst() then begin

                    RecLine.Validate("Qty. Shipped", (RecLine."Qty. Shipped" + RecLine."Qty. to Ship"));
                    // RecLine."Qty. SHipped (Base)" := UOM."Qty. per Unit of Measure" * RecLine."Qty. Shipped"; //TECSA VK 14.10.2024

                    IF RecLine."WB Qunatity " = 0 then begin
                        RecLine.Validate("Qty. to Ship", (RecLine.Quantity - RecLine."Qty. Shipped"));
                        // RecLine."Qty. to Ship (Base)" := UOM."Qty. per Unit of Measure" * RecLine."Qty. to Ship";//TECSA VK 14.10.2024
                        // RecLine.Validate(RecLine."Outstanding Quantity", (RecLine.Quantity - RecLine."Qty. Shipped"));//TECSA VK 14.10.2024
                        // RecLine."Outstanding Qty. (Base)" := UOM."Qty. per Unit of Measure" * RecLine."Outstanding Quantity";//TECSA VK 14.10.2024
                        RecLine.Modify();

                    end else begin
                        RecLine.Validate("Qty. to Ship", (RecLine."WB Qunatity " - RecLine."Qty. Shipped"));
                        RecLine.Validate(RecLine."Outstanding Quantity", (RecLine."WB Qunatity " - RecLine."Qty. Shipped"));
                        RecLine.Modify();
                    end;
                end;

                //delete item tracking
                TransferTrackingLines.Reset();
                TransferTrackingLines.SetRange("Document No.", RecLine."Document No.");
                TransferTrackingLines.SetRange("Source Line No.", RecLine."Line No.");
                IF TransferTrackingLines.FindSet() then
                    TransferTrackingLines.DeleteAll();

            until RecLine.Next() = 0;
        end;
        DeleteOne := ShouldDeleteOneTransferOrder(RecLine);
        if DeleteOne then
            RecHdr.Delete();
    end;

    procedure ArchiveTransferToBinDocument(var Rec: Record "Transfer To Bin Header"; var Rec_Line: Record "Transfer To Bin Line")
    var
        PostedTransferToBinHeader: Record "Posted Transfer to bin header";
        PostedTransferToBinLine: Record "Posted Transfer to bin Line";
        PostedTransferToBinLine2: Record "Posted Transfer to bin Line";
        LastLineNo: Integer;
        NoSeriseMgmt: Codeunit NoSeriesManagement;
        PostedDocNo: code[20];
    begin
        InvSetup.get();
        InvSetup.TestField("Posted Trans. Bin No.");

        PostedTransferToBinHeader.Init();
        PostedTransferToBinHeader.TransferFields(Rec);
        PostedTransferToBinHeader."Source Document No." := Rec."No.";
        PostedTransferToBinHeader."No. Series" := InvSetup."Posted Trans. Bin No.";
        PostedTransferToBinHeader."No." := NoSeriseMgmt.GetNextNo(InvSetup."Posted Trans. Bin No.", WorkDate(), true);
        //TMY / AYAN / 180225 / adding fields for report
        PostedTransferToBinHeader."Ref Order No." := Rec."Ref Order No.";
        PostedTransferToBinHeader."Global Dimension 1 Code" := Rec."Global Dimension 1 Code";
        PostedTransferToBinHeader."External Doc. No." := Rec."External Doc. No.";



        PostedDocNo := PostedTransferToBinHeader."No.";

        IF PostedTransferToBinHeader.Insert() then begin
            PostedTransferToBinLine2.Reset();
            PostedTransferToBinLine2.SetRange("Document No.", PostedTransferToBinHeader."No.");
            IF PostedTransferToBinLine2.FindLast() Then
                LastLineNo := PostedTransferToBinLine2."Line No." + 10000
            else
                LastLineNo := 10000;
            IF Rec_Line.FindSet() then
                repeat
                    PostedTransferToBinLine.Init();
                    PostedTransferToBinLine.TransferFields(Rec_Line);

                    PostedTransferToBinLine."Source Documment No." := Rec_Line."Document No.";
                    PostedTransferToBinLine."Source Line No." := Rec_Line."Line No.";

                    PostedTransferToBinLine."Document No." := PostedTransferToBinHeader."No.";
                    PostedTransferToBinLine."Line No." := LastLineNo;
                    PostedTransferToBinLine.Validate(Quantity, Rec_Line."Qty. to Ship");
                    PostedTransferToBinLine.Validate("Quantity (Base)", Rec_Line."Qty. to Ship (Base)"); ////TMY / AYAN / 231024 / #Bug-375: Posted Transfer to Bin 1.Qty (base) = Trasnfer to bin QTY to ship (base) while posting flow the value.
                    // IF PostedTransferToBinLine.Insert() then
                    PostedTransferToBinLine.Insert();
                    LastLineNo := LastLineNo + 10000;


                Until Rec_Line.Next() = 0;
        end;

    end;


    local procedure CheckBinAvailable(var Rec: Record "Transfer To Bin Line"): Boolean
    var
        ItemLedgEntry: Record "Item Ledger Entry";
        WharehouseEntry: Record "Warehouse Entry";

        LotNoList: Text;
        availableBinQty: Decimal;

        transfertracking: Record "Transfer Item Tracking";
    begin

        IsBinQtyAvailable := false;
        availableBinQty := 0;
        // ItemLedgEntry.Reset();
        // ItemLedgEntry.SetRange("Item No.", Rec."Item No.");
        // ItemLedgEntry.SetRange("Location Code", rec."Transfer-from Code");
        // LotNoList := '';
        // if ItemLedgEntry.FindSet() then begin
        //     repeat
        //         if ItemLedgEntry."Lot No." <> '' then begin
        //             if LotNoList = '' then
        //                 LotNoList := ItemLedgEntry."Lot No."
        //             else
        //                 LotNoList := LotNoList + '|' + ItemLedgEntry."Lot No.";
        //         end;
        //     until ItemLedgEntry.Next() = 0;
        // end;

        LotNoList := '';
        transfertracking.Reset();
        transfertracking.SetRange("Document No.", rec."Document No.");
        transfertracking.SetRange("Source Line No.", rec."Line No.");
        if transfertracking.FindSet() then begin
            repeat
                if transfertracking."Lot No." <> '' then begin
                    if LotNoList = '' then
                        LotNoList := transfertracking."Lot No."
                    else
                        LotNoList := LotNoList + '|' + transfertracking."Lot No.";
                end;
            until transfertracking.Next() = 0;
        end;


        WharehouseEntry.Reset();
        WharehouseEntry.SetRange("Item No.", rec."Item No.");
        WharehouseEntry.SetRange("Location Code", rec."Transfer-from Code");
        WharehouseEntry.SetRange("Bin Code", rec."Transfer-from Bin Code");
        // WharehouseEntry.SetRange("Entry Type", WharehouseEntry."Entry Type"::"Positive Adjmt.");
        if LotNoList <> '' then
            WharehouseEntry.SetFilter("Lot No.", LotNoList);
        if WharehouseEntry.FindSet() then begin
            //tecsa VK 11.10.2024
            WharehouseEntry.CalcSums(Quantity);
            //tecsa VK 11.10.2024
            availableBinQty := availableBinQty + WharehouseEntry.Quantity;
        end;

        if availableBinQty >= rec."Qty. to Ship" then begin
            IsBinQtyAvailable := true;
            exit(true);
        end;

    end;

    procedure ShouldDeleteOneTransferOrder(var TransferToBinLineRec: Record "Transfer To Bin Line"): Boolean
    var
        ShouldDelete: Boolean;
    begin
        if TransferToBinLineRec.Find('-') then
            repeat
                if (TransferToBinLineRec.Quantity <> TransferToBinLineRec."Qty. Shipped") then
                    exit(false);
            until TransferToBinLineRec.Next() = 0;

        exit(true);
    end;


    var

        ItemJournalLine: Record "Item Journal Line";
        // ItemJournalMgmt: Codeunit ItemJnlManagement;
        ItemJournalMgmt: Codeunit "Item Jnl.-Post Line";
        mfgSetup: Record "Manufacturing Setup";
        ItemJournalTemplate: Record "Item Journal Template";
        ItemJournalBatch: Record "Item Journal Batch";

        TrnsBinHdrRec: Record "Transfer To Bin Header";
        TrnsBinLineRec: Record "Transfer To Bin Line";
        UOM: Record "Item Unit of Measure";

        IsBinQtyAvailable: Boolean;
        IsPostSuccessfull: Boolean;
        SendForPosting: boolean;
        PostingDocNo: code[20];
        InvSetup: Record "Inventory Setup";





}
