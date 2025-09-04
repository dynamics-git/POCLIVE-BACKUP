codeunit 50401 "Inspection Data Sheets"
{
    // version QC1.00

    //  Software Technologies
    // -----------------------------------------
    // Project : Quality Control Addon
    // ASRK: Sivaramakrishna.A
    // QC1.00.00
    // No. Sign          Dev     Date            Description
    // --------------------------------------------------------------------------
    // 01  QC1.00.00     GB   07-20-09  New CodeUnit.
    // 02  QC1.00.00          06-17-2011  Added VAR(Item),code at Function(InsertInspectionDataHeader)
    // Vendor Quality to be checked for before inspection
    // 
    // 
    // 03  NAV2013          ASRK    14-Nov-2012     New Code added into InitInspecHeader()  For NAV 7

    TableNo = "Inspection Lot";

    trigger OnRun();
    begin
        TESTFIELD("Lot No.");
        if "Inspect. Data Sheet Created" then
            if not CONFIRM(Text001, false, "Lot No.") then
                exit;
        PurchRcptLine.GET("Document No.", "Purch. Line No.");
        PurchRcptHeader.SETRANGE("No.", "Document No.");
        PurchRcptHeader.FIND('-');
        InspLot.COPY(Rec);
        InitInspectionHeader(InspectionType::"Purchase Lot");
        InsertInspectionDataHeader;

        if not CheckVendorQualityApproval(PurchRcptLine, true) then
            exit;
        "Inspect. Data Sheet Created" := true;
        MODIFY;
        MESSAGE(Text000);
    end;

    var
        Type: Text;
        InspectionWB: code[20];
        transRecptLine: Record "Transfer Receipt Line";
        transrcptHeader: Record "Transfer Header";
        QualitySetup: Record "Quality Control Setup";
        Item: Record Item;
        SpecLine: Record "Specification Line";
        PurchRcptHeader: Record "Purch. Rcpt. Header";
        PurchRcptLine: Record "Purch. Rcpt. Line";
        PurchHeader: Record "Purchase Header";
        TransHeader: Record "Transfer Header";
        TransTobinHeader: Record "Transfer To Bin Header";
        TransLine: Record "Transfer Line";
        TransferToBinLine: Record "Transfer To Bin Line";
        PurchLine: Record "Purchase Line";
        InspLot: Record "Inspection Lot";
        ProdOrderLine: Record "Prod. Order Line";
        InspectDataHeader: Record "Inspection Datasheet Header";
        ProdOrderRoutingLine: Record "Prod. Order Routing Line";
        InspectDataLine: Record "Inspection Datasheet Line";
        InspectionReceipt: Record "Inspection Receipt Header";
        ItemLedgEntry: Record "Item Ledger Entry";
        ItemLedgEntry1: Record "Quality Item Ledger Entry";
        NoSeriesMgt: Codeunit NoSeriesManagement;
        SampPlanCode: Code[20];
        Samplesize: Integer;
        InspectLineNo: Integer;
        Text000: Label 'Inspection Data Sheets created successfully.';
        Text00001: Label 'Inspection Data Sheets %1 created successfully.';
        Text001: Label 'Inspection Data Sheets already exits for the Lot No. %1.\Do you want to create Inpection Data Sheets again?';
        InspectionType: Option Purchase,"Purchase Lot",Rework,"Production Order","Purchase Before Inspection",Calibration,ReturnOrder,"Return Order Lot";
        QCSetupRead: Boolean;
        Flag: Boolean;
        Text002: Label 'Do you want to create Inspection Data Sheets for Rework Quantity %1?';
        LotMin: Decimal;
        LotMax: Decimal;
        AllowableDefects: Decimal;
        SamplingSize: Decimal;
        Text003: Label 'There is nothing to create Inspection Data Sheets.';
        Text004: Label 'Inspection Data Sheets are created for %1 Purchase Lines.';
        ProdOrderLine1: Record "Prod. Order Line";
        Text005: Label 'Purchase Order No. does not exist.';
        Text006: Label 'Sample Plan %1 is out of range for the Lot %2.';
        Text007: Label 'Vendor Quality Approval exists.Do you want to create Inspection Lines?';
        "--Return Order  ----": Integer;
        ReturnReceiptHeader: Record "Return Receipt Header";
        ReturnReceiptLine: Record "Return Receipt Line";
        "---RTOQC1.0--": Integer;
        ItemjournalLine: Record "Item Journal Line";
        ShmtEntryNo: Integer;

    procedure "CreatePur.LineInspectDataSheet"(PurchRcptHeader2: Record "Purch. Rcpt. Header"; PurchRcptLine2: Record "Purch. Rcpt. Line");
    begin
        PurchRcptHeader.COPY(PurchRcptHeader2);
        PurchRcptLine.COPY(PurchRcptLine2);
        if not CheckVendorQualityApproval(PurchRcptLine, true) then
            exit;
        if PurchRcptLine."Item Rcpt. Entry No." = 0 then
            CreateLotTrackInspectDataSheet(PurchRcptLine2)
        else begin
            InitInspectionHeader(InspectionType::Purchase);
            InsertInspectionDataHeader;
            ItemLedgEntry.GET(PurchRcptLine."Item Rcpt. Entry No.");
            ItemLedgEntry1.INIT;
            ItemLedgEntry1.TRANSFERFIELDS(ItemLedgEntry);
            ItemLedgEntry1.Accept := false;//aadya
            ItemLedgEntry1.INSERT;
        end;
        MESSAGE(Text000);
    end;

    procedure CreatePurLineInspectDataSheet(PurchHeader2: Record "Purchase Header"; var PurchLine2: Record "Purchase Line");
    begin
        PurchHeader.COPY(PurchHeader2);
        PurchLine.COPY(PurchLine2);
        InitInspectionHeader(InspectionType::"Purchase Before Inspection");
        InsertInspectionDataHeader;
        PurchLine2."Qty. Sent to Quality" := PurchLine2."Qty. Sent to Quality" + PurchLine2."Qty. Sending to Quality";
        PurchLine2."Qty. Sending to Quality" := 0;
        PurchLine2.MODIFY;
        MESSAGE(Text000);

    end;


    /// TMY /ADARSH / 23-05-24
    procedure CreateTransLineInspectDataSheet(Transorder2: Record "Transfer Header"; var TransLine2: Record "Transfer Line");
    begin
        TransHeader.COPY(Transorder2);
        TransLine.COPY(TransLine2);
        InitInspectionHeaderTO(InspectionType::"Purchase Before Inspection");
        InsertInspectionDataHeader;
        // TransLine2."Qty. Sent to Quality" := TransLine2."Qty. Sent to Quality" + TransLine2."Qty. Sending to Quality";
        // PurchLine2."Qty. Sending to Quality" := 0;
        // PurchLine2.MODIFY;
        MESSAGE(Text000);

    end;

    // TMY Adarsh 20-7-24
    procedure CreateTransToBinLineInspectDataSheet(Transorder2: Record "Transfer To Bin Header"; var TransLine2: Record "Transfer To Bin Line");
    begin
        TransTobinHeader.COPY(Transorder2);
        TransferToBinLine.COPY(TransLine2);
        InitInspectionHeaderTObin(InspectionType::"Purchase Before Inspection");
        InsertInspectionDataHeader;
        // TransLine2."Qty. Sent to Quality" := TransLine2."Qty. Sent to Quality" + TransLine2."Qty. Sending to Quality";
        // PurchLine2."Qty. Sending to Quality" := 0;
        // PurchLine2.MODIFY;
        MESSAGE(Text000);

    end;
    // TMY Adarsh 20-7-24


    procedure CreateTripLineInspectDataSheet(SalesTripQC: Record "Sales Trip Planner QC");
    begin
        if SalesTripQC2.Get(SalesTripQC."Document No.", SalesTripQC."Booking No.", SalesTripQC."Call-Off No.", SalesTripQC."Entry No.") then;
        SalesTripQC2."Qty. Sent to Quality" := SalesTripQC2."Qty. Sent to Quality" + SalesTripQC2."Qty. Sending to Quality";
        SalesTripQC2."Qty. Sending to Quality" := 0;
        SalesTripQC2.MODIFY;
        // MESSAGE(Text000);
    end;

    procedure CreateLotTrackInspectDataSheet(PurchRcptLine2: Record "Purch. Rcpt. Line");
    var
        InspectLot: Record "Inspection Lot";
    begin
        if PurchRcptLine."Quality Before Receipt" then
            exit;
        PurchRcptLine.COPY(PurchRcptLine2);
        PurchRcptHeader.GET(PurchRcptLine2."Document No.");
        CopyItemTrackingLots(PurchRcptLine2);
        InspectLot.SETRANGE("Document No.", PurchRcptLine2."Document No.");
        InspectLot.SETRANGE("Purch. Line No.", PurchRcptLine2."Line No.");
        if InspectLot.FIND('-') then
            repeat
                InspLot.COPY(InspectLot);
                InitInspectionHeader(InspectionType::"Purchase Lot");
                InsertInspectionDataHeader;
                InspectLot."Inspect. Data Sheet Created" := true;
                InspectLot.MODIFY;
            until InspectLot.NEXT = 0;
    end;

    procedure CreateReworkInspectDataSheets(var InspectReceipt: Record "Inspection Receipt Header");
    begin
        InspectReceipt.TESTFIELD("Qty. to Receive(Rework)");
        InspectReceipt."Last Rework Level" := InspectReceipt."Rework Level" - 1;
        if InspectReceipt."Last Rework Level" < 0 then
            InspectReceipt."Last Rework Level" := 0;
        InspectReceipt."Rework Inspect DS Created" := true;
        InspectReceipt.MODIFY;
        if InspectReceipt."Source Type" = InspectReceipt."Source Type"::"In Bound" then begin
            if InspectReceipt."Quality Before Receipt" then begin
                if not PurchLine.GET(PurchLine."Document Type"::Order, InspectReceipt."Order No.", InspectReceipt."Purch Line No") then
                    ERROR(Text005);
                PurchHeader.GET(PurchHeader."Document Type"::Order, InspectReceipt."Order No.");
            end else begin
                PurchRcptLine.GET(InspectReceipt."Receipt No.", InspectReceipt."Purch Line No");
                PurchRcptHeader.SETRANGE("No.", InspectReceipt."Receipt No.");
                PurchRcptHeader.FIND('-')
            end;
        end else begin
            if InspectReceipt."In Process" then
                ProdOrderRoutingLine.GET(ProdOrderRoutingLine.Status::Released, InspectReceipt."Prod. Order No.",
                  InspectReceipt."Routing Reference No.", InspectReceipt."Routing No.", InspectReceipt."Operation No.")
            else
                ProdOrderLine.GET(ProdOrderLine.Status::Released, InspectReceipt."Prod. Order No.", InspectReceipt."Prod. Order Line");
        end;
        InspectionReceipt := InspectReceipt;
        InitInspectionHeader(InspectionType::Rework);
        InspectDataHeader."Rework Level" := InspectReceipt."Rework Level" + 1;
        InsertInspectionDataHeader;
        MESSAGE(Text000);
    end;

    procedure CreateProdLineInspectDataSheet(var ProdOrderLine2: Record "Prod. Order Line");
    var
        InspDS: Record "Inspection Datasheet Header";
    begin
        //TMY / AYAN / 241224 / adding blank check on source type
        IF (ProdOrderLine2."WIP Source Type" = ProdOrderLine2."WIP Source Type"::" ") OR (ProdOrderLine2."QC Type" = ProdOrderLine2."QC Type"::" ") then
            Error('Spec Type/QC Type cannot be blank!');
        // ProdOrderLine2.TESTFIELD("WIP QC Enabled", true); // TMY Adarsh // 13-8-24 , [was not allwoing to post cost production journal if it was true.]
        ProdOrderLine2.TESTFIELD("Freequency No. Sending to Quality");
        ProdOrderLine2.TestField(Quantity);
        ProdOrderLine2.TestField("Plant Code");
        ProdOrderLine2.TestField("Section Code");
        ProdOrderLine2.TestField("Inspection Time");
        ProdOrderLine2.TestField("QC Type");
        ProdOrderLine := ProdOrderLine2;
        InitInspectionHeader(InspectionType::"Production Order");
        InsertInspectionDataHeader;
        ProdOrderLine2."Freequency No. Sent to Quality" := ProdOrderLine2."Freequency No. Sent to Quality" +
                                                       ProdOrderLine2."Freequency No. Sending to Quality";
        ProdOrderLine2."Freequency No. Sending to Quality" := 0;
        ProdOrderLine2.MODIFY;
        InspDS.Reset();
        InspDS.SetRange("Prod. Order No.", ProdOrderLine2."Prod. Order No.");
        IF InspDS.FindLast() then
            MESSAGE(Text00001, InspDS."No.")
        Else
            MESSAGE(Text000);
    end;

    procedure CreateInprocInspectDataSheet(var ProdOrderRoutingLine2: Record "Prod. Order Routing Line");
    begin
        with ProdOrderRoutingLine2 do begin
            if not "QC Enabled" then
                exit;
            TESTFIELD("Sub Assembly");
            TESTFIELD("Spec ID");
            TESTFIELD("Qty. to Produce");
            ProdOrderRoutingLine := ProdOrderRoutingLine2;
            InitInspectionHeader(InspectionType::"Production Order");
            InsertInspectionDataHeader;
            "Quantity Produced" := "Quantity Produced" + "Qty. to Produce";
            "Quantity Sent to Quality" := "Quantity Produced";
            if Quantity - "Quantity Produced" > 0 then
                "Qty. to Produce" := Quantity - "Quantity Produced"
            else
                "Qty. to Produce" := 0;
            ProdOrderRoutingLine2.MODIFY;
        end;
        MESSAGE(Text000);
    end;


    // TMY / ADARSH / 23-5-24
    procedure InitInspectionHeaderTO(InspectionType: Option Purchase,"Purchase Lot",Rework,"Production Order","Purchase Before Inspection",Calibration,ReturnOrder,"Return Order Lot");
    var
        TransfOrder: Record "Transfer Header";
        ItemLedgerEntry: Record "Item Ledger Entry";
        DeliveryReceipt: Record "Delivery/Receipt Entry";
        WbIntegration: Record "WB Integration API Table";

    begin
        QCSetup;
        QualitySetup.TESTFIELD("Inspection Datasheet Nos.");

        InspectDataHeader.INIT;
        InspectDataHeader."Created By" := USERID;
        InspectDataHeader."Created Date" := WORKDATE;
        // InspectDataHeader."Created Time" := TIME;

        if InspectionType = InspectionType::"Purchase Before Inspection" then begin
            InspectDataHeader.Description := TransfOrder."Transfer-to Code";
            InspectDataHeader."Receipt No." := '';
            // InspectDataHeader."Sales Order No." := PurchHeader."No.";
            // InspectDataHeader."Purchase Order No." := PurchHeader."No."; //TMY/Samia//Bug 184
            WbIntegration.Reset();
            WbIntegration.SetRange("DocumentNo.", TransHeader."No.");
            WbIntegration.SetRange("Inspection Created", false);
            if WbIntegration.FindLast() then begin
                InspectDataHeader."Transfer Order No." := WbIntegration."DocumentNo.";
                InspectDataHeader."WB Ticket No" := WbIntegration."WB Ticket No.";
                InspectDataHeader."Vehicle No" := WbIntegration."Vehicle/Equipment No.";

                // InspectDataHeader.Quantity := WbIntegration."Original Quantity";
            end;
            InspectDataHeader."Posting Date" := TransHeader."Posting Date";
            // InspectDataHeader."Document Creation Date & Time" := System.CreateDateTime(Today, Time); //TMY // ADARSH / Not Required
            InspectDataHeader."Document Date" := TransLine."Shipment Date";
            InspectDataHeader."TO Line No." := TransLine."Line No.";

            // InspectDataHeader."Vendor No." := TransHeader."Buy-from Vendor No.";
            // InspectDataHeader."Vendor Name" := TransHeader."Buy-from Vendor Name";
            // InspectDataHeader."Vendor Name 2" := TransHeader."Buy-from Vendor Name 2";
            // InspectDataHeader.Address := TransHeader."Buy-from Address";
            // InspectDataHeader."Address 2" := TransHeader."Buy-from Address 2";
            // InspectDataHeader."Contact Person" := TransHeader."Buy-from Contact";
            // InspectDataHeader.Location := TransLine."Location Code";
            InspectDataHeader."Source Type" := InspectDataHeader."Source Type"::"In Bound";
            InspectDataHeader.Validate("Item No.", TransLine."Item No.");
            InspectDataHeader."Item Description" := TransLine.Description;
            // InspectDataHeader."External Document No." := PurchHeader."Vendor Shipment No.";
            InspectDataHeader."Unit of Measure Code" := TransLine."Unit of Measure Code";
            InspectDataHeader.Description := TransLine.Description;
            // InspectDataHeader."Spec Version" := tra."Spec Version";
            InspectDataHeader.Quantity := TransLine."Quantity";
            CheckSpecCertified(TransLine."Spec ID");
            InspectDataHeader."Spec ID" := TransLine."Spec ID";
            InspectDataHeader."WB Ticket No" := TransLine."WB Ticket No.";
            InspectDataHeader."Transfer Order No." := TransLine."Document No.";

            InspectDataHeader."Vehicle No" := TransLine."Vehicle/Equipment No.";

            // InspectDataHeader."Purch. Line No" := PurchLine."Line No.";
            // InspectDataHeader."Quality Before Receipt" := true;
            // InspectDataHeader."Qty. per Unit of Measure" := PurchRcptLine."Qty. per Unit of Measure";
            // InspectDataHeader."Base Unit of Measure" := Item."Base Unit of Measure";
            // InspectDataHeader."Quantity (Base)" := PurchLine."Quantity (Base)";
            //
            if Item.GET(TransLine."Item No.") then;
            InspectDataHeader."Description 2" := TransLine."Description 2";
            InspectDataHeader."Base Unit of Measure" := Item."Base Unit of Measure";
            InspectDataHeader."Quantity(Base)" := ROUND(InspectDataHeader.Quantity * InspectDataHeader."Qty. per Unit of Measure", 0.00001);
            //


            //NAV2013
            // InspectDataHeader."Shortcut Dimension 1 Code" := PurchRcptLine."Shortcut Dimension 1 Code";
            // InspectDataHeader."Shortcut Dimension 2 Code" := PurchRcptLine."Shortcut Dimension 2 Code";
            // InspectDataHeader."Dimension Set ID" := PurchRcptLine."Dimension Set ID";
            //NAV2013

            // QualitySetup.TESTFIELD("Purchase Consignment No.");
            // InspectDataHeader."Purchase Consignment No." := NoSeriesMgt.GetNextNo(QualitySetup."Purchase Consignment No.", 0D, true);
        end;

    end;

    // TMY / ADARSH / 23-5-24

    // TMY Adarsh / 20-7-24

    procedure InitInspectionHeaderTObin(InspectionType: Option Purchase,"Purchase Lot",Rework,"Production Order","Purchase Before Inspection",Calibration,ReturnOrder,"Return Order Lot");
    var
        TransfOrder: Record "Transfer To Bin Header";
        ItemLedgerEntry: Record "Item Ledger Entry";
        DeliveryReceipt: Record "Delivery/Receipt Entry";
        WbIntegration: Record "WB Integration API Table";

    begin
        QCSetup;
        QualitySetup.TESTFIELD("Inspection Datasheet Nos.");

        InspectDataHeader.INIT;
        InspectDataHeader."Created By" := USERID;
        InspectDataHeader."Created Date" := WORKDATE;
        // InspectDataHeader."Created Time" := TIME;

        if InspectionType = InspectionType::"Purchase Before Inspection" then begin
            InspectDataHeader.Description := TransfOrder."Transfer-to Code";
            InspectDataHeader."Receipt No." := '';
            // InspectDataHeader."Sales Order No." := PurchHeader."No.";
            // InspectDataHeader."Purchase Order No." := PurchHeader."No."; //TMY/Samia//Bug 184
            WbIntegration.Reset();
            WbIntegration.SetRange("DocumentNo.", TransTobinHeader."No.");
            WbIntegration.SetRange("Inspection Created", false);
            if WbIntegration.FindLast() then begin
                InspectDataHeader."Transfer To Bin No." := WbIntegration."DocumentNo.";
                InspectDataHeader."WB Ticket No" := WbIntegration."WB Ticket No.";
                InspectDataHeader."Vehicle No" := WbIntegration."Vehicle/Equipment No.";
                // InspectDataHeader.Quantity := WbIntegration."Original Quantity";
            end;
            InspectDataHeader."Posting Date" := TransTobinHeader."Posting Date";
            // InspectDataHeader."Document Creation Date & Time" := System.CreateDateTime(Today, Time); //TMY // ADARSH / Not Required
            InspectDataHeader."Document Date" := TransferToBinLine."Shipment Date";
            InspectDataHeader."Transfer To Bin Line No." := TransferToBinLine."Line No.";
            // InspectDataHeader."Vendor No." := TransHeader."Buy-from Vendor No.";
            // InspectDataHeader."Vendor Name" := TransHeader."Buy-from Vendor Name";
            // InspectDataHeader."Vendor Name 2" := TransHeader."Buy-from Vendor Name 2";
            // InspectDataHeader.Address := TransHeader."Buy-from Address";
            // InspectDataHeader."Address 2" := TransHeader."Buy-from Address 2";
            // InspectDataHeader."Contact Person" := TransHeader."Buy-from Contact";
            // InspectDataHeader.Location := TransLine."Location Code";
            InspectDataHeader."Source Type" := InspectDataHeader."Source Type"::"In Bound";
            InspectDataHeader.Validate("Item No.", TransferToBinLine."Item No.");
            InspectDataHeader."Item Description" := TransferToBinLine.Description;
            // InspectDataHeader."External Document No." := PurchHeader."Vendor Shipment No.";
            InspectDataHeader."Unit of Measure Code" := TransferToBinLine."Base Unit of Measure Code";
            InspectDataHeader.Description := TransferToBinLine.Description;
            // InspectDataHeader."Spec Version" := tra."Spec Version";
            InspectDataHeader.Quantity := TransferToBinLine."Quantity";
            CheckSpecCertified(TransferToBinLine."Spec ID");
            InspectDataHeader."Spec ID" := TransferToBinLine."Spec ID";
            InspectDataHeader."WB Ticket No" := TransferToBinLine."WB Ticket No.";
            InspectDataHeader."Transfer To Bin No." := TransferToBinLine."Document No.";
            InspectDataHeader."Vehicle No" := TransferToBinLine."Vehicle/Equipment No.";

            // InspectDataHeader."Purch. Line No" := PurchLine."Line No.";
            // InspectDataHeader."Quality Before Receipt" := true;
            // InspectDataHeader."Qty. per Unit of Measure" := PurchRcptLine."Qty. per Unit of Measure";
            // InspectDataHeader."Base Unit of Measure" := Item."Base Unit of Measure";
            // InspectDataHeader."Quantity (Base)" := PurchLine."Quantity (Base)";
            //
            if Item.GET(TransferToBinLine."Item No.") then;
            InspectDataHeader."Description 2" := TransferToBinLine."Description 2";
            InspectDataHeader."Base Unit of Measure" := Item."Base Unit of Measure";
            InspectDataHeader."Quantity(Base)" := ROUND(InspectDataHeader.Quantity * InspectDataHeader."Qty. per Unit of Measure", 0.00001);
            //


            //NAV2013
            // InspectDataHeader."Shortcut Dimension 1 Code" := PurchRcptLine."Shortcut Dimension 1 Code";
            // InspectDataHeader."Shortcut Dimension 2 Code" := PurchRcptLine."Shortcut Dimension 2 Code";
            // InspectDataHeader."Dimension Set ID" := PurchRcptLine."Dimension Set ID";
            //NAV2013

            // QualitySetup.TESTFIELD("Purchase Consignment No.");
            // InspectDataHeader."Purchase Consignment No." := NoSeriesMgt.GetNextNo(QualitySetup."Purchase Consignment No.", 0D, true);
        end;

    end;


    // TMY Adarsh / 20-7-24

    procedure InitInspectionHeader(InspectionType: Option Purchase,"Purchase Lot",Rework,"Production Order","Purchase Before Inspection",Calibration,ReturnOrder,"Return Order Lot");
    var
        ItemLedgerEntry: Record "Item Ledger Entry";
        DeliveryReceipt: Record "Delivery/Receipt Entry";
        WbIntegration: Record "WB Integration API Table";
        ProdHeader: Record "Production Order";
        CallOff: Record "SalesCall-offHdr_POC-Log_Shp";
    begin
        QCSetup;
        QualitySetup.TESTFIELD("Inspection Datasheet Nos.");

        InspectDataHeader.INIT;
        InspectDataHeader."Created By" := USERID;
        InspectDataHeader."Created Date" := WORKDATE;
        // InspectDataHeader."Created Time" := TIME;

        //TMY / AYAN / 241224 / flowing newly added fields.
        InspectDataHeader."Prod. Date" := ProdOrderLine."Starting Date";
        InspectDataHeader."Feed Tank" := ProdOrderLine."Feed Tank";
        InspectDataHeader."Discharge Tank" := ProdOrderLine."Discharge Tank";
        InspectDataHeader.Feed := ProdOrderLine.Feed;
        InspectDataHeader.Fraction := ProdOrderLine.Fraction;
        InspectDataHeader."Product Code" := ProdOrderLine."Product Code";


        if InspectionType = InspectionType::Purchase then begin
            InspectDataHeader.Description := PurchRcptHeader."Buy-from Vendor No.";
            InspectDataHeader."Receipt No." := PurchRcptHeader."No.";
            // InspectDataHeader."Document Creation Date & Time" := System.CreateDateTime(Today, Time); //TMY // ADARSH / Not Required

            // InspectDataHeader."Sales Order No." := PurchRcptHeader."Order No.";
            InspectDataHeader."Purchase Order No." := PurchRcptHeader."Order No."; //TMY/Samia//Bug 184
            InspectDataHeader."Posting Date" := PurchRcptHeader."Posting Date";
            InspectDataHeader."Document Date" := PurchRcptHeader."Document Date";
            InspectDataHeader."Vendor No." := PurchRcptHeader."Buy-from Vendor No.";
            InspectDataHeader."Vendor Name" := PurchRcptHeader."Buy-from Vendor Name";
            InspectDataHeader."Vendor Name 2" := PurchRcptHeader."Buy-from Vendor Name 2";
            InspectDataHeader.Address := PurchRcptHeader."Buy-from Address";
            InspectDataHeader."Address 2" := PurchRcptHeader."Buy-from Address 2";
            InspectDataHeader."Contact Person" := PurchRcptHeader."Buy-from Contact";
            InspectDataHeader.Location := PurchRcptLine."Location Code";
            InspectDataHeader."Item Ledger Entry No." := PurchRcptLine."Item Rcpt. Entry No.";
            InspectDataHeader."Source Type" := InspectDataHeader."Source Type"::"In Bound";
            if Item.GET(PurchRcptLine."No.") then;
            InspectDataHeader."External Document No." := PurchRcptHeader."Vendor Shipment No.";
            InspectDataHeader."Unit of Measure Code" := PurchRcptLine."Unit of Measure Code";
            InspectDataHeader."Spec Version" := PurchRcptLine."Spec Version";
            InspectDataHeader."Qty. per Unit of Measure" := PurchRcptLine."Qty. per Unit of Measure";
            InspectDataHeader."Base Unit of Measure" := Item."Base Unit of Measure";
            InspectDataHeader."Quantity (Base)" := PurchRcptLine."Quantity (Base)";
            if InspectDataHeader."Item Ledger Entry No." = 0 then
                InspectDataHeader."Item Tracking Exists" := true;
            InspectDataHeader.Validate("Item No.", PurchRcptLine."No.");
            InspectDataHeader."Item Description" := PurchRcptLine.Description;
            InspectDataHeader.Quantity := PurchRcptLine.Quantity;
            CheckSpecCertified(PurchRcptLine."Spec ID");
            InspectDataHeader."Spec ID" := PurchRcptLine."Spec ID";
            InspectDataHeader."Purch. Line No" := PurchRcptLine."Line No.";
            //NAV2013
            InspectDataHeader."Shortcut Dimension 1 Code" := PurchRcptLine."Shortcut Dimension 1 Code";
            InspectDataHeader."Shortcut Dimension 2 Code" := PurchRcptLine."Shortcut Dimension 2 Code";
            InspectDataHeader."Dimension Set ID" := PurchRcptLine."Dimension Set ID";
            //NAV2013


        end else
            if InspectionType = InspectionType::"Purchase Before Inspection" then begin
                InspectDataHeader.Description := PurchHeader."Buy-from Vendor No.";
                InspectDataHeader."Receipt No." := '';
                // InspectDataHeader."Sales Order No." := PurchHeader."No.";
                // InspectDataHeader."Purchase Order No." := PurchHeader."No."; //TMY/Samia//Bug 184
                WbIntegration.Reset();
                WbIntegration.SetRange("DocumentNo.", PurchHeader."No.");
                WbIntegration.SetFilter("Inspection Created", '=%1', false);
                if WbIntegration.FindFirst() then begin
                    repeat
                        if WbIntegration."Inspection Created" = false then
                            InspectDataHeader."Purchase Order No." := WbIntegration."DocumentNo.";
                        InspectDataHeader."WB Ticket No" := WbIntegration."WB Ticket No.";
                        InspectDataHeader."Vehicle No" := WbIntegration."Vehicle/Equipment No.";
                    // InspectDataHeader.Quantity := WbIntegration."Original Quantity";
                    until WbIntegration.Next() = 0;
                end
                else
                    InspectDataHeader."Transfer Order No." := WbIntegration."DocumentNo.";
                // InspectDataHeader."Document Creation Date & Time" := System.CreateDateTime(Today, Time); //TMY // ADARSH / Not Required
                InspectDataHeader."Posting Date" := PurchHeader."Posting Date";
                InspectDataHeader."Document Date" := PurchHeader."Document Date";
                InspectDataHeader."Vendor No." := PurchHeader."Buy-from Vendor No.";
                InspectDataHeader."Vendor Name" := PurchHeader."Buy-from Vendor Name";
                InspectDataHeader."Vendor Name 2" := PurchHeader."Buy-from Vendor Name 2";
                InspectDataHeader.Address := PurchHeader."Buy-from Address";
                InspectDataHeader."Address 2" := PurchHeader."Buy-from Address 2";
                InspectDataHeader."Contact Person" := PurchHeader."Buy-from Contact";
                InspectDataHeader.Location := PurchLine."Location Code";
                InspectDataHeader."Source Type" := InspectDataHeader."Source Type"::"In Bound";
                InspectDataHeader.Validate("Item No.", PurchLine."No.");
                InspectDataHeader."Item Description" := PurchLine.Description;
                InspectDataHeader."External Document No." := PurchHeader."Vendor Shipment No.";
                InspectDataHeader."Unit of Measure Code" := PurchLine."Unit of Measure Code";
                InspectDataHeader."Spec Version" := PurchLine."Spec Version";
                // InspectDataHeader.Quantity := PurchLine."Qty. Sending to Quality";
                InspectDataHeader.Quantity := PurchLine.Quantity;

                CheckSpecCertified(PurchLine."Spec ID");
                InspectDataHeader."Spec ID" := PurchLine."Spec ID";
                InspectDataHeader."Purch. Line No" := PurchLine."Line No.";
                // TMY Adarsh 16-7-24
                InspectDataHeader."WB Ticket No" := PurchLine."WB Ticket No.";
                InspectDataHeader."Purchase Order No." := PurchLine."Document No.";
                InspectDataHeader."Vehicle No" := PurchLine."Vehicle/Equipment No.";
                // TMY Adarsh 16-7-24

                InspectDataHeader."Quality Before Receipt" := true;
                InspectDataHeader."Qty. per Unit of Measure" := PurchRcptLine."Qty. per Unit of Measure";
                InspectDataHeader."Base Unit of Measure" := Item."Base Unit of Measure";
                InspectDataHeader."Quantity (Base)" := PurchLine."Quantity (Base)";
                //
                if Item.GET(PurchLine."No.") then;
                InspectDataHeader."Description 2" := PurchLine."Description 2";
                InspectDataHeader."Base Unit of Measure" := Item."Base Unit of Measure";
                InspectDataHeader."Quantity(Base)" := ROUND(InspectDataHeader.Quantity * InspectDataHeader."Qty. per Unit of Measure", 0.00001);
                //


                //NAV2013
                InspectDataHeader."Shortcut Dimension 1 Code" := PurchRcptLine."Shortcut Dimension 1 Code";
                InspectDataHeader."Shortcut Dimension 2 Code" := PurchRcptLine."Shortcut Dimension 2 Code";
                InspectDataHeader."Dimension Set ID" := PurchRcptLine."Dimension Set ID";
                //NAV2013

                QualitySetup.TESTFIELD("Purchase Consignment No.");
                InspectDataHeader."Purchase Consignment No." := NoSeriesMgt.GetNextNo(QualitySetup."Purchase Consignment No.", 0D, true);

                // SROQC1.0 >>
            end else
                if InspectionType = InspectionType::ReturnOrder then begin//
                    InspectDataHeader.Description := ReturnReceiptHeader."Sell-to Customer No.";
                    InspectDataHeader."Posted Sales Return Order  No." := ReturnReceiptHeader."No.";
                    InspectDataHeader."Sales Return Order No." := ReturnReceiptHeader."Return Order No.";
                    InspectDataHeader."Sales Return Order Line No" := ReturnReceiptLine."Line No.";
                    InspectDataHeader."Document Type" := InspectDataHeader."Document Type"::"Return Order";
                    // InspectDataHeader."Document Creation Date & Time" := System.CreateDateTime(Today, Time); //TMY // ADARSH / Not Required

                    InspectDataHeader."Posting Date" := ReturnReceiptHeader."Posting Date";
                    InspectDataHeader."Document Date" := ReturnReceiptHeader."Document Date";
                    InspectDataHeader."Customer No." := ReturnReceiptHeader."Sell-to Customer No.";
                    InspectDataHeader."Customer Name" := ReturnReceiptHeader."Sell-to Customer Name";
                    InspectDataHeader."Customer Name 2" := ReturnReceiptHeader."Sell-to Customer Name 2";
                    InspectDataHeader."Customer Address" := ReturnReceiptHeader."Sell-to Address";
                    InspectDataHeader."Customer Address2" := ReturnReceiptHeader."Sell-to Address 2";
                    InspectDataHeader.Location := ReturnReceiptHeader."Location Code";

                    //ItemLedgEntry.SETRANGE("Document No.",ReturnReceiptLine."Document No.");
                    //IF ItemLedgEntry.FIND('-') THEN BEGIN
                    //  InspectDataHeader."Item Ledger Entry No." := ItemLedgEntry."Entry No.";
                    //END;
                    InspectDataHeader."Item Ledger Entry No." := ReturnReceiptLine."Item Rcpt. Entry No.";
                    InspectDataHeader."Source Type" := InspectDataHeader."Source Type"::"In Bound";
                    if Item.GET(ReturnReceiptLine."No.") then;
                    InspectDataHeader."External Document No." := ReturnReceiptHeader."External Document No.";
                    InspectDataHeader."Unit of Measure Code" := ReturnReceiptLine."Unit of Measure Code";
                    InspectDataHeader.Validate("Item No.", ReturnReceiptLine."No.");
                    InspectDataHeader."Item Description" := ReturnReceiptLine.Description;
                    InspectDataHeader.Quantity := ReturnReceiptLine.Quantity;
                    CheckSpecCertified(ReturnReceiptLine."Spec ID");
                    InspectDataHeader."Spec ID" := ReturnReceiptLine."Spec ID";
                    //NAV2013
                    InspectDataHeader."Shortcut Dimension 1 Code" := ReturnReceiptLine."Shortcut Dimension 1 Code";
                    InspectDataHeader."Shortcut Dimension 2 Code" := ReturnReceiptLine."Shortcut Dimension 2 Code";
                    InspectDataHeader."Dimension Set ID" := ReturnReceiptLine."Dimension Set ID";
                    //NAV2013

                    //SROQC1.0 <<
                end else
                    if InspectionType = InspectionType::"Return Order Lot" then begin//
                        InspectDataHeader.Description := ReturnReceiptHeader."Sell-to Customer No.";
                        InspectDataHeader."Posted Sales Return Order  No." := ReturnReceiptHeader."No.";
                        InspectDataHeader."Sales Return Order No." := ReturnReceiptHeader."Return Order No.";
                        InspectDataHeader."Sales Return Order Line No" := ReturnReceiptLine."Line No.";
                        InspectDataHeader."Document Type" := InspectDataHeader."Document Type"::"Return Order";
                        InspectDataHeader."Posting Date" := ReturnReceiptHeader."Posting Date";
                        InspectDataHeader."Document Date" := ReturnReceiptHeader."Document Date";
                        InspectDataHeader."Customer No." := ReturnReceiptHeader."Sell-to Customer No.";
                        InspectDataHeader."Customer Name" := ReturnReceiptHeader."Sell-to Customer Name";
                        InspectDataHeader."Customer Name 2" := ReturnReceiptHeader."Sell-to Customer Name 2";
                        InspectDataHeader."Customer Address" := ReturnReceiptHeader."Sell-to Address";
                        InspectDataHeader."Customer Address2" := ReturnReceiptHeader."Sell-to Address 2";
                        InspectDataHeader.Location := ReturnReceiptHeader."Location Code";
                        InspectDataHeader."Item Ledger Entry No." := ReturnReceiptLine."Item Rcpt. Entry No.";
                        InspectDataHeader."Source Type" := InspectDataHeader."Source Type"::"In Bound";
                        if Item.GET(ReturnReceiptLine."No.") then;
                        InspectDataHeader."External Document No." := ReturnReceiptHeader."External Document No.";
                        InspectDataHeader."Unit of Measure Code" := ReturnReceiptLine."Unit of Measure Code";
                        InspectDataHeader."Item No." := ReturnReceiptLine."No.";
                        InspectDataHeader."Item Description" := ReturnReceiptLine.Description;
                        InspectDataHeader.Quantity := ReturnReceiptLine.Quantity;
                        CheckSpecCertified(ReturnReceiptLine."Spec ID");
                        InspectDataHeader."Spec ID" := ReturnReceiptLine."Spec ID";
                        InspectDataHeader.Quantity := InspLot.Quantity;
                        //CheckSpecCertified(InspLot."Spec Id");
                        //InspectDataHeader."Spec ID" := InspLot."Spec Id";
                        InspectDataHeader."Sales Return Order Line No" := InspLot."Return Receipt Line No.";
                        InspectDataHeader."Lot No." := InspLot."Lot No.";
                        InspectDataHeader."Item Tracking Exists" := true;
                        //NAV2013
                        InspectDataHeader."Shortcut Dimension 1 Code" := ReturnReceiptLine."Shortcut Dimension 1 Code";
                        InspectDataHeader."Shortcut Dimension 2 Code" := ReturnReceiptLine."Shortcut Dimension 2 Code";
                        InspectDataHeader."Dimension Set ID" := ReturnReceiptLine."Dimension Set ID";
                        //NAV2013

                        //SROQC1.0 with item tracking

                    end else
                        if InspectionType = InspectionType::"Production Order" then begin
                            // InspectDataHeader."Source Type" := InspectDataHeader."Source Type"::WIP;
                            //TMY / AYAN / 201224 / flowing Prod Order Line WIP type in Inspec Datasheet header

                            // tmy/ adarsh/ source type from new filed QC type instaed of WIP source type / 17-6-25
                            // InspectDataHeader."Source Type" := ProdOrderLine."WIP Source Type";
                            // InspectDataHeader."Source Type" := ProdOrderLine."QC Type";
                            // tmy/ adarsh/ source type from new filed QC type instaed of WIP source type / 17-6-25

                            InspectDataHeader."Posting Date" := WORKDATE;
                            InspectDataHeader."Document Date" := WORKDATE;
                            if ProdOrderLine."Item No." <> '' then begin
                                ProdHeader.Reset();
                                ProdHeader.SetRange("No.", ProdOrderLine."Prod. Order No.");
                                if ProdHeader.FindFirst() then begin
                                    InspectDataHeader."Batch No." := ProdHeader."Batch No.";
                                end;
                                InspectDataHeader."Item No." := ProdOrderLine."Item No.";
                                // TMY ADARSH 19-8-24// Inserting Batch no in Inspection Line (for report Cos Coa)
                                // ProdOrderLine."Batch No." := InspectDataHeader."Batch No.";
                                // TMY ADARSH 19-8-24// Inserting Batch no in Inspection Line (for report Cos Coa)
                                InspectDataHeader."Item Description" := ProdOrderLine.Description;
                                // InspectDataHeader."Document Creation Date & Time" := System.CreateDateTime(Today, Time); //TMY // ADARSH / Not Required
                                InspectDataHeader."Unit of Measure Code" := ProdOrderLine."Unit of Measure Code";
                                InspectDataHeader."Spec Version" := ProdOrderLine."Spec Version Code";
                                // InspectDataHeader.Quantity := ProdOrderLine."Quantity Sending to Quality";
                                InspectDataHeader.Quantity := ProdOrderLine.Quantity;
                                InspectDataHeader."Source Type" := ConvertQCTypeToSourceType(ProdOrderLine."QC Type");

                                InspectDataHeader.Plant := ProdOrderLine."Plant Code";
                                InspectDataHeader.Section := ProdOrderLine."Section Code";
                                InspectDataHeader."Inspection Time" := ProdOrderLine."Inspection Time";
                                CheckSpecCertified(ProdOrderLine."WIP Spec ID");
                                InspectDataHeader."Spec ID" := ProdOrderLine."WIP Spec ID";
                                InspectDataHeader."Prod. Order No." := ProdOrderLine."Prod. Order No.";
                                InspectDataHeader."Prod. Order Line" := ProdOrderLine."Line No.";
                                InspectDataHeader."Routing No." := ProdOrderLine."Routing No.";
                                InspectDataHeader."Routing Reference No." := ProdOrderLine."Routing Reference No.";
                                InspectDataHeader.Location := ProdOrderLine."Location Code";
                                InspectDataHeader."Qty. per Unit of Measure" := PurchRcptLine."Qty. per Unit of Measure";
                                InspectDataHeader."Base Unit of Measure" := Item."Base Unit of Measure";
                                InspectDataHeader."Quantity (Base)" := PurchRcptLine."Quantity (Base)";
                                //TMY / AYAN /  / flowing spec id blanket and sales order no
                                InspectDataHeader."Blanket Sales Order No" := ProdHeader."Blanket Sales Order No";
                                InspectDataHeader."Sales Order No." := ProdHeader."Sales Order No";
                                InspectDataHeader."Sales Call-Off ID " := ProdHeader."Calloff ID";

                                CallOff.Reset();
                                CallOff.SetRange("Call-off ID", ProdHeader."Calloff ID");
                                if CallOff.FindFirst() then begin
                                    InspectDataHeader."Customer No." := CallOff."Customer No.";
                                    InspectDataHeader."Customer Name" := CallOff."Customer Name";
                                    InspectDataHeader."Customer Address" := CallOff."Ship To";
                                    InspectDataHeader."Customer Address2" := CallOff."Address 2";
                                    InspectDataHeader."Customer PO No." := CallOff."Customer PO";
                                    InspectDataHeader."Sales Line No" := CallOff."Sales Line No.";
                                end;
                                //
                                if Item.GET(ProdOrderLine."Item No.") then;
                                InspectDataHeader."Description 2" := ProdOrderLine."Description 2";
                                InspectDataHeader."Quantity(Base)" := ProdOrderLine."Quantity (Base)";
                                InspectDataHeader."Base Unit of Measure" := Item."Base Unit of Measure";
                                //NAV2013
                                InspectDataHeader."Shortcut Dimension 1 Code" := ProdOrderLine."Shortcut Dimension 1 Code";
                                InspectDataHeader."Shortcut Dimension 2 Code" := ProdOrderLine."Shortcut Dimension 2 Code";
                                InspectDataHeader."Dimension Set ID" := ProdOrderLine."Dimension Set ID";
                                //NAV2013

                                //

                            end else begin
                                InspectDataHeader."Sub Assembly Code" := ProdOrderRoutingLine."Sub Assembly";
                                InspectDataHeader."Sub Assembly Description" := ProdOrderRoutingLine."Sub Assembly Description";
                                InspectDataHeader."Unit of Measure Code" := ProdOrderRoutingLine."Sub Assembly UOM Code";
                                InspectDataHeader.Quantity := ProdOrderRoutingLine."Qty. to Produce";
                                InspectDataHeader."Prod. Order Line" := ProdOrderRoutingLine."Routing Reference No.";
                                CheckSpecCertified(ProdOrderRoutingLine."Spec ID");
                                InspectDataHeader."Spec ID" := ProdOrderRoutingLine."Spec ID";
                                InspectDataHeader."Prod. Order No." := ProdOrderRoutingLine."Prod. Order No.";
                                ProdOrderLine1.INIT;
                                ProdOrderLine1.SETRANGE("Prod. Order No.", InspectDataHeader."Prod. Order No.");
                                ProdOrderLine1.SETRANGE("Line No.", ProdOrderRoutingLine."Routing Reference No.");
                                if ProdOrderLine1.FIND('-') then begin
                                    InspectDataHeader.Validate("Item No.", ProdOrderLine1."Item No.");
                                    InspectDataHeader."Item Description" := ProdOrderLine1.Description;
                                    InspectDataHeader.Location := ProdOrderLine1."Location Code";
                                    InspectDataHeader."Quantity(Base)" := ProdOrderLine1."Quantity (Base)";


                                    if Item.GET(ProdOrderLine."Item No.") then;
                                    InspectDataHeader."Description 2" := ProdOrderLine."Description 2";
                                    //InspectDataHeader."Quantity(Base)" := ProdOrderLine."Quantity (Base)";
                                    InspectDataHeader."Base Unit of Measure" := Item."Base Unit of Measure";


                                end;
                                InspectDataHeader."Routing No." := ProdOrderRoutingLine."Routing No.";
                                InspectDataHeader."Routing Reference No." := ProdOrderRoutingLine."Routing Reference No.";
                                InspectDataHeader."Operation No." := ProdOrderRoutingLine."Operation No.";
                                InspectDataHeader."Operation Description" := ProdOrderRoutingLine.Description;
                                InspectDataHeader."In Process" := true;
                                //NAV2013
                                InspectDataHeader."Shortcut Dimension 1 Code" := ProdOrderLine1."Shortcut Dimension 1 Code";
                                InspectDataHeader."Shortcut Dimension 2 Code" := ProdOrderLine1."Shortcut Dimension 2 Code";
                                InspectDataHeader."Dimension Set ID" := ProdOrderLine1."Dimension Set ID";
                                //NAV2013

                            end;
                            QualitySetup.TESTFIELD("Production Batch No.");
                            InspectDataHeader."Production Batch No." := NoSeriesMgt.GetNextNo(QualitySetup."Production Batch No.", 0D, true);
                        end else
                            if InspectionType = InspectionType::"Purchase Lot" then begin
                                InspectDataHeader.Description := PurchRcptHeader."Buy-from Vendor No.";
                                InspectDataHeader."Receipt No." := PurchRcptHeader."No.";
                                // InspectDataHeader."Sales Order No." := PurchRcptHeader."Order No.";
                                InspectDataHeader."Purchase Order No." := PurchRcptHeader."Order No."; //TMY/Samia//Bug 184
                                InspectDataHeader."Posting Date" := PurchRcptHeader."Posting Date";
                                InspectDataHeader."Document Date" := PurchRcptHeader."Document Date";
                                InspectDataHeader."Vendor No." := PurchRcptHeader."Buy-from Vendor No.";
                                InspectDataHeader."Vendor Name" := PurchRcptHeader."Buy-from Vendor Name";
                                InspectDataHeader."Vendor Name 2" := PurchRcptHeader."Buy-from Vendor Name 2";
                                InspectDataHeader.Address := PurchRcptHeader."Buy-from Address";
                                InspectDataHeader."Address 2" := PurchRcptHeader."Buy-from Address 2";
                                InspectDataHeader."Contact Person" := PurchRcptHeader."Buy-from Contact";
                                InspectDataHeader.Location := PurchRcptLine."Location Code";
                                InspectDataHeader."Item Ledger Entry No." := PurchRcptLine."Item Rcpt. Entry No.";
                                InspectDataHeader."Source Type" := InspectDataHeader."Source Type"::"In Bound";
                                InspectDataHeader."External Document No." := PurchRcptHeader."Vendor Shipment No.";
                                InspectDataHeader."Unit of Measure Code" := PurchRcptLine."Unit of Measure Code";
                                InspectDataHeader."Spec Version" := PurchRcptLine."Spec Version";
                                //
                                if Item.GET(InspLot."Item No.") then;
                                //InspectDataHeader."Drawing No." := PurchRcptLine."Drawing No.";
                                //InspectDataHeader."Sub Operation No." := PurchRcptLine."Sub Operation No.";
                                InspectDataHeader."Description 2" := PurchRcptLine."Description 2";
                                InspectDataHeader."Base Unit of Measure" := Item."Base Unit of Measure";
                                //InspectDataHeader."Quantity(Base)" := PurchRcptLine."Quantity (Base)";
                                InspectDataHeader."Item Tracking Exists" := true;
                                InspectDataHeader."Quality Before Receipt" := false;
                                InspectDataHeader.Validate("Item No.", InspLot."Item No.");
                                InspectDataHeader."Item Description" := InspLot."Item Description";
                                InspectDataHeader.Quantity := InspLot.Quantity;
                                CheckSpecCertified(InspLot."Spec ID");
                                InspectDataHeader."Spec ID" := InspLot."Spec ID";
                                InspectDataHeader."Purch. Line No" := InspLot."Purch. Line No.";
                                InspectDataHeader."Lot No." := InspLot."Lot No.";
                                InspectDataHeader."Qty. per Unit of Measure" := PurchRcptLine."Qty. per Unit of Measure";
                                InspectDataHeader."Base Unit of Measure" := Item."Base Unit of Measure";
                                InspectDataHeader."Quantity (Base)" := PurchRcptLine."Quantity (Base)";
                                //NAV2013
                                InspectDataHeader."Shortcut Dimension 1 Code" := PurchRcptLine."Shortcut Dimension 1 Code";
                                InspectDataHeader."Shortcut Dimension 2 Code" := PurchRcptLine."Shortcut Dimension 2 Code";
                                InspectDataHeader."Dimension Set ID" := PurchRcptLine."Dimension Set ID";
                                //NAV2013

                            end else
                                if InspectionType = InspectionType::Rework then begin
                                    InspectDataHeader.Description := InspectionReceipt."Vendor No.";
                                    InspectDataHeader."Receipt No." := InspectionReceipt."Receipt No.";
                                    // InspectDataHeader."Sales Order No." := InspectionReceipt."Order No.";
                                    InspectDataHeader."Purchase Order No." := InspectionReceipt."Order No."; //TMY/Samia//Bug 184
                                    InspectDataHeader."Purch. Line No" := InspectionReceipt."Purch Line No";
                                    //-Knr
                                    //InspectDataHeader."Indent No." := PurchRcptLine."Indent No.";
                                    //InspectDataHeader."Indent Line No." := PurchRcptLine."Indent Line No.";
                                    //-Knr
                                    //Start L01
                                    //InspectDataHeader."Production Order No":= PurchRcptLine."Production Order";
                                    //Stop L01

                                    InspectDataHeader."Lot No." := InspectionReceipt."Lot No.";
                                    InspectDataHeader."Posting Date" := InspectionReceipt."Posting Date";
                                    InspectDataHeader."Document Date" := InspectionReceipt."Document Date";
                                    InspectDataHeader."Vendor No." := InspectionReceipt."Vendor No.";
                                    InspectDataHeader."Vendor Name" := InspectionReceipt."Vendor Name";
                                    InspectDataHeader."Vendor Name 2" := InspectionReceipt."Vendor Name 2";
                                    InspectDataHeader.Address := InspectionReceipt.Address;
                                    InspectDataHeader."Address 2" := InspectionReceipt."Address 2";
                                    InspectDataHeader."Contact Person" := InspectionReceipt."Contact Person";
                                    if InspectionReceipt."Item Tracking Exists" then
                                        if DeliveryReceipt.GET(InspectionReceipt."Rework Reference Document No.") then
                                            InspectDataHeader."Serial No." := DeliveryReceipt."Serial No.";
                                    InspectDataHeader."Item Tracking Exists" := InspectionReceipt."Item Tracking Exists";
                                    InspectDataHeader."DC Inbound Ledger Entry" := InspectionReceipt."DC Inbound Ledger Entry.";
                                    InspectDataHeader.Validate("Item No.", InspectionReceipt."Item No.");
                                    InspectDataHeader."Item Description" := InspectionReceipt."Item Description";
                                    InspectDataHeader."External Document No." := InspectionReceipt."External Document No.";
                                    InspectDataHeader."Unit of Measure Code" := InspectionReceipt."Unit of Measure Code";
                                    InspectDataHeader."Spec Version" := InspectionReceipt."Spec Version";
                                    InspectDataHeader.Quantity := InspectionReceipt."Qty. to Receive(Rework)";
                                    CheckSpecCertified(InspectionReceipt."Spec ID");
                                    InspectDataHeader."Spec ID" := InspectionReceipt."Spec ID";
                                    InspectDataHeader."Rework Level" := InspectionReceipt."Last Rework Level";
                                    InspectDataHeader."Rework Reference No." := InspectionReceipt."No.";
                                    InspectDataHeader.Location := InspectionReceipt."Location Code";
                                    InspectDataHeader."Item Ledger Entry No." := PurchRcptLine."Item Rcpt. Entry No.";
                                    InspectDataHeader."Quality Before Receipt" := InspectionReceipt."Quality Before Receipt";
                                    InspectDataHeader."Source Type" := InspectionReceipt."Source Type";
                                    if InspectionReceipt."Source Type" = InspectionReceipt."Source Type"::"In Bound" then
                                        InspectDataHeader."Purchase Consignment No." := NoSeriesMgt.GetNextNo(QualitySetup."Purchase Consignment No.", 0D, true)
                                    else begin
                                        QualitySetup.TESTFIELD("Production Batch No.");
                                        InspectDataHeader."Production Batch No." := NoSeriesMgt.GetNextNo(QualitySetup."Production Batch No.", 0D, true);
                                    end;
                                    //-Knr
                                    InspectDataHeader."Indent No." := InspectionReceipt."Indent No.";
                                    InspectDataHeader."Indent Line No." := InspectionReceipt."Indent Line No.";
                                    //-Knr
                                    //Start L01
                                    InspectDataHeader."Production Order No" := InspectionReceipt."Production Order No";
                                    //Stop L01
                                    //Start L02
                                    //InspectDataHeader."SO No." := PurchLine."SO No.";// CAL Error
                                    //InspectDataHeader."SO Line No.":=PurchLine."SO Line No.";// CAL Error
                                    //Stop L02
                                    InspectDataHeader."Prod. Order No." := InspectionReceipt."Prod. Order No.";
                                    InspectDataHeader."Prod. Order Line" := InspectionReceipt."Prod. Order Line";
                                    InspectDataHeader."Routing Reference No." := InspectionReceipt."Routing Reference No.";
                                    InspectDataHeader."Routing No." := InspectionReceipt."Routing No.";
                                    InspectDataHeader."Operation No." := InspectionReceipt."Operation No.";
                                    InspectDataHeader."Operation Description" := InspectionReceipt."Operation Description";
                                    InspectDataHeader."Sub Assembly Code" := InspectionReceipt."Sub Assembly Code";
                                    InspectDataHeader."Sub Assembly Description" := InspectionReceipt."Sub Assembly Description";
                                    InspectDataHeader."In Process" := InspectionReceipt."In Process";
                                    InspectDataHeader."Production Batch No." := InspectionReceipt."Production Batch No.";
                                    //NAV2013
                                    InspectDataHeader."Shortcut Dimension 1 Code" := InspectionReceipt."Shortcut Dimension 1 Code";
                                    InspectDataHeader."Shortcut Dimension 2 Code" := InspectionReceipt."Shortcut Dimension 2 Code";
                                    InspectDataHeader."Dimension Set ID" := InspectionReceipt."Dimension Set ID";
                                    //NAV2013

                                end;
    end;

    local procedure ConvertQCTypeToSourceType(QCType: Option " ","WIP","Production"): Integer
    begin
        case QCType of
            ProdOrderLine."QC Type"::" ":
                // Map blank QC Type to blank Source Type (or you might want to use "In Bound" as default)
                exit(InspectDataHeader."Source Type"::"In Bound");

            ProdOrderLine."QC Type"::WIP:
                // Direct match for WIP
                exit(InspectDataHeader."Source Type"::WIP);

            ProdOrderLine."QC Type"::Production:
                // Map Production to either "Out Bound" or "Production" in destination
                // Choose whichever makes more business sense
                exit(InspectDataHeader."Source Type"::Production);
            // OR: exit(InspectDataHeader."Source Type"::"Production");

            else
                Error('Unexpected QC Type value: %1', QCType);
        end;
    end;

    procedure InsertInspectionDataHeader();
    var
        InspectGroup: Code[20];
        Item: Record Item;
    begin
        SpecLine.RESET;
        SpecLine.SETRANGE("Spec ID", InspectDataHeader."Spec ID");
        SpecLine.SETCURRENTKEY("Inspection Group Code");
        // if SpecLine."Spec ID" = '' then error('Spec line does not exists please check the Spec line got value for the particulat selected Spec ID');
        if SpecLine.FIND('-') then begin
            InspectGroup := SpecLine."Inspection Group Code";
            //TMY ADARSH // 4-9-24// // Added error messeg if inspection line got any Empty inspection Group Code {Done to stop the creation of inspection 2 times}
            if InspectGroup = '' then Error('Inspection group code in the Line %1 is blank for the spec %2', SpecLine."Line No.", SpecLine."Spec ID");
            SpecLine.MARK(true);
        end;
        if SpecLine.NEXT <> 0 then
            repeat
                if InspectGroup <> SpecLine."Inspection Group Code" then begin
                    InspectGroup := SpecLine."Inspection Group Code";
                    SpecLine.MARK(true);
                end;
            until SpecLine.NEXT = 0;
        SpecLine.MARKEDONLY(true);

        if SpecLine.FIND('-') then
            repeat
                InspectDataHeader."No." := NoSeriesMgt.GetNextNo(QualitySetup."Inspection Datasheet Nos.", 0D, true);
                InspectDataHeader."Inspection Group Code" := SpecLine."Inspection Group Code";

                //* TMY / ADARSH / 14-10-08
                InspectionWB := InspectDataHeader."No.";
                //* TMY / ADARSH / 14-10-08
                //02 <<
                if Item.GET(InspectDataHeader."Item No.") then begin
                    QualitySetup.GET;
                    if Item."Rejection Location" <> '' then
                        InspectDataHeader."New Location" := Item."Rejection Location"
                    else
                        InspectDataHeader."New Location" := QualitySetup."Rejection Location";
                end;
                //02 >>
                InsertInspectionDataLine(SpecLine."Inspection Group Code");
                //  if Flag then
                InspectDataHeader.INSERT();
            until SpecLine.NEXT = 0;
    end;


    //* TMY / ADARSH / 14-10-08

    procedure InsNoForPO(var WBInsp: Code[20])
    begin
        WBInsp := InspectionWB;
    end;
    //* TMY / ADARSH / 14-10-08

    //MR
    procedure InsertInspectionDataHeaderFromCallOff(InsID: Code[20]; SpecID: Code[20]);
    var
        InspectGroup: Code[20];
        Item: Record Item;
    begin
        SpecLine.RESET;
        SpecLine.SETRANGE("Spec ID", SpecID);
        SpecLine.SETCURRENTKEY("Inspection Group Code");
        if SpecLine.FIND('-') then begin
            InspectGroup := SpecLine."Inspection Group Code";
            SpecLine.MARK(true);
        end;
        if SpecLine.NEXT <> 0 then
            repeat
                if InspectGroup <> SpecLine."Inspection Group Code" then begin
                    InspectGroup := SpecLine."Inspection Group Code";
                    SpecLine.MARK(true);
                end;
            until SpecLine.NEXT = 0;
        SpecLine.MARKEDONLY(true);

        if SpecLine.FIND('-') then
            repeat
                InspectDataHeader.Get(InsID);
                //InspectDataHeader."No." := NoSeriesMgt.GetNextNo(QualitySetup."Inspection Datasheet Nos.", 0D, true);
                InspectDataHeader."Inspection Group Code" := SpecLine."Inspection Group Code";
                //02 <<
                if Item.GET(InspectDataHeader."Item No.") then begin
                    QualitySetup.GET;
                    if Item."Rejection Location" <> '' then
                        InspectDataHeader."New Location" := Item."Rejection Location"
                    else
                        InspectDataHeader."New Location" := QualitySetup."Rejection Location";
                end;
                //02 >>
                InsertInspectionDataLine(SpecLine."Inspection Group Code");
            // if Flag then
            //    InspectDataHeader.INSERT(true);
            until SpecLine.NEXT = 0;
    end;

    procedure InsertInspectionDataLine(InspectCode: Code[20]);
    var
        SpecLine1: Record "Specification Line";
        CharGroupNo: Integer;
        InspDataLineCheck: Record "Inspection Datasheet Line";
        Found: Boolean;
        LineNo: Integer;
    begin
        Flag := false;
        SpecLine1.RESET;
        SpecLine1.SETRANGE("Spec ID", InspectDataHeader."Spec ID");
        SpecLine1.SETCURRENTKEY("Inspection Group Code");
        SpecLine1.SETRANGE("Inspection Group Code", InspectCode);
        InspectLineNo := 1;
        CharGroupNo := 0;
        Samplesize := 0;
        if SpecLine1.FIND('-') then begin
            repeat
                if SpecLine1."Character Type" = SpecLine1."Character Type"::Standard then
                    Samplesize := Samplesize + FindSamplingSize(InspectDataHeader, SpecLine1)
                else
                    Samplesize := Samplesize + 1;
                CharGroupNo := CharGroupNo + 1;
                while (InspectLineNo <= Samplesize) do begin
                    InspDataLineCheck.Reset();
                    InspDataLineCheck.Setrange("Document No.", InspectDataHeader."No.");
                    if InspDataLineCheck.FindLast() then
                        LineNo := InspDataLineCheck."Line No." + 1000
                    else
                        LineNo := 1000;
                    InspectDataLine.INIT;
                    InspectDataLine."Document No." := InspectDataHeader."No.";
                    // TMY ADARSH 19-8-24// Inserting Batch no UOM and QTY in Inspection Line (for report Cos Coa)

                    InspectDataLine."Batch No." := InspectDataHeader."Batch No.";
                    InspectDataLine."Batch UOM" := InspectDataHeader."Unit of Measure Code";
                    InspectDataLine.Quantity := InspectDataHeader.Quantity;
                    // TMY ADARSH 19-8-24// Inserting Batch no UOM and QTY in Inspection Line (for report Cos Coa)

                    InspectDataLine."Line No." := LineNo;
                    InspectDataLine."Character Type" := SpecLine1."Character Type";
                    InspectDataLine.Indentation := SpecLine1.Indentation;
                    InspectDataLine."Character Code" := SpecLine1."Character Code";
                    InspectDataLine.Description := SpecLine1.Description;
                    InspectDataLine."Sampling Plan Code" := SpecLine1."Sampling Code";
                    InspectDataLine."Test Method" := SpecLine1."Test Method";
                    InspectDataLine.Qualitative := SpecLine1.Qualitative;
                    InspectDataLine."Normal Value (Num)" := SpecLine1."Normal Value (Num)";
                    InspectDataLine."Min. Value (Num)" := SpecLine1."Min. Value (Num)";
                    InspectDataLine."Max. Value (Num)" := SpecLine1."Max. Value (Num)";
                    InspectDataLine."Normal Value (Text)" := SpecLine1."Normal Value (Char)";
                    InspectDataLine."Min. Value (Text)" := SpecLine1."Min. Value (Char)";
                    InspectDataLine."Max. Value (Text)" := SpecLine1."Max. Value (Char)";
                    InspectDataLine."Unit of Measure Code" := SpecLine1."Unit of Measure Code";
                    InspectDataLine."Character Group No." := CharGroupNo;
                    InspectDataLine."Lot Size - Min" := LotMin;
                    InspectDataLine."Lot Size - Max" := LotMax;
                    InspectDataLine."Sampling Size" := SamplingSize;
                    InspectDataLine."Allowable Defects - Min" := 0;
                    InspectDataLine."Allowable Defects - Max" := AllowableDefects;
                    InspectDataLine.INSERT;
                    InspectLineNo := InspectLineNo + 1;
                    //  Flag := true;
                end;
            until SpecLine1.NEXT = 0;
        end;
    end;

    //Manual Inspection Data Sheet 
    procedure InsertInspectionDataManual(InspectDataHeader: Record "Inspection Datasheet Header");
    var
        SpecLine1: Record "Specification Line";
        CharGroupNo: Integer;
        InspDataLineCheck: Record "Inspection Datasheet Line";
        Found: Boolean;
    begin
        Flag := false;
        SpecLine1.RESET;
        SpecLine1.SETRANGE("Spec ID", InspectDataHeader."Spec ID");
        SpecLine1.SETCURRENTKEY("Inspection Group Code");
        SpecLine1.SETRANGE("Inspection Group Code", InspectDataHeader."Inspection Group Code");
        InspectLineNo := 1;
        CharGroupNo := 0;
        Samplesize := 0;
        if SpecLine1.FIND('-') then begin
            repeat
                if SpecLine1."Character Type" = SpecLine1."Character Type"::Standard then
                    Samplesize := Samplesize + FindSamplingSize(InspectDataHeader, SpecLine1)
                else
                    Samplesize := Samplesize + 1;
                CharGroupNo := CharGroupNo + 1;
                while (InspectLineNo <= Samplesize) do begin
                    InspectDataLine.INIT;
                    InspectDataLine."Document No." := InspectDataHeader."No.";
                    // TMY ADARSH 19-8-24// Inserting Batch no UOM and QTY in Inspection Line (for report Cos Coa)

                    InspectDataLine."Batch No." := InspectDataHeader."Batch No.";
                    InspectDataLine."Batch UOM" := InspectDataHeader."Unit of Measure Code";
                    InspectDataLine.Quantity := InspectDataHeader.Quantity;
                    // TMY ADARSH 19-8-24// Inserting Batch no UOM and QTY in Inspection Line (for report Cos Coa)

                    InspectDataLine."Line No." := InspectLineNo;
                    InspectDataLine."Character Type" := SpecLine1."Character Type";
                    InspectDataLine.Indentation := SpecLine1.Indentation;
                    InspectDataLine."Character Code" := SpecLine1."Character Code";
                    InspectDataLine.Description := SpecLine1.Description;
                    InspectDataLine."Sampling Plan Code" := SpecLine1."Sampling Code";
                    // TMY ADARSH 11-7-24
                    InspectDataLine."Test Method" := SpecLine1."Test Method";
                    // TMY ADARSH 11-7-24

                    InspectDataLine.Qualitative := SpecLine1.Qualitative;
                    InspectDataLine."Normal Value (Num)" := SpecLine1."Normal Value (Num)";
                    InspectDataLine."Min. Value (Num)" := SpecLine1."Min. Value (Num)";
                    InspectDataLine."Max. Value (Num)" := SpecLine1."Max. Value (Num)";
                    InspectDataLine."Normal Value (Text)" := SpecLine1."Normal Value (Char)";
                    InspectDataLine."Min. Value (Text)" := SpecLine1."Min. Value (Char)";
                    InspectDataLine."Max. Value (Text)" := SpecLine1."Max. Value (Char)";
                    InspectDataLine."Unit of Measure Code" := SpecLine1."Unit of Measure Code";
                    InspectDataLine."Character Group No." := CharGroupNo;
                    InspectDataLine."Lot Size - Min" := LotMin;
                    InspectDataLine."Lot Size - Max" := LotMax;
                    InspectDataLine."Sampling Size" := Samplesize;
                    InspectDataLine."Allowable Defects - Min" := 0;
                    InspectDataLine."Allowable Defects - Max" := AllowableDefects;
                    InspectDataLine.INSERT;
                    InspectLineNo := InspectLineNo + 1;
                    //  Flag := true;
                end;
            until SpecLine1.NEXT = 0;
            Message('The inspection have been created.');
        end;
    end;

    procedure CheckVendorQualityApproval(PurchRcptLine: Record "Purch. Rcpt. Line"; LotNo: Boolean): Boolean;
    var
        VendorItemQA: Record "Vendor Item Quality Approval";
        PurchRcptHeader: Record "Purch. Rcpt. Header";
        PostingDate: Date;
    begin
        VendorItemQA.SETRANGE("Vendor No.", PurchRcptLine."Buy-from Vendor No.");
        VendorItemQA.SETRANGE("Item No.", PurchRcptLine."No.");
        if VendorItemQA.FIND('-') then begin
            PurchRcptHeader.GET(PurchRcptLine."Document No.");
            PostingDate := PurchRcptHeader."Posting Date";
            repeat
                if (PostingDate > VendorItemQA."Starting Date") and (PostingDate < VendorItemQA."Ending Date") then
                    if CONFIRM(Text007) then
                        exit(true)
                    else
                        exit(false);
            until VendorItemQA.NEXT = 0;
        end;
        exit(true);
    end;

    procedure FindSamplingSize(InspectDSHeader: Record "Inspection Datasheet Header"; SpecLine3: Record "Specification Line"): Decimal;
    var
        SampPlanHeader: Record "Sampling Plan Header";
        SamplingPlan: Record "Sampling Plan Line";
        CheckSamplePlan: Boolean;
        SampleSizeCalculated: Decimal;
    begin
        LotMin := 0;
        LotMax := 0;
        AllowableDefects := 0;
        SpecLine3.TESTFIELD("Sampling Code");
        SampPlanHeader.GET(SpecLine3."Sampling Code");
        //SampPlanHeader.TESTFIELD(Status, SampPlanHeader.Status::"Under Development");
        SampPlanHeader.TESTFIELD(Status, SampPlanHeader.Status::Certified);

        case SampPlanHeader."Sampling Type" of
            SampPlanHeader."Sampling Type"::"Complete Lot":
                SampleSizeCalculated := InspectDSHeader.Quantity;
            SampPlanHeader."Sampling Type"::"Fixed Quantity":
                begin
                    SampPlanHeader.TESTFIELD("Fixed Quantity");
                    SampleSizeCalculated := SampPlanHeader."Fixed Quantity";
                end;
            SampPlanHeader."Sampling Type"::"Percentage Lot":
                begin
                    SampPlanHeader.TESTFIELD("Lot Percentage");
                    SampleSizeCalculated := InspectDSHeader.Quantity * SampPlanHeader."Lot Percentage" / 100;
                    QCSetup;
                    case QualitySetup."Sampling Rounding" of
                        QualitySetup."Sampling Rounding"::Nearest:
                            SampleSizeCalculated := ROUND(SampleSizeCalculated, 1, '=');
                        QualitySetup."Sampling Rounding"::Up:
                            SampleSizeCalculated := ROUND(SampleSizeCalculated, 1, '>');
                        QualitySetup."Sampling Rounding"::Down:
                            SampleSizeCalculated := ROUND(SampleSizeCalculated, 1, '<');
                    end;
                end;
            SampPlanHeader."Sampling Type"::"Variable Quantity":
                begin
                    CheckSamplePlan := false;
                    SamplingPlan.SETRANGE("Sampling Code", SpecLine3."Sampling Code");
                    if SamplingPlan.FIND('-') then
                        repeat
                            SamplingPlan.TESTFIELD("Sampling Size");
                            if (InspectDSHeader.Quantity >= SamplingPlan."Lot Size - Min") and
                               (InspectDSHeader.Quantity <= SamplingPlan."Lot Size - Max")
                            then begin
                                SampleSizeCalculated := SamplingPlan."Sampling Size";
                                CheckSamplePlan := true;
                                LotMin := SamplingPlan."Lot Size - Min";
                                LotMax := SamplingPlan."Lot Size - Max";
                                AllowableDefects := SamplingPlan."Allowable Defects - Max";
                                SamplingSize := SamplingPlan."Sampling Size";
                            end;
                        until SamplingPlan.NEXT = 0;
                    if not CheckSamplePlan then
                        ERROR(Text006, SpecLine3."Sampling Code", InspectDSHeader."Lot No.")
                end;
        end;

        exit(SampleSizeCalculated);
    end;

    procedure CopyItemTrackingLots(PurchRcptLine: Record "Purch. Rcpt. Line");
    var
        ItemEntryRelation: Record "Item Entry Relation";
        InspectLot: Record "Inspection Lot";
        TempItemLedgEntry: Record "Item Ledger Entry" temporary;
        LineNo: Integer;
        LotNo: Code[20];
        LotQuantity: Integer;
    begin
        ItemEntryRelation.SETCURRENTKEY("Source ID", "Source Type");
        ItemEntryRelation.SETRANGE("Source Type", DATABASE::"Purch. Rcpt. Line");
        ItemEntryRelation.SETRANGE("Source Subtype", 0);
        ItemEntryRelation.SETRANGE("Source ID", PurchRcptLine."Document No.");
        ItemEntryRelation.SETRANGE("Source Batch Name", '');
        ItemEntryRelation.SETRANGE("Source Prod. Order Line", 0);
        ItemEntryRelation.SETRANGE("Source Ref. No.", PurchRcptLine."Line No.");
        TempItemLedgEntry.DELETEALL;
        LineNo := 10000;
        if ItemEntryRelation.FIND('-') then begin
            repeat
                ItemLedgEntry.GET(ItemEntryRelation."Item Entry No.");
                TempItemLedgEntry := ItemLedgEntry;
                ItemLedgEntry1.INIT;
                ItemLedgEntry1.TRANSFERFIELDS(ItemLedgEntry);
                ItemLedgEntry1.INSERT;
                AddTempRecordSet(TempItemLedgEntry);
            until ItemEntryRelation.NEXT = 0;
        end;
        if TempItemLedgEntry.FIND('-') then begin
            InspectLot.SETRANGE("Document No.", PurchRcptLine."Document No.");
            InspectLot.SETRANGE("Purch. Line No.", PurchRcptLine."Line No.");
            if InspectLot.FIND('+') then
                LineNo := InspectLot."Line No.";
            InspectLot.INIT;
            repeat
                InspectLot."Document No." := PurchRcptLine."Document No.";
                InspectLot."Purch. Line No." := PurchRcptLine."Line No.";
                InspectLot."Lot No." := TempItemLedgEntry."Lot No.";
                InspectLot."Line No." := LineNo;
                InspectLot.Quantity := TempItemLedgEntry.Quantity;
                InspectLot.INSERT(true);
                LineNo := LineNo + 10000;
            until TempItemLedgEntry.NEXT = 0;
        end;
    end;

    procedure AddTempRecordSet(var TempItemLedgEntry: Record "Item Ledger Entry");
    var
        TempItemLedgEntry2: Record "Item Ledger Entry";
    begin
        TempItemLedgEntry2 := TempItemLedgEntry;
        TempItemLedgEntry.RESET;
        TempItemLedgEntry.SETRANGE("Lot No.", TempItemLedgEntry2."Lot No.");
        if TempItemLedgEntry.FIND('-') then begin
            TempItemLedgEntry.Quantity += TempItemLedgEntry2.Quantity;
            TempItemLedgEntry.MODIFY;
        end else begin
            TempItemLedgEntry.INSERT;
        end;
        TempItemLedgEntry.RESET;
    end;

    procedure CheckSpecCertified(Spec: Code[20]);
    var
        SpecHeader: Record "Specification Header";
    begin
        SpecHeader.GET(Spec);
        //SpecHeader.TESTFIELD(Status,SpecHeader.Status :: "Under Development");
        SpecHeader.TESTFIELD(Status, SpecHeader.Status::Certified);
    end;

    procedure QCSetup();
    begin
        if not QCSetupRead then
            QualitySetup.GET;
        QCSetupRead := true;
    end;

    procedure CreatePurchOrderInspectDS(PurchHeader2: Record "Purchase Header");
    var
        PurchLine2: Record "Purchase Line";
        NoOfInspectDS: Integer;
    begin
        PurchHeader.COPY(PurchHeader2);
        PurchLine.RESET;
        PurchLine.SETRANGE("Document Type", PurchLine."Document Type"::Order);
        PurchLine.SETRANGE("Document No.", PurchHeader."No.");
        PurchLine.SETRANGE(Type, PurchLine.Type::Item);
        PurchLine.SETRANGE("QC Enabled", true);

        NoOfInspectDS := 0;
        if PurchLine.FIND('-') then
            repeat
                if PurchLine."Qty. Sending to Quality" <> 0 then begin
                    NoOfInspectDS := NoOfInspectDS + 1;
                    InitInspectionHeader(InspectionType::"Purchase Before Inspection");
                    InsertInspectionDataHeader;
                    PurchLine."Qty. Sent to Quality" := PurchLine."Qty. Sent to Quality" + PurchLine."Qty. Sending to Quality";
                    PurchLine."Qty. Sending to Quality" := 0;
                    PurchLine.MODIFY;
                end;
            until PurchLine.NEXT = 0;
        if NoOfInspectDS = 0 then
            MESSAGE(Text003)
        else
            MESSAGE(Text004, NoOfInspectDS);
    end;

    procedure "--ReturnOrderSROQC1.0--"();
    begin
    end;

    procedure CreateReturnOrderIDS(ReturnReceiptHeader2: Record "Return Receipt Header"; ReturnReceiptLine2: Record "Return Receipt Line");
    begin
        ReturnReceiptHeader.COPY(ReturnReceiptHeader2);
        ReturnReceiptLine.COPY(ReturnReceiptLine2);

        if ReturnReceiptLine."Item Rcpt. Entry No." = 0 then
            CreateRetTrackInspectDataSheet(ReturnReceiptLine2)
        else begin
            InitInspectionHeader(InspectionType::ReturnOrder);
            InsertInspectionDataHeader;
            ItemLedgEntry.GET(ReturnReceiptLine."Item Rcpt. Entry No.");
            ItemLedgEntry1.TRANSFERFIELDS(ItemLedgEntry);
            ItemLedgEntry1.INSERT;
        end;
        MESSAGE(Text000);
    end;

    procedure CreateRetTrackInspectDataSheet(ReturnReceiptLine2: Record "Return Receipt Line");
    var
        InspectLot: Record "Inspection Lot";
    begin
        ReturnReceiptLine.COPY(ReturnReceiptLine2);
        ReturnReceiptHeader.GET(ReturnReceiptLine2."Document No.");
        CopyItemTrackingLotsRetOrder(ReturnReceiptLine);
        InspectLot.SETRANGE("Document No.", ReturnReceiptLine2."Document No.");
        InspectLot.SETRANGE("Purch. Line No.", ReturnReceiptLine2."Line No.");
        if InspectLot.FIND('-') then
            repeat
                InspLot.COPY(InspectLot);
                InitInspectionHeader(InspectionType::"Return Order Lot");
                InsertInspectionDataHeader;
                InspectLot."Inspect. Data Sheet Created" := true;
                InspectLot.MODIFY;
            until InspectLot.NEXT = 0;
    end;

    procedure CopyItemTrackingLotsRetOrder(ReturnReceiptLine2: Record "Return Receipt Line");
    var
        ItemEntryRelation: Record "Item Entry Relation";
        InspectLot: Record "Inspection Lot";
        TempItemLedgEntry: Record "Item Ledger Entry" temporary;
        LineNo: Integer;
        LotNo: Code[20];
        LotQuantity: Integer;
    begin
        ItemEntryRelation.SETCURRENTKEY("Source ID", "Source Type");
        ItemEntryRelation.SETRANGE("Source Type", DATABASE::"Return Receipt Line");
        ItemEntryRelation.SETRANGE("Source Subtype", 0);
        ItemEntryRelation.SETRANGE("Source ID", ReturnReceiptLine."Document No.");
        ItemEntryRelation.SETRANGE("Source Batch Name", '');
        ItemEntryRelation.SETRANGE("Source Prod. Order Line", 0);
        ItemEntryRelation.SETRANGE("Source Ref. No.", ReturnReceiptLine."Line No.");
        TempItemLedgEntry.DELETEALL;
        LineNo := 10000;
        if ItemEntryRelation.FIND('-') then begin
            repeat
                ItemLedgEntry.GET(ItemEntryRelation."Item Entry No.");
                TempItemLedgEntry := ItemLedgEntry;
                ItemLedgEntry1.INIT;
                ItemLedgEntry1.TRANSFERFIELDS(ItemLedgEntry);
                ItemLedgEntry1.INSERT;
                AddTempRecordSet(TempItemLedgEntry);
            until ItemEntryRelation.NEXT = 0;
        end;
        if TempItemLedgEntry.FIND('-') then begin
            InspectLot.SETRANGE("Document No.", ReturnReceiptLine."Document No.");
            InspectLot.SETRANGE("Purch. Line No.", ReturnReceiptLine."Line No.");
            if InspectLot.FIND('+') then
                LineNo := InspectLot."Line No.";
            InspectLot.INIT;
            repeat
                InspectLot."Document No." := ReturnReceiptLine."Document No.";
                InspectLot."Purch. Line No." := ReturnReceiptLine."Line No.";
                InspectLot."Return Receipt Line No." := ReturnReceiptLine."Line No.";
                InspectLot."Lot No." := TempItemLedgEntry."Lot No.";
                InspectLot."Line No." := LineNo;
                InspectLot.Quantity := TempItemLedgEntry.Quantity;
                InspectLot."Spec ID" := ReturnReceiptLine."Spec ID";
                InspectLot."Item No." := ReturnReceiptLine."No.";
                InspectLot.Type := InspectLot.Type::"Return Order";
                InspectLot.INSERT;
                LineNo := LineNo + 10000;
            until TempItemLedgEntry.NEXT = 0;
        end;
    end;

    var
        SalesTripQC2: Record "Sales Trip Planner QC";
}

