page 50070 "Transfer Item Tracking"
{
    Caption = 'Transfer Item Tracking';
    DataCaptionFields = "Document No.", "Source Line No.", "Item No.";
    DelayedInsert = true;
    AutoSplitKey = true;
    PageType = Worksheet;
    SourceTable = "Transfer Item Tracking";


    layout
    {
        area(Content)
        {

            group(Contro0A)
            {
                ShowCaption = false;
                fixed(Control0A1)
                {
                    ShowCaption = false;
                    group(Source)
                    {
                        Caption = 'Source';
                        field(SourceCaption; 'Transfer Bin Lines')
                        {
                            ApplicationArea = ItemTracking;
                            Editable = false;
                            ShowCaption = false;
                        }
                        field("Quantity (Base)"; "Source Qty")
                        {
                            ApplicationArea = ItemTracking;
                            Caption = 'Quantity';
                            BlankZero = true;
                            DecimalPlaces = 0 : 5;
                            Editable = false;
                            ToolTip = 'Specifies the quantity of the item that corresponds to the document line, which is indicated by 0 in the Undefined fields.';
                        }

                    }
                    group("Item Tracking")
                    {
                        Caption = 'Item Tracking';
                        field(TrackingCaption; 'Item Tracking')
                        {
                            ApplicationArea = ItemTracking;
                            Visible = false;
                            ShowCaption = false;
                        }
                        field("Quantity (Tracking)"; "Item Tracking Qty")
                        {
                            ApplicationArea = ItemTracking;
                            Caption = 'Quantity';
                            BlankZero = true;
                            DecimalPlaces = 0 : 5;
                            Editable = false;
                            ToolTip = 'Specifies the item-tracked quantity of the item that corresponds to the document line, which is indicated by 0 in the Undefined fields.';


                        }
                    }
                    group(Undefined)
                    {
                        Caption = 'Balance';
                        field(BalanceCaption; 'Remaining')
                        {
                            ApplicationArea = ItemTracking;
                            Visible = false;
                            ShowCaption = false;
                        }
                        field("Remaining Qty"; "Balance Qty")
                        {
                            ApplicationArea = ItemTracking;
                            BlankZero = true;
                            Caption = 'Undefined Quantity';
                            DecimalPlaces = 0 : 5;
                            Editable = false;
                            ToolTip = 'Specifies the item-tracked quantity that remains to be assigned, according to the document quantity.';
                        }
                    }
                }
            }
            repeater(Control1)
            {
                ShowCaption = false;
                field("Item No."; Rec."Item No.")
                {
                    ApplicationArea = all;
                    Editable = false;
                }
                field("Lot No."; Rec."Lot No.")
                {
                    ApplicationArea = All;
                    NotBlank = true;
                    ShowMandatory = true;
                    ToolTip = 'Specifies the value of the Lot No. field.', Comment = '%';

                    trigger OnLookup(var Text: Text): Boolean // entry summery
                    var
                        ItemLedgEntry: Record "Item Ledger Entry";
                        WharehouseEntry: Record "Warehouse Entry";
                        LotNoList: Text;
                        location: Record Location;
                        LotNo: Code[50];
                        LotAvailableQty: Decimal;
                    begin
                        LotNoList := '';
                        ItemLedgEntry.Reset();
                        ItemLedgEntry.SetCurrentKey("Lot No.");
                        ItemLedgEntry.SetRange("Item No.", Rec."Item No.");
                        ItemLedgEntry.SetRange("Location Code", rec."Location Code");
                        ItemLedgEntry.SetFilter("Remaining Quantity", '>%1', 0);
                        ItemLedgEntry.SetFilter("Lot No.", '<>%1', '');
                        if ItemLedgEntry.FindSet() then begin
                            repeat
                                // if ItemLedgEntry."Lot No." <> '' then begin
                                if (LotNo = '') or (LotNo <> ItemLedgEntry."Lot No.") then begin
                                    if LotNoList = '' then
                                        LotNoList := ItemLedgEntry."Lot No."
                                    else
                                        LotNoList := LotNoList + '|' + Format(ItemLedgEntry."Lot No.");
                                end;
                                LotNo := ItemLedgEntry."Lot No.";
                            until ItemLedgEntry.Next() = 0;
                        end;


                        WharehouseEntry.Reset();
                        WharehouseEntry.SetRange("Item No.", rec."Item No.");
                        WharehouseEntry.SetRange("Location Code", rec."Location Code");

                        location.get(Rec."Location Code");
                        If location."Bin Mandatory" then
                            WharehouseEntry.SetRange("Bin Code", rec."Bin Code");

                        WharehouseEntry.SetFilter("Entry Type", '%1|%2', WharehouseEntry."Entry Type"::"Positive Adjmt.", WharehouseEntry."Entry Type"::Movement);
                        if LotNoList <> '' then
                            WharehouseEntry.SetFilter("Lot No.", LotNoList);
                        if WharehouseEntry.FindSet() then begin
                            if Page.RunModal(Page::"Temp Lot Select", WharehouseEntry) = Action::LookupOK then begin
                                rec.Validate("Lot No.", WharehouseEntry."Lot No.");
                                checkLot();
                                rec.Validate("Lot Qty", "Balance Qty");
                                // TMY / AYAN / 241024 / #Bug-375: 2. At the item tracking lot selection only show the lot qty.
                                LotAvailableQty := GetLotQty();
                                IF LotAvailableQty < "Balance Qty" then
                                    rec.Validate("Lot Qty", LotAvailableQty)
                                Else
                                    rec.Validate("Lot Qty", "Balance Qty");


                                Rec.Modify();
                                calculateTotalQty();


                            end;
                        end;
                    end;

                    trigger OnValidate()
                    var
                        WarehouseEntry: Record "Warehouse Entry";
                        AvailableBinQty: Decimal;
                    begin
                        checkLot();
                    end;
                }
                field("Lot Qty"; REC."Lot Qty")
                {
                    ApplicationArea = all;
                    NotBlank = true;
                    ShowMandatory = true;

                    trigger OnValidate()
                    var
                        WarehouseEntry: Record "Warehouse Entry";
                        AvailableBinQty: Decimal;
                        total: Decimal;
                    begin
                        //checking bin available qty
                        WarehouseEntry.Reset();
                        WarehouseEntry.SetRange("Item No.", rec."Item No.");
                        WarehouseEntry.SetRange("Location Code", rec."Location Code");
                        WarehouseEntry.SetRange("Lot No.", rec."Lot No.");
                        WarehouseEntry.SetRange("Bin Code", rec."Bin Code");
                        if WarehouseEntry.FindSet() then
                            repeat
                                AvailableBinQty := AvailableBinQty + WarehouseEntry.Quantity;
                            until WarehouseEntry.Next() = 0;


                        IF rec."Lot Qty" > AvailableBinQty then
                            Rec.FieldError(rec."Lot Qty", 'Lot Qty is exciding Bin available Quantity');

                        if rec."Lot Qty" > BaseQty then
                            rec.FieldError("Lot Qty", 'Lot Qty exciding Base Quantity.');


                        rec.Modify();

                        calculateTotalQty()

                    end;

                }
            }
        }
    }

    trigger OnModifyRecord(): Boolean
    begin

        calculateTotalQty();

        //Add A checkLot fn
        // checkLot()
        //need remmaining check
    end;



    local procedure checkLot()
    var
        trnsTracking: Record "Transfer Item Tracking";
    begin
        If Rec."Lot No." <> '' then begin
            trnsTracking.Reset();
            trnsTracking.SetRange("Document No.", rec."Document No.");
            trnsTracking.SetRange("Source Line No.", rec."Source Line No.");
            if trnsTracking.FindSet() then begin
                repeat
                    if trnsTracking."Lot No." = rec."Lot No." then
                        rec.FieldError("Lot No.", 'Lot already exist!');
                until trnsTracking.Next() = 0;
            end;
        end;

    end;

    local procedure calculateTotalQty()
    var
        total: decimal;
    begin


        total := 0;
        if rec.FindSet() then begin
            repeat
                total += rec."Lot Qty";
            until rec.next() = 0;
            IF BaseQty < total then begin
                rec.Delete();
                Error('Lot Qunatity exciding source quantity.');

            end;


            TotalLotQTY := 0;
            TotalLotQTY := total;
            "Item Tracking Qty" := total;
            "Balance Qty" := "Source Qty" - "Item Tracking Qty";
            TotalUndefinedQTY := BaseQty - TotalLotQTY;
        end;

    end;




    var
        BaseQty: decimal;
        TotalLotQTY: decimal;
        TotalUndefinedQTY: decimal;

        "Source Qty": Decimal;
        "Item Tracking Qty": Decimal;
        "Balance Qty": Decimal;


    trigger OnAfterGetRecord()
    begin

        "Source Qty" := 0;
        "Item Tracking Qty" := 0;
        "Balance Qty" := 0;

        TotalLotQTY := 0;
        TotalUndefinedQTY := 0;

        fetchRecod();


    end;

    trigger OnDeleteRecord(): Boolean
    begin
        "Source Qty" := 0;
        "Item Tracking Qty" := 0;
        "Balance Qty" := 0;

        TotalLotQTY := 0;
        TotalUndefinedQTY := 0;

        fetchRecod();
    end;


    local procedure fetchRecod()
    var
        TransRecord: Record "Transfer Item Tracking";
    begin
        TransRecord.Reset();
        TransRecord.SetRange("Document No.", rec."Document No.");
        TransRecord.SetRange("Source Line No.", rec."Source Line No.");
        if TransRecord.FindSet() then begin
            repeat
                "Source Qty" := TransRecord.Quantity;
                BaseQty := TransRecord.Quantity;

                // If BaseQty <> TotalLotQTY then begin
                TotalLotQTY := TotalLotQTY + TransRecord."Lot Qty";
                // end;
                "Item Tracking Qty" := TotalLotQTY;

                "Balance Qty" := "Source Qty" - "Item Tracking Qty";
                TotalUndefinedQTY := BaseQty - TotalLotQTY;
            until TransRecord.Next() = 0;


        end;


    end;

    trigger OnNewRecord(BelowxRec: Boolean)
    begin
        IF xRec."Document No." <> '' then
            rec.Validate("Document No.", xRec."Document No.");
        IF xRec."Source Line No." <> 0 then
            rec.Validate("Source Line No.", xRec."Source Line No.");
        IF xRec."Item No." <> '' then
            Rec.Validate("Item No.", xRec."Item No.");
        IF xRec."Location Code" <> '' then
            Rec.Validate("Location Code", xRec."Location Code");
        IF xRec."Bin Code" <> '' then
            Rec.Validate("Bin Code", xRec."Bin Code");
        IF xRec.Quantity <> 0 then
            Rec.Validate(Quantity, xRec.Quantity);
        Rec.Insert();

        "Source Qty" := 0;
        "Item Tracking Qty" := 0;
        "Balance Qty" := 0;

        TotalLotQTY := 0;
        TotalUndefinedQTY := 0;

        fetchRecod();
    end;

    trigger OnQueryClosePage(CloseAction: Action): Boolean
    var
        total: Decimal;
    begin
        if Rec.FindSet() then
            repeat
                If (Rec."Lot No." = '') OR (Rec."Lot Qty" = 0) then
                    Rec.Delete();
            until Rec.Next() = 0;


        IF "Balance Qty" <> 0 then
            if Confirm('There are balance remaing! If you continue item tracking will be deleted', true) then begin
                if rec.FindSet() then
                    rec.DeleteAll();
                exit(true);
            end
            else
                exit(false);
        // Error('There are balance remaing!');

    end;


    // TMY / AYAN / 241024 / #Bug-375: 2. At the item tracking lot selection only show the lot qty.
    procedure GetLotQty(): Decimal
    var
        WarehouseEntry: Record "Warehouse Entry";
        Location: Record Location;
        availableQty: Decimal;
        currentBin: code[20];
    begin
        IF Rec."Lot No." <> '' then begin
            availableQty := 0;
            currentBin := rec."Bin Code";
            WarehouseEntry.Reset();
            WarehouseEntry.SetRange("Item No.", rec."Item No.");
            WarehouseEntry.SetRange("Location Code", rec."Location Code");
            WarehouseEntry.SetRange("Lot No.", rec."Lot No.");
            Location.get(Rec."Location Code");
            If Location."Bin Mandatory" then
                WarehouseEntry.SetRange("Bin Code", rec."Bin Code");
            if WarehouseEntry.FindSet() then
                repeat
                    availableQty := availableQty + WarehouseEntry.Quantity;

                until WarehouseEntry.Next() = 0;
            exit(availableQty);
        end;
    end;




}
