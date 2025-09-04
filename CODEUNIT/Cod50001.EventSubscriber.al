codeunit 50001 "Event Subscriber"
{
    Permissions = tabledata "Value Entry" = M;
    //TMY/Samia//250823
    [EventSubscriber(ObjectType::Page, Page::"Blanket Sales Order", 'OnAfterValidateEvent', 'Sell-to Customer No.', true, true)]
    local procedure OnAfterValidateEvent(var Rec: Record "Sales Header")
    begin
        if (Rec."Blanket Order" = false) and (Rec."Contract Order" = false) then
            Error('Please enable Blanket Order or Contract Order.');
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Production Journal Mgt", 'OnBeforeRunProductionJnl', '', true, true)]
    local procedure "Production Journal Mgt_OnBeforeRunProductionJnl"
    (
        ToTemplateName: Code[10];
        ToBatchName: Code[10];
        ProdOrder: Record "Production Order";
        ActualLineNo: Integer;
        PostingDate: Date;
        var IsHandled: Boolean
    )
    var
        ResLedgEntry: Record "Residue Ledger Entry";
        CostMgt2: Codeunit "Cost Management";
        ItemJnlLine2: record "Item Journal Line";
    begin
        MfgSetup.Get();
        if not MfgSetup."POC Cost Calculation" then
            exit;
        if Not (ProdOrder."Source Type" = ProdOrder."Source Type"::Family) then
            exit;
        ItemJnlLine2.Reset();
        ItemJnlLine2.Setrange("Order No.", ProdOrder."No.");
        ItemJnlLine2.SetRange("Journal Template Name", ToTemplateName);
        ItemJnlLine2.SetRange("Journal Batch Name", ToBatchName);
        if ItemJnlLine2.FindFirst() then;
        ResLedgEntry.Reset();
        ResLedgEntry.SetRange("Document No.", ProdOrder."No.");
        ResLedgEntry.DeleteJnlLine();
        CostMgt2.CreateResidueEntryCJL(ItemJnlLine2);
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Production Journal Mgt", 'OnCreateJnlLinesOnBeforeCheckProdOrderLine', '', true, true)]
    local procedure "Production Journal Mgt_OnCreateJnlLinesOnBeforeCheckProdOrderLine"(var ProdOrderLine: Record "Prod. Order Line")
    var
        CostLine: Record "Monthly Cost Sheet Line";
        Fam: Record Family;
        ProdHeader: Record "Production Order";
    begin
        MfgSetup.Get();
        if MfgSetup."POC Cost Calculation" then begin
            ProdHeader.Get(ProdHeader.Status::Released, ProdOrderLine."Prod. Order No.");
            if not (ProdHeader."Source Type" = ProdHeader."Source Type"::Family) then
                exit;
            Fam.Reset();
            Fam.Get(ProdHeader."Source No.");
            CostLine.Reset();
            CostLine.SetRange("Document No.", Fam."Structure Code");
            CostLine.SetRange("Item No.", ProdOrderLine."Item No.");
            CostLine.SetRange("Output Type", 'RESIDUE');
            if CostLine.FindFirst() then begin

                ProdOrderLine."Routing No." := '';
            end;

        end;
    end;

    //MR 07122023
    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Production Journal Mgt", 'OnAfterInsertOutputJnlLine', '', true, true)]
    local procedure "Production Journal Mgt_OnAfterInsertOutputJnlLine"(var ItemJournalLine: Record "Item Journal Line")
    var
        RoutingHdr: Record "Routing Header";
        ProdHdr: Record "Production Order";
        CostSheetLine: Record "Monthly Cost Sheet Line";
        Fam: Record Family;
        ItemJnlLine: Record "Item Journal Line";
        CostMgt: Codeunit "Cost Management";
    begin
        MfgSetup.Get();
        if not MfgSetup."POC Cost Calculation" then
            exit;
        ProdHdr.Get(ProdHdr.Status::Released, ItemJournalLine."Order No.");
        if not (ProdHdr."Source Type" = ProdHdr."Source Type"::Family) then
            exit;
        if (ItemJournalLine."Unit Cost" <> 0) and (ItemJournalLine."Std. Unit Cost" = 0) then begin
            ItemJournalLine.Validate("Std. Unit Cost", ItemJournalLine."Unit Cost"); // 01022024 Never change
        end;
        if ItemJournalLine."Output Type" = 'RESIDUE' then begin
            Fam.Reset();
            Fam.SetRange("No.", ProdHdr."Source No.");
            if Fam.FindFirst() then;
            CostSheetLine.Reset();
            CostSheetLine.SetRange("Document No.", Fam."Structure Code");
            CostSheetLine.SetRange("Item No.", ItemJournalLine."Source No.");
            CostSheetLine.SetRange(Month, Date2DMY(ProdHdr."Starting Date", 2)); //WorkDate()
            CostSheetLine.SetRange(Year, Date2DMY(ProdHdr."Starting Date", 3)); //WorkDate()
            if CostSheetLine.FindSet() then begin
                ItemJournalLine.Validate("Std. Unit Cost", CostSheetLine."Sales Price");
            end;
        end;
    end;

    //TMY/Samia//051023
    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Blanket Sales Order to Order", 'OnAfterInsertSalesOrderLine', '', true, true)]
    local procedure OnAfterInsertSalesOrderLine(var SalesOrderLine: Record "Sales Line"; SalesOrderHeader: Record "Sales Header"; BlanketOrderSalesLine: Record "Sales Line"; BlanketOrderSalesHeader: Record "Sales Header")
    begin
        SalesOrderLine."Tariff No./HS Code" := BlanketOrderSalesLine."Tariff No./HS Code";
        SalesOrderLine.Modify();
    end;

    [EventSubscriber(ObjectType::Table, database::"Sales Comment Line", 'OnAfterInsertEvent', '', true, true)]
    local procedure OnAfterInsertEvent_SalesCommentLine(var Rec: Record "Sales Comment Line")
    var
        SalesCommentLine: Record "Sales Comment Line";
        LineNo: Integer;
    begin
        if Rec.Comment <> '' then begin
            // Rec."Line No." := LineNo;
            Rec."User ID" := UserId;
            Rec.Date := Today;
            Rec.Modify();
        end;
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Production Journal Mgt", 'OnAfterInsertConsumptionJnlLine', '', true, true)]
    local procedure "Production Journal Mgt_OnAfterInsertConsumptionJnlLine"(var ItemJournalLine: Record "Item Journal Line")
    var
        RoutingHdr: Record "Routing Header";
        ProdHdr: Record "Production Order";
        CostSheetLine: Record "Monthly Cost Sheet Line";
        Fam: Record Family;
        ItemJnlLine: Record "Item Journal Line";
        CostMgt: Codeunit "Cost Management";
        MfgSetup: Record "Manufacturing Setup";
    begin
        MfgSetup.Get();
        if not MfgSetup."POC Cost Calculation" then
            exit;
        ProdHdr.Get(ProdHdr.Status::Released, ItemJournalLine."Order No.");
        if not (ProdHdr."Source Type" = ProdHdr."Source Type"::Family) then
            exit;
        if (ItemJournalLine."Unit Cost" <> 0) and (ItemJournalLine."Std. Unit Cost" = 0) then begin
            ItemJournalLine.Validate("Std. Unit Cost", ItemJournalLine."Unit Cost"); // 01022024 Never change
        end;
        // Tecsa-VK 07092024
        ProdHdr.Reset();
        ProdHdr.SetRange(ProdHdr.Status, ProdHdr.Status::Released);
        ProdHdr.SetRange("No.", ItemJournalLine."Order No.");
        if ProdHdr.FindFirst() then;
        if Not (ProdHdr."Source Type" = ProdHdr."Source Type"::Family) then
            exit;
        Fam.Reset();
        Fam.SetRange("No.", ProdHdr."Source No.");
        if Fam.FindFirst() then begin
            ItemJournalLine."Structure Code" := Fam."Structure Code";
            ItemJournalLine.Modify();
        end;
        // Tecsa-VK 07092024
    end;

    [EventSubscriber(ObjectType::Table, database::"Sales Header", 'OnAfterDeleteEvent', '', true, true)]
    local procedure OnAfterDeleteEvent_SalesHeader(var Rec: Record "Sales Header")
    var
        SalesCallOff: Record "SalesCall-offHdr_POC-Log_Shp";
        BookingHeader: Record "Booking Header_POC-Log_Shp";
        SalesCallOffSalesLine: Record "Sales Line";
        CallOffNos: Text[1020];
        PrevCallOfNo: Code[20];
    begin
        Clear(CallOffNos);
        SalesCallOff.Reset();
        SalesCallOff.SetRange("Sales Order No.", Rec."No.");
        if SalesCallOff.FindSet() then
            repeat
                if CallOffNos = '' then
                    CallOffNos := SalesCallOff."Call-off ID"
                else
                    CallOffNos := CallOffNos + ',' + SalesCallOff."Call-off ID";
            until SalesCallOff.Next() = 0;
    end;

    [EventSubscriber(ObjectType::Table, database::"Sales Line", 'OnAfterValidateEvent', 'Unit Price', true, true)]
    local procedure OnAfterValidateEvent_UnitPrice_SalesLine(var Rec: Record "Sales Line")
    var
        SalesHeader: Record "Sales Header";
        SalesHeader1: Record "Sales Header";
        SalesLine: Record "Sales Line";
        Customer: Record Customer;
        CustNo: Code[20];
        TotalPrice: Decimal;
        CurrencyExch: Record "Currency Exchange Rate";
    begin
        Clear(CustNo);
        Clear(TotalPrice);

        if SalesHeader.Get(Rec."Document Type"::Order, Rec."Document No.") then
            CustNo := SalesHeader."Sell-to Customer No.";

        SalesHeader1.Reset();
        SalesHeader1.SetRange("Document Type", Rec."Document Type"::Order);
        SalesHeader1.SetRange("Sell-to Customer No.", CustNo);
        if SalesHeader1.FindSet() then
            repeat
                SalesLine.Reset();
                SalesLine.SetRange("Document Type", SalesHeader1."Document Type");
                SalesLine.SetRange("Document No.", SalesHeader1."No.");
                if SalesLine.FindSet() then
                    repeat
                        TotalPrice += (SalesLine."Unit Price" * SalesLine.Quantity);
                    until SalesLine.Next() = 0;
            until SalesHeader1.Next() = 0;

        Customer.Reset();
        Customer.SetRange("No.", CustNo);
        Customer.SetFilter("Credit Limit (LCY)", '<%1&>%2', (TotalPrice + (Rec."Unit Price" * Rec.Quantity)), 0);
        // if Customer.FindFirst() then
        // Error('Customer %1 Credit Limit of %2 is exceeded.', Customer."No.", Customer."Credit Limit (LCY)"); //// TSA -AYAN -270724 - No Need Credit limit error - Given By Kartikeyani

    end;

    [EventSubscriber(ObjectType::Table, database::"Sales Line", 'OnAfterValidateEvent', 'Quantity', true, true)]
    local procedure OnAfterValidateEvent_Quantity_SalesLine(var Rec: Record "Sales Line")
    var
        SalesHeader: Record "Sales Header";
        SalesHeader1: Record "Sales Header";
        SalesLine: Record "Sales Line";
        Customer: Record Customer;
        CustNo: Code[20];
        TotalPrice: Decimal;
        CurrencyExch: Record "Currency Exchange Rate";
    begin
        Clear(CustNo);
        Clear(TotalPrice);

        if SalesHeader.Get(Rec."Document Type"::Order, Rec."Document No.") then
            CustNo := SalesHeader."Sell-to Customer No.";

        SalesHeader1.Reset();
        SalesHeader1.SetRange("Document Type", Rec."Document Type"::Order);
        SalesHeader1.SetRange("Sell-to Customer No.", CustNo);
        if SalesHeader1.FindSet() then
            repeat
                SalesLine.Reset();
                SalesLine.SetRange("Document Type", SalesHeader1."Document Type");
                SalesLine.SetRange("Document No.", SalesHeader1."No.");
                if SalesLine.FindSet() then
                    repeat
                        TotalPrice += (SalesLine."Unit Price" * SalesLine.Quantity);
                    until SalesLine.Next() = 0;
            until SalesHeader1.Next() = 0;

        Customer.Reset();
        Customer.SetRange("No.", CustNo);
        // Customer.SetFilter("Credit Limit (LCY)", '<%1', (TotalPrice + (Rec."Unit Price" * Rec.Quantity)));
        Customer.SetFilter("Credit Limit (LCY)", '<%1&>%2', (TotalPrice + (Rec."Unit Price" * Rec.Quantity)), 0);
        // if Customer.FindFirst() then
        // Error('Customer %1 Credit Limit of %2 is exceeded.', Customer."No.", Customer."Credit Limit (LCY)"); // TSA -AYAN -270724 - No Need Credit limit error - Given By Kartikeyani

    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Production Journal Mgt", 'OnBeforeDeleteJnlLines', '', true, true)]
    local procedure "Production Journal Mgt_OnBeforeDeleteJnlLines"
    (
        TemplateName: Code[10];
        BatchName: Code[10];
        ProdOrderNo: Code[20];
        ProdOrderLineNo: Integer;
        var IsHandled: Boolean
    )
    begin
        ProdOrderLineNo := 0;
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Item Jnl.-Post Line", 'OnAfterPostItemJnlLine', '', true, true)]
    // [EventSubscriber(ObjectType::Codeunit, Codeunit::"Item Jnl.-Post Batch", 'OnAfterCode', '', true, true)]
    local procedure "Item Jnl.-Post Line_OnAfterPostItemJnlLine"
   (
       var ItemJournalLine: Record "Item Journal Line";
       ItemLedgerEntry: Record "Item Ledger Entry";
       var ValueEntryNo: Integer;
       var InventoryPostingToGL: Codeunit "Inventory Posting To G/L";
       CalledFromAdjustment: Boolean;
       CalledFromInvtPutawayPick: Boolean;
       var ItemRegister: Record "Item Register";
       var ItemLedgEntryNo: Integer;
       var ItemApplnEntryNo: Integer
   )
    // local procedure OnAfterCode(var ItemJournalLine: Record "Item Journal Line"; ItemJournalBatch: Record "Item Journal Batch"; ItemRegNo: Integer; WhseRegNo: Integer)
    Var
        ResLedgEntry: Record "Residue Ledger Entry";
        CostMgt2: Codeunit "Cost Management";
        ItemJnlPost: Codeunit "Item Jnl.-Post";
        ConsumpJnlLine: Record "Item Journal Line";
        MfgSetup: Record "Manufacturing Setup";
        ConsumpJnlLinetemp: Record "Item Journal Template";
        FamHdr: Record Family;
        ProdHdr: Record "Production Order";
        RecCount: Integer;
        ValueEntry: Record "Value Entry";
        ItemJnlPostBatchCu: Codeunit "Item Jnl.-Post Batch";
    begin
        // Tecsa-VK 07092024
        if ItemJournalLine."Residue Adj Entry Created" then begin
            ResLedgEntry.Reset();
            ResLedgEntry.SetRange("Document No.", ItemJournalLine."Document No.");
            ResLedgEntry.SetRange("Source No.", ItemJournalLine."Source No.");
            ResLedgEntry.SetRange("Line No.", ItemJournalLine."Residue Adj Line No.");// Tecsa-VK 20092024
            ResLedgEntry.SetFilter(Status, '%1', ResLedgEntry.Status::"Consumption Created");
            if ResLedgEntry.Findset() then
                repeat
                    ResLedgEntry."Journal Created" := true;
                    ResLedgEntry.Status := ResLedgEntry.Status::Posted;
                    ResLedgEntry.Modify();
                until ResLedgEntry.Next() = 0;
            exit;
        end;

        // Tecsa-VK 07092024
        MfgSetup.Get();
        if NOT MfgSetup."POC Cost Calculation" then exit;
        ProdHdr.Reset();
        ProdHdr.SetRange(Status, ProdHdr.Status::Released);
        ProdHdr.SetRange("No.", ItemJournalLine."Document No.");
        If ProdHdr.FindFirst() then
            FamHdr.Get(ProdHdr."Source No.");
        if Not (ProdHdr."Source Type" = ProdHdr."Source Type"::Family) then
            exit;
        if FamHdr."Residue Factor" then begin
            CostMgt2.UpdateAmountResidue(ItemJournalLine);

            //Tecsa VK 22.09.2024
            ResLedgEntry.Reset();
            ResLedgEntry.SetRange("Document No.", ItemJournalLine."Document No.");
            ResLedgEntry.SetRange("Source No.", ItemJournalLine."Source No.");
            if ResLedgEntry.Findset() then
                repeat
                    // ResLedgEntry."Journal Created" := true;
                    ResLedgEntry.Status := ResLedgEntry.Status::Posted;
                    ResLedgEntry.Modify();
                until ResLedgEntry.Next() = 0;
            //Tecsa VK 22.09.2024

            exit;
        end;
        ResLedgEntry.Reset();
        ResLedgEntry.SetRange("Document No.", ItemJournalLine."Document No.");
        ResLedgEntry.SetRange("Journal Created", false);
        ResLedgEntry.SetRange(Status, ResLedgEntry.Status::Open);
        if ResLedgEntry.Findset() then
            repeat
                CostMgt2.CreateConsumpJnl(ResLedgEntry);
            until ResLedgEntry.Next() = 0;
        if ValueEntry.Get(ValueEntryNo) then begin
            // Custom logic to modify the Value Entry record
            ValueEntry."Residue Adj Entry Created" := ItemJournalLine."Residue Adj Entry Created";
            ItemJournalLine.CalcFields("Output Type");
            ValueEntry."Output Type" := ItemJournalLine."Output Type";
            //flowing total hours
            ValueEntry."Total Hours" := ItemJournalLine."Total Hours";
            if ItemJournalLine."Output Type" = 'RESIDUE' then
                ValueEntry."Residue Adj Entry Created" := true;
            // ValueEntry."Residue Gen. Jnl Posted" := true;
            ValueEntry.Modify();
        end;
    end;

    // TMY / ADARSH / 26-4-24
    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Reminder-Issue", 'OnBeforeIssueReminder', '', true, true)]
    local procedure OnBeforeIssueReminder(var ReminderHeader: Record "Reminder Header"; var ReplacePostingDate: Boolean; var PostingDate: Date; var IsHandled: Boolean; var IssuedReminderHeader: Record "Issued Reminder Header")
    begin
        WITH ReminderHeader DO BEGIN
            UpdateReminderRounding(ReminderHeader);
            IF (PostingDate <> 0D) AND (ReplacePostingDate OR ("Posting Date" = 0D)) THEN
                VALIDATE("Posting Date", PostingDate);
        end;
    end;


    //TMY Adarsh / 8-5-24
    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Get Source Doc. Outbound", 'OnBeforeOpenWarehouseShipmentPage', '', true, true)]
    local procedure OnBeforeOpenWarehouseShipmentPage(var GetSourceDocuments: Report "Get Source Documents"; var IsHandled: Boolean)
    begin
        // GetSourceDocuments.SetHideDialog(true);
        IsHandled := true;
    end;

    [EventSubscriber(ObjectType::Report, Report::"Get Source Documents", 'OnBeforeShowReceiptDialog', '', true, true)]

    local procedure OnBeforeShowReceiptDialog(var IsHandled: Boolean; ErrorOccured: Boolean; ActivitiesCreated: Integer; LineCreated: Boolean)
    begin
        LineCreated := false;
    end;
    //TMY Adarsh / 8-5-24

    [EventSubscriber(ObjectType::Codeunit, codeunit::NoSeriesManagement, 'OnAfterTestManual', '', true, true)]
    local procedure OnAfterTestManual(DefaultNoSeriesCode: Code[20])
    var
        NoSeries: Record "No. Series";

    begin

        NoSeries.Get(DefaultNoSeriesCode);
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Sales-Post", 'OnBeforePostSalesDoc', '', false, false)]
    local procedure "Sales-Post_OnBeforePostSalesDoc"(var Sender: Codeunit "Sales-Post"; var SalesHeader: Record "Sales Header"; CommitIsSuppressed: Boolean; PreviewMode: Boolean; var HideProgressWindow: Boolean; var IsHandled: Boolean)
    var
        PaymentTerms: Record "Payment Terms";
        PostedSalesInvHeader: Record "Sales Invoice Header";
    begin
        PostedSalesInvHeader.Reset();
        PostedSalesInvHeader.SetRange("Order No.", SalesHeader."No.");
        IF Not PostedSalesInvHeader.FindFirst() then begin
            IF SalesHeader."Document Type" = SalesHeader."Document Type"::Order then begin
                IF SalesHeader."Credit Limit Exceeded" then
                    Error('This customer credit limite is exceeded.');

                IF SalesHeader."Payment Terms Code" <> '' then begin
                    PaymentTerms.Reset();
                    PaymentTerms.SetRange(Code, SalesHeader."Payment Terms Code");
                    IF PaymentTerms.FindFirst() then begin
                        IF PaymentTerms."LC Received" then begin
                            IF NOT SalesHeader."LC Received" then
                                Error('LC not received.');
                            IF (SalesHeader."LC Received") AND (SalesHeader."LC No." = '') then
                                Error('LC No. cannot be blank.');

                        end;
                    end;
                end;

                IF SalesHeader."Overdue Shipment" then
                    Error('Overdue Shipment is enabled. You can not proceed for shipment.');
            end;


        end;


    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Blanket Sales Order to Order", 'OnBeforeSalesOrderHeaderModify', '', false, false)]
    local procedure "Blanket Sales Order to Order_OnBeforeSalesOrderHeaderModify"(var SalesOrderHeader: Record "Sales Header"; BlanketOrderSalesHeader: Record "Sales Header")
    begin
        SalesOrderHeader."Bill of Loading (BL)" := BlanketOrderSalesHeader."Bill of Loading (BL)";
        SalesOrderHeader."Invoice POC" := BlanketOrderSalesHeader."Invoice POC";
        SalesOrderHeader."Packing List" := BlanketOrderSalesHeader."Packing List";
        SalesOrderHeader."Certificate of Analysis (COA)" := BlanketOrderSalesHeader."Certificate of Analysis (COA)";
        SalesOrderHeader."MaterialSafetyDataSheet (MSDS)" := BlanketOrderSalesHeader."MaterialSafetyDataSheet (MSDS)";
        SalesOrderHeader."Surveyor Report" := BlanketOrderSalesHeader."Surveyor Report";
        SalesOrderHeader."Fumigation/Heat Treatment Cert" := BlanketOrderSalesHeader."Fumigation/Heat Treatment Cert";
        SalesOrderHeader."Certificate of Origin" := BlanketOrderSalesHeader."Certificate of Origin";
        SalesOrderHeader."Chamber of Commerce" := BlanketOrderSalesHeader."Chamber of Commerce";
        SalesOrderHeader.AANZFTA := BlanketOrderSalesHeader.AANZFTA;
        SalesOrderHeader."ACFTA (Form E)" := BlanketOrderSalesHeader."ACFTA (Form E)";
        SalesOrderHeader.AHKFTA := BlanketOrderSalesHeader.AHKFTA;
        SalesOrderHeader."Certificate of Insurance" := BlanketOrderSalesHeader."Certificate of Insurance";
        SalesOrderHeader."AIFTA + Carotar" := BlanketOrderSalesHeader."AIFTA + Carotar";
        SalesOrderHeader."MICECA + Carotar" := BlanketOrderSalesHeader."MICECA + Carotar";
        SalesOrderHeader.MPCEPA := BlanketOrderSalesHeader.MPCEPA;
        SalesOrderHeader.MTFTA := BlanketOrderSalesHeader.MTFTA;
        SalesOrderHeader.RCEP := BlanketOrderSalesHeader.RCEP;
        SalesOrderHeader.MCFTA := BlanketOrderSalesHeader.MCFTA;
        SalesOrderHeader."Veterinary Certificate" := BlanketOrderSalesHeader."Veterinary Certificate";
        SalesOrderHeader."Health Certificate" := BlanketOrderSalesHeader."Health Certificate";
        SalesOrderHeader."Radioactive Certificate" := BlanketOrderSalesHeader."Radioactive Certificate";
        SalesOrderHeader."Phytosanitary Certificate" := BlanketOrderSalesHeader."Phytosanitary Certificate";
        SalesOrderHeader."Cargo X-Nafeza Invoice Excel" := BlanketOrderSalesHeader."Cargo X-Nafeza Invoice Excel";
        SalesOrderHeader."PackingDeclaration of Non-Wood" := BlanketOrderSalesHeader."PackingDeclaration of Non-Wood";
        SalesOrderHeader."Plastic Declaration" := BlanketOrderSalesHeader."Plastic Declaration";
        SalesOrderHeader."Product Specification" := BlanketOrderSalesHeader."Product Specification";
        SalesOrderHeader."Halal Certificate" := BlanketOrderSalesHeader."Halal Certificate";
        SalesOrderHeader."Shipping Certificate" := BlanketOrderSalesHeader."Shipping Certificate";
        SalesOrderHeader."Beneficiary Certificate" := BlanketOrderSalesHeader."Beneficiary Certificate";
        SalesOrderHeader.AJCEP := BlanketOrderSalesHeader.AJCEP;
        SalesOrderHeader.AKFTA := BlanketOrderSalesHeader.AKFTA;
        SalesOrderHeader."ATIGA (Form D)" := BlanketOrderSalesHeader."ATIGA (Form D)";
        SalesOrderHeader.CPTPP := BlanketOrderSalesHeader.CPTPP;
        SalesOrderHeader.MJEPA := BlanketOrderSalesHeader.MJEPA;
        SalesOrderHeader."Kosher Certificate - Product" := BlanketOrderSalesHeader."Kosher Certificate - Product";
        SalesOrderHeader."Kosher Certificate - Tank" := BlanketOrderSalesHeader."Kosher Certificate - Tank";

        SalesOrderHeader.Modify();


    end;


    [EventSubscriber(ObjectType::Table, Database::"Invoice Post. Buffer", 'OnAfterInvPostBufferPreparePurchase', '', false, false)]
    local procedure "Invoice Post. Buffer_OnAfterInvPostBufferPreparePurchase"(var PurchaseLine: Record "Purchase Line"; var InvoicePostBuffer: Record "Invoice Post. Buffer" temporary)
    begin
        InvoicePostBuffer.Validate(comment, PurchaseLine.Comment);
        InvoicePostBuffer.Validate("Reference 1", PurchaseLine."Reference 1");
        InvoicePostBuffer.Validate("Reference 2", PurchaseLine."Reference 2");
        InvoicePostBuffer.Validate("Reference 3", PurchaseLine."Reference 3");
    end;


    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Purch.-Post", 'OnBeforePostInvPostBuffer', '', false, false)]
    local procedure "Purch.-Post_OnBeforePostInvPostBuffer"(var GenJnlLine: Record "Gen. Journal Line"; var InvoicePostBuffer: Record "Invoice Post. Buffer" temporary; var PurchHeader: Record "Purchase Header"; var GenJnlPostLine: Codeunit "Gen. Jnl.-Post Line"; PreviewMode: Boolean; CommitIsSupressed: Boolean; var GenJnlLineDocNo: Code[20])
    begin
        GenJnlLine.Validate(Comment, InvoicePostBuffer.Comment);
        GenJnlLine.Validate("Reference 1", InvoicePostBuffer."Reference 1");
        GenJnlLine.Validate("Reference 2", InvoicePostBuffer."Reference 2");
        GenJnlLine.Validate("Reference 3", InvoicePostBuffer."Reference 3");

    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Gen. Jnl.-Post Line", 'OnAfterInitGLEntry', '', false, false)]
    local procedure "Gen. Jnl.-Post Line_OnAfterInitGLEntry"(var GLEntry: Record "G/L Entry"; GenJournalLine: Record "Gen. Journal Line"; Amount: Decimal; AddCurrAmount: Decimal; UseAddCurrAmount: Boolean; var CurrencyFactor: Decimal; var GLRegister: Record "G/L Register")
    begin

        GLEntry.Comment := GenJournalLine.Comment;
        GLEntry."Reference 1" := GenJournalLine."Reference 1";
        GLEntry."Reference 2" := GenJournalLine."Reference 2";
        GLEntry."Reference 3" := GenJournalLine."Reference 3";
        GLEntry."Residue Value Entry No" := GenJournalLine."Residue Value Entry No"; //TECSA VK 21.10.2024
    end;


    [EventSubscriber(ObjectType::Table, Database::"Item Journal Line", 'OnAfterCopyItemJnlLineFromPurchLine', '', false, false)]
    local procedure "Item Journal Line_OnAfterCopyItemJnlLineFromPurchLine"(var ItemJnlLine: Record "Item Journal Line"; PurchLine: Record "Purchase Line")
    begin
        ItemJnlLine.Validate(comment, PurchLine.Comment);
        ItemJnlLine.Validate("Reference 1", PurchLine."Reference 1");
        ItemJnlLine.Validate("Reference 2", PurchLine."Reference 2");
        ItemJnlLine.Validate("Reference 3", PurchLine."Reference 3");

    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Item Jnl.-Post Line", 'OnAfterInitItemLedgEntry', '', false, false)]
    local procedure "Item Jnl.-Post Line_OnAfterInitItemLedgEntry"(var NewItemLedgEntry: Record "Item Ledger Entry"; var ItemJournalLine: Record "Item Journal Line"; var ItemLedgEntryNo: Integer)
    begin
        NewItemLedgEntry.Comment := ItemJournalLine.Comment;
        NewItemLedgEntry."Reference 1" := ItemJournalLine."Reference 1";
        NewItemLedgEntry."Reference 2" := ItemJournalLine."Reference 2";
        NewItemLedgEntry."Reference 3" := ItemJournalLine."Reference 3";
        NewItemLedgEntry."Residue Adj Entry" := ItemJournalLine."Residue Adj Entry Created";// Tecsa-VK 07092024
        NewItemLedgEntry."Residue Adj Line No." := ItemJournalLine."Residue Adj Line No.";// Tecsa-VK 20092024


        ///TMY /AYAN

        NewItemLedgEntry."GMP+" := ItemJournalLine."GMP+";
    end;

    ///TMY / AYAN / To check sales header booleans in warehouse shipmment selected sales order

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Get Source Doc. Outbound", 'OnAfterGetSingleOutboundDoc', '', false, false)]
    local procedure "Get Source Doc. Outbound_OnAfterGetSingleOutboundDoc"(var WarehouseShipmentHeader: Record "Warehouse Shipment Header")
    var
        SalesHeader: Record "Sales Header";
        PaymentTerms: Record "Payment Terms";
        warehouseShipmentLine: Record "Warehouse Shipment Line";
    begin

        warehouseShipmentLine.Reset();
        warehouseShipmentLine.SetRange("Source Document", warehouseShipmentLine."Source Document"::"Sales Order");
        warehouseShipmentLine.SetRange("No.", WarehouseShipmentHeader."No.");
        if warehouseShipmentLine.FindFirst() then begin
            SalesHeader.Reset();
            SalesHeader.SetRange("No.", warehouseShipmentLine."Source No.");
            IF SalesHeader.FindSet() then begin
                IF SalesHeader."Credit Limit Exceeded" then begin
                    Error('Sales Order %1 Credit Limit Exceeded', SalesHeader."No.");
                end;
                IF SalesHeader."Overdue Shipment" then begin
                    Error('Sales Order %1 has overdue shipment', SalesHeader."No.");
                end;
                IF SalesHeader."Payment Terms Code" <> '' then begin
                    PaymentTerms.Reset();
                    PaymentTerms.SetRange(Code, SalesHeader."Payment Terms Code");
                    IF PaymentTerms.FindFirst() then begin
                        IF PaymentTerms."LC Received" then begin
                            IF NOT SalesHeader."LC Received" then begin
                                Error('LC not received in Sales Order %1.', SalesHeader."No.");
                            end;
                            IF (SalesHeader."LC Received") AND (SalesHeader."LC No." = '') then begin
                                Error('LC No. cannot be blank in Sales Order %1', SalesHeader."No.");
                            end;
                        end;
                    end;
                end;
            end;
        end;
    end;


    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Prod. Order Status Management", 'OnBeforeChangeStatusOnProdOrder', '', false, false)]
    local procedure OnBeforeChangeStatusOnProdOrder(var ProductionOrder: Record "Production Order"; NewStatus: Option Quote,Planned,"Firm Planned",Released,Finished; var IsHandled: Boolean; NewPostingDate: Date; NewUpdateUnitCost: Boolean)
    var
        ResidueLedEntry: Record "Residue Ledger Entry";
        FamHdr: Record Family;
    begin
        MfgSetup.Get();
        if not MfgSetup."POC Cost Calculation" then
            exit;
        if Not (ProductionOrder."Source Type" = ProductionOrder."Source Type"::Family) then
            exit;

        FamHdr.Get(ProductionOrder."Source No.");
        if not FamHdr."Residue Factor" then begin
            ResidueLedEntry.Reset();
            ResidueLedEntry.SetRange("Document No.", ProductionOrder."No.");
            ResidueLedEntry.SetFilter(Status, '%1|%2', ResidueLedEntry.Status::"Consumption Created", ResidueLedEntry.Status::Error);
            if ResidueLedEntry.FindFirst() then
                Error('Residue consumption journal has been not posted. Please check consumption journal and post.');
        end;

    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Blanket Sales Order to Order", 'OnAfterInsertAllSalesOrderLines', '', false, false)]
    local procedure "Blanket Sales Order to Order_OnAfterInsertAllSalesOrderLines"(var BlanketOrderSalesHeader: Record "Sales Header"; var OrderSalesHeader: Record "Sales Header")
    begin
        //TMY / AYAN / 200225 / adding boolean fields for report
        OrderSalesHeader.Validate("GMP+", BlanketOrderSalesHeader."GMP+");
        OrderSalesHeader.Validate("Blanket Order No.", BlanketOrderSalesHeader."No.");
        OrderSalesHeader.Modify();
    end;

    [EventSubscriber(ObjectType::Table, Database::"Gen. Journal Line", 'OnAfterCopyGenJnlLineFromSalesHeader', '', false, false)]
    local procedure "Gen. Journal Line_OnAfterCopyGenJnlLineFromSalesHeader"(SalesHeader: Record "Sales Header"; var GenJournalLine: Record "Gen. Journal Line")
    begin
        GenJournalLine."Blanket Order No." := SalesHeader."Blanket Order No.";
        GenJournalLine."Payment Terms Code" := SalesHeader."Payment Terms Code";
        GenJournalLine."GMP+" := SalesHeader."GMP+";
    end;

    [EventSubscriber(ObjectType::Table, Database::"Cust. Ledger Entry", 'OnAfterCopyCustLedgerEntryFromGenJnlLine', '', false, false)]
    local procedure "Cust. Ledger Entry_OnAfterCopyCustLedgerEntryFromGenJnlLine"(var CustLedgerEntry: Record "Cust. Ledger Entry"; GenJournalLine: Record "Gen. Journal Line")
    begin
        CustLedgerEntry."Blanket Order No." := GenJournalLine."Blanket Order No.";
        CustLedgerEntry."Payment Terms Code" := GenJournalLine."Payment Terms Code";
        CustLedgerEntry."GMP+" := GenJournalLine."GMP+";
    end;
    //Tecsa-VK 21.10.2024
    [EventSubscriber(ObjectType::Table, Database::"Gen. Journal Line", OnAfterDeleteEvent, '', false, false)]
    local procedure "GenJouLine_OnAfterDeleteEvent"(var Rec: Record "Gen. Journal Line")
    var
        ValueEntry: Record "Value Entry";
    begin
        if rec."Residue Value Entry No" <> 0 then
            if ValueEntry.Get(Rec."Residue Value Entry No") then begin
                ValueEntry."Residue Gen. Jnl Created" := false;
                ValueEntry.Modify();
            end;
    end;

    [EventSubscriber(ObjectType::Codeunit, codeunit::"Gen. Jnl.-Post Line", OnAfterGLFinishPosting, '', false, false)]
    local procedure OnAfterGLFinishPosting(GLEntry: Record "G/L Entry"; var GenJnlLine: Record "Gen. Journal Line"; var IsTransactionConsistent: Boolean; FirstTransactionNo: Integer; var GLRegister: Record "G/L Register"; var TempGLEntryBuf: Record "G/L Entry" temporary; var NextEntryNo: Integer; var NextTransactionNo: Integer)
    var
        ValueEntry: Record "Value Entry";
    begin
        if GenJnlLine."Residue Value Entry No" <> 0 then
            if ValueEntry.Get(GenJnlLine."Residue Value Entry No") then begin
                ValueEntry."Residue Gen. Jnl Posted" := true;
                ValueEntry.Modify();
            end;
    end;
    //Tecsa-VK 21.10.2024
    //Tecsa-VK 22.09.2024
    //Delete Residue Ledger with production Journal line
    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Production Journal Mgt", 'OnBeforeDeleteAllItemJnlLine', '', false, false)]
    local procedure OnBeforeDeleteAllItemJnlLine(var ItemJournalLine: Record "Item Journal Line")
    var
        ResidueLedEntry: Record "Residue Ledger Entry";
    begin
        ResidueLedEntry.SetRange("Journal Template Name", ItemJournalLine."Journal Template Name");
        ResidueLedEntry.SetRange("Journal Batch Name", ItemJournalLine."Journal Batch Name");
        ResidueLedEntry.SetRange("Document No.", ItemJournalLine."Document No.");
        // ResidueLedEntry.SetRange("Source No.", ItemJournalLine."Source No.");
        ResidueLedEntry.SetRange(Status, ResidueLedEntry.Status::Open);// Tecsa-VK 07092024
        // ResidueLedEntry.SetRange("Journal Created", false); // Tecsa-VK 07092024
        if ResidueLedEntry.FindSet() then
            ResidueLedEntry.DeleteAll();
    end;
    //Tecsa-VK 22.09.2024


    //TMMY / AYAN / 301024 / BUG379 -  General Journal Add Field Item No Source No
    [EventSubscriber(ObjectType::Table, Database::"G/L Entry", OnAfterCopyGLEntryFromGenJnlLine, '', false, false)]
    local procedure "G/L Entry_OnAfterCopyGLEntryFromGenJnlLine"(var GLEntry: Record "G/L Entry"; var GenJournalLine: Record "Gen. Journal Line")
    begin
        GLEntry.Validate("Item No.", GenJournalLine."Item No.");
        GLEntry."GMP+" := GenJournalLine."GMP+";
    end;




    ///TMY / AYAN / 041224 / Overshipment posting

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Whse.-Post Shipment (Yes/No)", OnBeforeConfirmWhseShipmentPost, '', false, false)]
    local procedure "Whse.-Post Shipment (Yes/No)_OnBeforeConfirmWhseShipmentPost"(var WhseShptLine: Record "Warehouse Shipment Line"; var HideDialog: Boolean; var Invoice: Boolean; var IsPosted: Boolean; var Selection: Integer)
    var
        SalesHdr: Record "Sales Header";
        SalesAndRecivables: Record "Sales & Receivables Setup";
        Customer: Record Customer;
        SalesLine: Record "Sales Line";
    begin
        SalesAndRecivables.get();
        If SalesAndRecivables."Overshipment Enable" then begin


            If WhseShptLine.FindSet() then begin
                IF WhseShptLine.Overshiped then begin
                    /////first check if overship is left or not
                    if WhseShptLine.Quantity <> (WhseShptLine."Original Qty" + WhseShptLine."Overship Qty") then Error('Overship Qty not updated on line %1', WhseShptLine."Line No.");
                    //Checking cust qty required or not.
                    SalesLine.SetRange("Document Type", SalesLine."Document Type"::Order);
                    Salesline.SetRange("Document No.", WhseShptLine."Source No.");
                    Salesline.SetRange("Line No.", WhseShptLine."Source Line No.");
                    IF SalesLine.FindFirst() then begin
                        If SalesLine."Sell-to Customer No." <> '' then begin
                            Customer.Reset();
                            Customer.SetRange("No.", SalesLine."Sell-to Customer No.");
                            If Customer.FindFirst() then begin
                                If Customer."Over Shipment" then begin
                                    If WhseShptLine."Cust WB Qty" = 0 then Error('Cust. WB Qty must have value for this customer.');
                                end;
                            end;

                        end;
                    end;


                end;
                SalesHdr.Reset();
                SalesHdr.SetRange("No.", WhseShptLine."Source No.");
                If SalesHdr.FindFirst() then begin
                    SalesHdr.PerformManualRelease();
                end;


            end;
        end;


    end;

    // OnAfterSalesShptLineInsert

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"sales-Post", OnUpdateBlanketOrderLineOnBeforeCheck, '', false, false)]
    local procedure OnUpdateBlanketOrderLineOnBeforeCheck(var BlanketOrderSalesLine: Record "Sales Line"; SalesLine: Record "Sales Line"; var IsHandled: Boolean)
    var
        SalesnRecvSetup: Record "Sales & Receivables Setup";
    begin
        SalesnRecvSetup.get();
        IF SalesnRecvSetup."Overshipment Enable" then
            IsHandled := true;
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Correct Posted Sales Invoice", OnAfterCreateCopyDocument, '', false, false)]
    local procedure OnAfterCreateCopyDocument(var SalesHeader: Record "Sales Header"; var SalesInvoiceHeader: Record "Sales Invoice Header")
    begin
        if SalesHeader."Document Type" = SalesHeader."Document Type"::"Credit Memo" then begin
            SalesHeader.Validate("Overdue Shipment", false);
            SalesHeader.Modify();
        end;
    end;


    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Get Source Doc. Outbound", OnAfterCreateWhseShipmentHeaderFromWhseRequest, '', false, false)]
    local procedure "Get Source Doc. Outbound_OnAfterCreateWhseShipmentHeaderFromWhseRequest"(var WarehouseRequest: Record "Warehouse Request"; var WhseShptHeader: Record "Warehouse Shipment Header")
    var
        SalesHeader: Record "Sales Header";
        SalesLine: Record "Sales Line";
        PaymentTerms: Record "Payment Terms";
        warehouseShipmentLine: Record "Warehouse Shipment Line";
    begin

        warehouseShipmentLine.Reset();
        warehouseShipmentLine.SetRange("Source Document", warehouseShipmentLine."Source Document"::"Sales Order");
        warehouseShipmentLine.SetRange("No.", WhseShptHeader."No.");
        if warehouseShipmentLine.FindFirst() then begin
            SalesHeader.Reset();
            SalesHeader.SetRange("No.", warehouseShipmentLine."Source No.");
            IF SalesHeader.FindSet() then begin
                WhseShptHeader."GMP+" := SalesHeader."GMP+";
                WhseShptHeader.Modify();
            end;
        end;

    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Whse.-Post Shipment", OnAfterCreateWhseJnlLine, '', false, false)]
    local procedure "Whse.-Post Shipment_OnAfterCreateWhseJnlLine"(var WarehouseJournalLine: Record "Warehouse Journal Line"; PostedWhseShipmentLine: Record "Posted Whse. Shipment Line")
    var
        WhseShipmentHdr: Record "Warehouse Shipment Header";
    begin
        WhseShipmentHdr.Reset();
        WhseShipmentHdr.SetRange("No.", PostedWhseShipmentLine."Whse. Shipment No.");
        IF WhseShipmentHdr.FindSet() then begin
            WarehouseJournalLine."GMP+" := WhseShipmentHdr."GMP+";
        end;
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Sales-Post", OnPostItemJnlLineOnAfterCopyDocumentFields, '', false, false)]
    local procedure "Sales-Post_OnPostItemJnlLineOnAfterCopyDocumentFields"(var ItemJournalLine: Record "Item Journal Line"; SalesLine: Record "Sales Line"; WarehouseReceiptHeader: Record "Warehouse Receipt Header"; WarehouseShipmentHeader: Record "Warehouse Shipment Header")
    begin

        ItemJournalLine."GMP+" := WarehouseShipmentHeader."GMP+";
    end;


    // TMY ADARSH / 03-1-25// FLOW Pr No from Purchase line to ILE

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Purch.-Post", OnPostItemJnlLineOnAfterCopyDocumentFields, '', false, false)]
    local procedure OnPostItemJnlLineOnAfterCopyDocumentFields(var ItemJournalLine: Record "Item Journal Line"; PurchaseLine: Record "Purchase Line"; WarehouseReceiptHeader: Record "Warehouse Receipt Header"; WarehouseShipmentHeader: Record "Warehouse Shipment Header"; PurchRcptHeader: Record "Purch. Rcpt. Header");
    var
        PurchHeader: Record "Purchase Header";
        PurchLine: Record "Purchase Line";
    begin
        PurchHeader.Reset();
        PurchHeader.SetRange("No.", PurchaseLine."Document No.");
        if PurchHeader.FindFirst() then begin
            ItemJournalLine."PO Order Type" := PurchHeader."Order Type";
        end;
        PurchLine.Reset();
        PurchLine.SetRange("Document No.", PurchaseLine."Document No.");
        if PurchLine.FindFirst() then begin
            ItemJournalLine."PO Line Amount" := Purchline."Line Amount";
            ItemJournalLine."PR Direct Unit Cost" := PurchaseLine."Direct Unit Cost";
        end;
        ItemJournalLine."PR No." := PurchaseLine."PR No.";

        WhsRcptLine.Reset();
        WhsRcptLine.SetRange("No.", WarehouseReceiptHeader."No.");
        if WhsRcptLine.FindSet() then begin
            ItemJournalLine."Original Quantity" := WhsRcptLine."Qty. Outstanding" - WhsRcptLine."Qty. to Receive";
            ItemJournalLine."Recieved Quantity" := WhsRcptLine."Qty. Received" + WhsRcptLine."Qty. to Receive";
            ItemJournalLine."Ordered Quantity" := WhsRcptLine.Quantity;
        end;
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Item Jnl.-Post Line", OnAfterInitItemLedgEntry, '', false, false)]
    local procedure OnAfterInitItemLedgEntry(var NewItemLedgEntry: Record "Item Ledger Entry"; var ItemJournalLine: Record "Item Journal Line"; var ItemLedgEntryNo: Integer);
    var
        item: Record Item;
    begin
        NewItemLedgEntry."PR No." := ItemJournalLine."PR No.";
        NewItemLedgEntry."Original Quantity" := ItemJournalLine."Original Quantity";
        NewItemLedgEntry."Ordered Quantity" := ItemJournalLine."Ordered Quantity";
        NewItemLedgEntry."Recieved Quantity" := ItemJournalLine."Recieved Quantity";
        NewItemLedgEntry."PO Line Amount" := ItemJournalLine."PO Line Amount";
        NewItemLedgEntry."PO Order Type" := ItemJournalLine."PO Order Type";
        NewItemLedgEntry."PR Direct Unit Cost" := ItemJournalLine."PR Direct Unit Cost";

        //TMY / AYAN / 043025 / adding item category business area and packed item for manual phy inv filter
        item.Reset();
        item.SetRange("No.", ItemJournalLine."Item No.");
        if item.FindFirst() then begin
            NewItemLedgEntry."Business Area" := item."BUSINESS AREA";
            NewItemLedgEntry."Packed Item" := item."PACKED ITEM";
            NewItemLedgEntry."Item Category" := item."Item Category Code";
            NewItemLedgEntry."Item Category Code" := ItemJournalLine."Item Category Code";
        end;


    end;
    // TMY ADARSH / 03-1-25// FLOW Pr No from Purchase line to ILE

    //TMY / AYAN / 270225 / checking customer credit limit and overdue shipment
    // [EventSubscriber(ObjectType::Table, Database::"Sales Header", OnCustomerCreditLimitExceeded, '', false, false)]
    // local procedure "Sales Header_OnCustomerCreditLimitExceeded"(var Sender: Record "Sales Header"; NotificationId: Guid)
    // begin
    //     Sender."Credit Limit Exceeded" := true;
    //     Sender.Modify();
    // end;

    // [EventSubscriber(ObjectType::Table, Database::"Sales Header", OnCustomerCreditLimitNotExceeded, '', false, false)]
    // local procedure "Sales Header_OnCustomerCreditLimitNotExceeded"(var Sender: Record "Sales Header")
    // begin
    //     Sender."Credit Limit Exceeded" := false;
    //     Sender.Modify();
    // end;
    //TMY / AYAN / 270225 / checking customer credit limit and overdue shipment


    //TMY / AYAN / 250225 / flowing order type to puch recipt and return shipment
    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Purch.-Post", OnAfterPurchRcptHeaderInsert, '', false, false)]
    local procedure "Purch.-Post_OnAfterPurchRcptHeaderInsert"(var PurchRcptHeader: Record "Purch. Rcpt. Header"; var PurchaseHeader: Record "Purchase Header"; CommitIsSupressed: Boolean; PreviewMode: Boolean)
    begin
        PurchRcptHeader."Order Type" := PurchaseHeader."Order Type"; //OnAfterPurchRcptLineInsert
    end;

    // tmy adarsh 16-7-25 // flow the order type to purcahse receipt line //begins..
    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Purch.-Post", OnAfterPurchRcptLineInsert, '', false, false)]
    local procedure OnAfterPurchRcptLineInsert(PurchaseLine: Record "Purchase Line"; var PurchRcptLine: Record "Purch. Rcpt. Line"; ItemLedgShptEntryNo: Integer; WhseShip: Boolean; WhseReceive: Boolean; CommitIsSupressed: Boolean; PurchInvHeader: Record "Purch. Inv. Header"; var TempTrackingSpecification: Record "Tracking Specification" temporary; PurchRcptHeader: Record "Purch. Rcpt. Header"; TempWhseRcptHeader: Record "Warehouse Receipt Header"; xPurchLine: Record "Purchase Line"; var TempPurchLineGlobal: Record "Purchase Line" temporary)
    begin
        PurchRcptLine."Order Type" := PurchaseLine."Order Type";
    end;
    // tmy adarsh // flow the order type to purcahse receipt line //ends..

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Purch.-Post", OnAfterReturnShptHeaderInsert, '', false, false)]
    local procedure "Purch.-Post_OnAfterReturnShptHeaderInsert"(var ReturnShptHeader: Record "Return Shipment Header"; var PurchHeader: Record "Purchase Header"; CommitIsSupressed: Boolean)
    begin
        ReturnShptHeader."Order Type" := PurchHeader."Order Type";
    end;



    //TMY / AYAN / 260225 / flowing the OIL TYPE field from Item to Purch. Receipt Line, Purch. Invoice Line, Sales Shipment Line, Sales Invoice Line
    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Purch.-Post", OnAfterPurchRcptLineInsert, '', false, false)]
    local procedure "Purch.-Post_OnAfterPurchRcptLineInsert"(PurchaseLine: Record "Purchase Line"; var PurchRcptLine: Record "Purch. Rcpt. Line"; ItemLedgShptEntryNo: Integer; WhseShip: Boolean; WhseReceive: Boolean; CommitIsSupressed: Boolean; PurchInvHeader: Record "Purch. Inv. Header"; var TempTrackingSpecification: Record "Tracking Specification" temporary; PurchRcptHeader: Record "Purch. Rcpt. Header"; TempWhseRcptHeader: Record "Warehouse Receipt Header"; xPurchLine: Record "Purchase Line"; var TempPurchLineGlobal: Record "Purchase Line" temporary)
    var
        Item: Record Item;
    begin
        item.Reset();
        item.SetRange(item."No.", xPurchLine."No.");
        if Item.FindFirst() then begin
            PurchRcptLine.RSPO := Item.RSPO;
            PurchRcptLine."RSPO MB" := Item."RSPO MB";
            PurchRcptLine."RSPO SG" := Item."RSPO SG";
        end;
        PurchRcptLine."Oil Type" := PurchaseLine."Oil Type";
        PurchRcptLine.Modify();

    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Purch.-Post", OnAfterPurchInvLineInsert, '', false, false)]
    local procedure "Purch.-Post_OnAfterPurchInvLineInsert"(var PurchInvLine: Record "Purch. Inv. Line"; PurchInvHeader: Record "Purch. Inv. Header"; PurchLine: Record "Purchase Line"; ItemLedgShptEntryNo: Integer; WhseShip: Boolean; WhseReceive: Boolean; CommitIsSupressed: Boolean; PurchHeader: Record "Purchase Header"; PurchRcptHeader: Record "Purch. Rcpt. Header"; TempWhseRcptHeader: Record "Warehouse Receipt Header"; var ItemJnlPostLine: Codeunit "Item Jnl.-Post Line")
    var
        Item: Record Item;
    begin
        item.Reset();
        item.SetRange(Item."No.", PurchLine."No.");
        if Item.FindFirst() then begin
            PurchInvLine.RSPO := Item.RSPO;
            PurchInvLine."RSPO MB" := Item."RSPO MB";
            PurchInvLine."RSPO SG" := Item."RSPO SG";
        end;
        PurchInvLine."Oil Type" := PurchLine."Oil Type";
        PurchInvLine.Modify();

    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Sales-Post", OnAfterSalesShptLineInsert, '', false, false)]
    local procedure "Sales-Post_OnAfterSalesShptLineInsert"(var SalesShipmentLine: Record "Sales Shipment Line"; SalesLine: Record "Sales Line"; ItemShptLedEntryNo: Integer; WhseShip: Boolean; WhseReceive: Boolean; CommitIsSuppressed: Boolean; SalesInvoiceHeader: Record "Sales Invoice Header"; var TempWhseShptHeader: Record "Warehouse Shipment Header" temporary; var TempWhseRcptHeader: Record "Warehouse Receipt Header" temporary; SalesShptHeader: Record "Sales Shipment Header"; SalesHeader: Record "Sales Header")
    begin
        SalesShipmentLine."Oil Type" := SalesLine."Oil Type";
        SalesShptHeader."Requested Delivery Date Custom" := SalesHeader."Requested Delivery Date Custom";
        SalesShipmentLine.Rspo := SalesHeader.RSPO;
        SalesShipmentLine."RSPO MB" := SalesHeader."RSPO MB";
        SalesShipmentLine."RSPO SG" := SalesHeader."RSPO SG";

        SalesShipmentLine.Modify();
        SalesShptHeader.Modify();
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Sales-Post", OnAfterSalesInvLineInsert, '', false, false)]
    local procedure "Sales-Post_OnAfterSalesInvLineInsert"(var SalesInvLine: Record "Sales Invoice Line"; SalesInvHeader: Record "Sales Invoice Header"; SalesLine: Record "Sales Line"; ItemLedgShptEntryNo: Integer; WhseShip: Boolean; WhseReceive: Boolean; CommitIsSuppressed: Boolean; var SalesHeader: Record "Sales Header"; var TempItemChargeAssgntSales: Record "Item Charge Assignment (Sales)" temporary; var TempWhseShptHeader: Record "Warehouse Shipment Header" temporary; var TempWhseRcptHeader: Record "Warehouse Receipt Header" temporary; PreviewMode: Boolean)
    begin
        SalesInvLine."Oil Type" := SalesLine."Oil Type";
        SalesInvLine.Rspo := SalesHeader.RSPO;
        SalesInvLine."RSPO MB" := SalesHeader."RSPO MB";
        SalesInvLine."RSPO SG" := SalesHeader."RSPO SG";

        SalesInvLine.Modify();
    end;



    //TMY / AYAN / 270225 / checking customer credit limit and overdue shipment
    [EventSubscriber(ObjectType::Table, Database::"Sales Header", OnCustomerCreditLimitExceeded, '', false, false)]
    local procedure "Sales Header_OnCustomerCreditLimitExceeded"(var Sender: Record "Sales Header"; NotificationId: Guid)
    begin
        Sender."Credit Limit Exceeded" := true;
        // Sender.Modify();
    end;

    [EventSubscriber(ObjectType::Table, Database::"Sales Header", OnCustomerCreditLimitNotExceeded, '', false, false)]
    local procedure "Sales Header_OnCustomerCreditLimitNotExceeded"(var Sender: Record "Sales Header")
    begin
        Sender."Credit Limit Exceeded" := false;
        // Sender.Modify();
    end;

    // tmy / Adarsh / 9-5-25 // flow fileds to psoted tranfer ship and receipt
    [EventSubscriber(ObjectType::Table, Database::"Transfer Shipment Header", OnAfterCopyFromTransferHeader, '', false, false)]
    local procedure "Transfer Shipment Header_OnAfterCopyFromTransferHeader"(var TransferShipmentHeader: Record "Transfer Shipment Header"; TransferHeader: Record "Transfer Header")
    begin
        TransferShipmentHeader."Blanket Order No." := TransferHeader."Blanket Order No.";
        TransferShipmentHeader."Customer Name" := TransferHeader."Customer Name";
        TransferShipmentHeader."Customer No." := TransferHeader."Customer No.";
        TransferShipmentHeader."Sell-to Address" := TransferHeader."Sell-to Address";
        TransferShipmentHeader."Sell-to Address 2" := TransferHeader."Sell-to Address 2";
        TransferShipmentHeader."Sell-to City" := TransferHeader."Sell-to City";
        TransferShipmentHeader."Sell-to Country" := TransferHeader."Sell-to Country";
        TransferShipmentHeader."Sell-to Contact" := TransferHeader."Sell-to Contact";
        TransferShipmentHeader."Sell-to Post Code" := TransferHeader."Sell-to Post Code";

    end;

    [EventSubscriber(ObjectType::Table, Database::"Transfer Receipt Header", OnAfterCopyFromTransferHeader, '', false, false)]
    local procedure "Transfer Receipt Header_OnAfterCopyFromTransferHeader"(var TransferReceiptHeader: Record "Transfer Receipt Header"; TransferHeader: Record "Transfer Header")
    begin
        TransferReceiptHeader."Blanket Order No." := TransferHeader."Blanket Order No.";
        TransferReceiptHeader."Customer Name" := TransferHeader."Customer Name";
        TransferReceiptHeader."Customer No." := TransferHeader."Customer No.";
        TransferReceiptHeader."Sell-to Address" := TransferHeader."Sell-to Address";
        TransferReceiptHeader."Sell-to Address 2" := TransferHeader."Sell-to Address 2";
        TransferReceiptHeader."Sell-to City" := TransferHeader."Sell-to City";
        TransferReceiptHeader."Sell-to Country" := TransferHeader."Sell-to Country";
        TransferReceiptHeader."Sell-to Contact" := TransferHeader."Sell-to Contact";
        TransferReceiptHeader."Sell-to Post Code" := TransferHeader."Sell-to Post Code";
    end;
    // tmy / Adarsh / 9-5-25 // flow fileds to psoted tranfer ship and receipt


    // TMY / ADARSH / Need to flow Type from Sales header to cust led entry / 30-5-25
    [EventSubscriber(ObjectType::Table, Database::"Sales Header", 'OnAfterCopySellToCustomerAddressFieldsFromCustomer', '', false, false)]
    local procedure CopyCustomFields(SellToCustomer: Record Customer; var SalesHeader: Record "Sales Header")
    begin
        SalesHeader.Type := SellToCustomer.Type;
    end;

    [EventSubscriber(ObjectType::Table, Database::"Gen. Journal Line", 'OnAfterCopyGenJnlLineFromSalesHeader', '', false, false)]
    local procedure CopyFromSalesHeader(SalesHeader: Record "Sales Header"; var GenJournalLine: Record "Gen. Journal Line")
    begin
        GenJournalLine.Type := SalesHeader.Type;
    end;

    [EventSubscriber(ObjectType::Table, Database::"Cust. Ledger Entry", 'OnAfterCopyCustLedgerEntryFromGenJnlLine', '', false, false)]
    local procedure CopyFromJournalToLedger(GenJournalLine: Record "Gen. Journal Line"; var CustLedgerEntry: Record "Cust. Ledger Entry")
    begin
        CustLedgerEntry.Type := GenJournalLine.Type;
    end;
    // TMY / ADARSH / Need to flow Type from Sales header to cust led entry / 30-5-25

    //TMY / AYAN / 310725 / adding reversal date on undo recept

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Undo Purchase Receipt Line", OnBeforeOnRun, '', false, false)]
    local procedure UndoPurchRcpt_OnBeforeOnRun(
    var PurchRcptLine: Record "Purch. Rcpt. Line";
    var IsHandled: Boolean;
    var SkipTypeCheck: Boolean;
    var HideDialog: Boolean)
    var
        ReportReversal: Report "Undo Posted Purch. Recept Line";
    begin
        Report.RunModal(Report::"Undo Posted Purch. Recept Line", true, false, PurchRcptLine);
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Undo Purchase Receipt Line", OnAfterCopyItemJnlLineFromPurchRcpt, '', false, false)]
    local procedure "Undo Purchase Receipt Line_OnAfterCopyItemJnlLineFromPurchRcpt"(var ItemJournalLine: Record "Item Journal Line"; PurchRcptHeader: Record "Purch. Rcpt. Header"; var PurchRcptLine: Record "Purch. Rcpt. Line"; var WhseUndoQty: Codeunit "Whse. Undo Quantity"; var ItemLedgEntryNo: Integer; var NextLineNo: Integer; var TempWhseJnlLine: Record "Warehouse Journal Line" temporary; var TempGlobalItemLedgerEntry: Record "Item Ledger Entry" temporary; var TempGlobalItemEntryRelation: Record "Item Entry Relation" temporary; var IsHandled: Boolean)
    begin
        ItemJournalLine."Reversal Date" := PurchRcptLine."Reversal Date";
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Item Jnl.-Post Line", OnAfterPostItemJnlLine, '', false, false)]
    local procedure "Item Jnl.-Post Line_OnAfterPostItemJnlLineForUndoPPR"(var Sender: Codeunit "Item Jnl.-Post Line"; var ItemJournalLine: Record "Item Journal Line"; ItemLedgerEntry: Record "Item Ledger Entry"; var ValueEntryNo: Integer; var InventoryPostingToGL: Codeunit "Inventory Posting To G/L"; CalledFromAdjustment: Boolean; CalledFromInvtPutawayPick: Boolean; var ItemRegister: Record "Item Register"; var ItemLedgEntryNo: Integer; var ItemApplnEntryNo: Integer; var WhseJnlRegisterLine: Codeunit "Whse. Jnl.-Register Line")
    begin
        ItemLedgerEntry."Reversal Date" := ItemJournalLine."Reversal Date";
        ItemLedgerEntry.Modify();
    end;












    var
        WhsRcptLine: Record "Warehouse Receipt Line";
        MfgSetup: Record "Manufacturing Setup";
        CostHandled: Boolean;
        Cnt: Integer;
}
