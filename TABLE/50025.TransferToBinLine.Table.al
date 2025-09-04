table 50025 "Transfer To Bin Line"
{
    Caption = 'Transfer To Bin Line';
    DataClassification = ToBeClassified;

    fields
    {
        field(1; "Document No."; Code[20])
        {
            Caption = 'Document No.';
        }
        field(2; "Line No."; Integer)
        {
            Caption = 'Line No.';
        }
        field(3; "Item No."; Code[20])
        {
            Caption = 'Item No.';
            TableRelation = Item WHERE(Type = CONST(Inventory),
                                        Blocked = CONST(false));
            ValidateTableRelation = false;


            trigger OnValidate()
            begin
                TrackingLine.Reset();
                TrackingLine.SetRange("Document No.", Rec."Document No.");
                TrackingLine.SetRange("Line No.", Rec."Line No.");
                TrackingLine.SetRange("Item No.", Rec."Item No.");
                if TrackingLine.FindSet() then begin
                    TrackingLine.DeleteAll();
                end;
            end;

        }
        field(4; Quantity; Decimal)
        {
            Caption = 'Quantity';
            DecimalPlaces = 0 : 5;
            MinValue = 0;

            trigger OnValidate()
            begin
                "Quantity (Base)" := CalcBaseQty(Quantity, FieldCaption(Quantity), FieldCaption("Quantity (Base)"));
                InitOutstandingQty();
                InitQtyToShip();
                TrackingLine.Reset();
                TrackingLine.SetRange("Document No.", Rec."Document No.");
                TrackingLine.SetRange("Line No.", Rec."Line No.");
                TrackingLine.SetRange("Item No.", Rec."Item No.");
                if TrackingLine.FindSet() then begin
                    TrackingLine.DeleteAll();
                end;
            end;

        }
        field(5; "Unit of Measure"; Code[20])
        {
            Caption = 'Unit of Measure';
            TableRelation = "Item Unit of Measure".Code WHERE("Item No." = FIELD("Item No."));
            trigger OnValidate()
            var
                Item: Record Item;
            begin
                TestField("Qty. to Ship", 0);
                TestField("Qty. Shipped (Base)", 0);
                TestField("Quantity Received", 0);
                TestField("Qty. Received (Base)", 0);
                TestField("Item No.");
                Item.Get("Item No.");
                Validate("Qty. per Unit of Measure", UOMMgt.GetQtyPerUnitOfMeasure(Item, "Unit of Measure"));
                "Gross Weight" := Item."Gross Weight" * "Qty. per Unit of Measure";
                "Net Weight" := Item."Net Weight" * "Qty. per Unit of Measure";
                "Unit Volume" := Item."Unit Volume" * "Qty. per Unit of Measure";
                "Units per Parcel" := Round(Item."Units per Parcel" / "Qty. per Unit of Measure", UOMMgt.QtyRndPrecision());
                "Qty. Rounding Precision" := UOMMgt.GetQtyRoundingPrecision(Item, "Unit of Measure");
                "Qty. Rounding Precision (Base)" := UOMMgt.GetQtyRoundingPrecision(Item, Item."Base Unit of Measure");
                Validate(Quantity);
            end;

        }
        field(6; "Qty. to Ship"; Decimal)
        {
            Caption = 'Qty. to Ship';
            DecimalPlaces = 0 : 5;
            MinValue = 0;

            trigger OnValidate()
            begin
                CheckItemCanBeShipped();
                "Qty. to Ship (Base)" := CalcBaseQty("Qty. to Ship", FieldCaption("Qty. to Ship"), FieldCaption("Qty. to Ship (Base)"));
                ValidateQuantityShipIsBalanced();

                TrackingLine.Reset();
                TrackingLine.SetRange("Document No.", Rec."Document No.");
                TrackingLine.SetRange("Line No.", Rec."Line No.");
                TrackingLine.SetRange("Item No.", Rec."Item No.");
                if TrackingLine.FindSet() then begin
                    TrackingLine.DeleteAll();
                end;
            end;
        }
        field(7; "Qty. to Receive"; Decimal)
        {
            Caption = 'Qty. to Receive';
            DecimalPlaces = 0 : 5;
            MinValue = 0;


        }
        field(8; "Qty. Shipped"; Decimal)
        {
            Caption = 'Quantity Shipped';
            DecimalPlaces = 0 : 5;
            Editable = false;

            trigger OnValidate()
            begin
                "Qty. Shipped (Base)" := CalcBaseQty("Qty. Shipped", FieldCaption("Qty. Shipped"), FieldCaption("Qty. Shipped (Base)"));
                InitOutstandingQty();
                InitQtyToShip();

                TrackingLine.Reset();
                TrackingLine.SetRange("Document No.", Rec."Document No.");
                TrackingLine.SetRange("Line No.", Rec."Line No.");
                TrackingLine.SetRange("Item No.", Rec."Item No.");
                if TrackingLine.FindSet() then begin
                    TrackingLine.DeleteAll();
                end;
            end;


        }
        field(9; "Quantity Received"; Decimal)
        {
            Caption = 'Quantity Received';
            DecimalPlaces = 0 : 5;
            Editable = false;


        }
        field(10; Status; Option)
        {
            Caption = 'Status';
            Editable = false;
            OptionCaption = 'Open,Released';
            OptionMembers = Open,Released;
        }
        field(11; "Shortcut Dimension 1 Code"; Code[20])
        {
            CaptionClass = '1,2,1';
            Caption = 'Shortcut Dimension 1 Code';
            TableRelation = "Dimension Value".Code WHERE("Global Dimension No." = CONST(1),
                                                          Blocked = CONST(false));


        }
        field(12; "Shortcut Dimension 2 Code"; Code[20])
        {
            CaptionClass = '1,2,2';
            Caption = 'Shortcut Dimension 2 Code';
            TableRelation = "Dimension Value".Code WHERE("Global Dimension No." = CONST(2),
                                                          Blocked = CONST(false));


        }
        field(13; Description; Text[100])
        {
            Caption = 'Description';
            TableRelation = Item WHERE(Type = CONST(Inventory),
                                        Blocked = CONST(false));
            ValidateTableRelation = false;


        }
        field(14; "Gen. Prod. Posting Group"; Code[20])
        {
            Caption = 'Gen. Prod. Posting Group';
            TableRelation = "Gen. Product Posting Group";


        }
        field(15; "Inventory Posting Group"; Code[20])
        {
            Caption = 'Inventory Posting Group';
            TableRelation = "Inventory Posting Group";


        }
        field(16; "Quantity (Base)"; Decimal)
        {
            Caption = 'Quantity (Base)';
            DecimalPlaces = 0 : 5;
            MinValue = 0;


        }
        field(17; "Outstanding Qty. (Base)"; Decimal)
        {
            Caption = 'Outstanding Qty. (Base)';
            DecimalPlaces = 0 : 5;
            Editable = false;
        }
        field(18; "Qty. to Ship (Base)"; Decimal)
        {
            Caption = 'Qty. to Ship (Base)';
            DecimalPlaces = 0 : 5;
            MinValue = 0;


        }
        field(19; "Qty. Shipped (Base)"; Decimal)
        {
            Caption = 'Qty. Shipped (Base)';
            DecimalPlaces = 0 : 5;
            Editable = false;
        }
        field(20; "Qty. to Receive (Base)"; Decimal)
        {
            Caption = 'Qty. to Receive (Base)';
            DecimalPlaces = 0 : 5;
            MinValue = 0;


        }
        field(21; "Qty. Received (Base)"; Decimal)
        {
            Caption = 'Qty. Received (Base)';
            DecimalPlaces = 0 : 5;
            Editable = false;
        }
        field(22; "Qty. per Unit of Measure"; Decimal)
        {
            Caption = 'Qty. per Unit of Measure';
            DecimalPlaces = 0 : 5;
            Editable = false;
            InitValue = 1;
        }
        field(23; "Base Unit of Measure Code"; Code[10])
        {
            Caption = 'Base Unit of Measure';
            TableRelation = "Item Unit of Measure".Code WHERE("Item No." = FIELD("Item No."));


        }
        field(24; "Outstanding Quantity"; Decimal)
        {
            Caption = 'Outstanding Quantity';
            DecimalPlaces = 0 : 5;
            Editable = false;
        }
        field(25; "Gross Weight"; Decimal)
        {
            Caption = 'Gross Weight';
            DecimalPlaces = 0 : 5;
        }
        field(26; "Net Weight"; Decimal)
        {
            Caption = 'Net Weight';
            DecimalPlaces = 0 : 5;
        }
        field(27; "Unit Volume"; Decimal)
        {
            Caption = 'Unit Volume';
            DecimalPlaces = 0 : 5;
        }
        field(28; "Qty. Rounding Precision"; Decimal)
        {
            Caption = 'Qty. Rounding Precision';
            InitValue = 0;
            DecimalPlaces = 0 : 5;
            MinValue = 0;
            MaxValue = 1;
            Editable = false;
        }
        field(29; "Qty. Rounding Precision (Base)"; Decimal)
        {
            Caption = 'Qty. Rounding Precision (Base)';
            InitValue = 0;
            DecimalPlaces = 0 : 5;
            MinValue = 0;
            MaxValue = 1;
            Editable = false;
        }
        field(30; "Variant Code"; Code[10])
        {
            Caption = 'Variant Code';
            TableRelation = "Item Variant".Code WHERE("Item No." = FIELD("Item No."));


        }
        field(31; "Units per Parcel"; Decimal)
        {
            Caption = 'Units per Parcel';
            DecimalPlaces = 0 : 5;
        }
        field(32; "Description 2"; Text[50])
        {
            Caption = 'Description 2';
        }
        field(33; "In-Transit Code"; Code[10])
        {
            Caption = 'In-Transit Code';
            Editable = false;
            TableRelation = Location WHERE("Use As In-Transit" = CONST(true));


        }
        field(34; "Qty. in Transit"; Decimal)
        {
            Caption = 'Qty. in Transit';
            DecimalPlaces = 0 : 5;
            Editable = false;
        }
        field(35; "Qty. in Transit (Base)"; Decimal)
        {
            Caption = 'Qty. in Transit (Base)';
            DecimalPlaces = 0 : 5;
            Editable = false;
        }
        field(36; "Transfer-from Code"; Code[10])
        {
            Caption = 'Transfer-from Code';
            Editable = false;
            // TableRelation = Location;
            TableRelation = Location WHERE("Use As In-Transit" = CONST(false));


        }
        field(37; "Transfer-to Code"; Code[10])
        {
            Caption = 'Transfer-to Code';
            Editable = false;
            TableRelation = Location;


        }
        field(38; "Shipment Date"; Date)
        {
            Caption = 'Shipment Date';


        }
        field(39; "Receipt Date"; Date)
        {
            Caption = 'Receipt Date';


        }
        field(40; "Derived From Line No."; Integer)
        {
            Caption = 'Derived From Line No.';
            TableRelation = "Transfer Line"."Line No." WHERE("Document No." = FIELD("Document No."));
        }
        field(41; "Shipping Agent Code"; Code[10])
        {
            AccessByPermission = TableData "Shipping Agent Services" = R;
            Caption = 'Shipping Agent Code';
            TableRelation = "Shipping Agent";


        }
        field(42; "Shipping Agent Service Code"; Code[10])
        {
            Caption = 'Shipping Agent Service Code';
            TableRelation = "Shipping Agent Services".Code WHERE("Shipping Agent Code" = FIELD("Shipping Agent Code"));


        }
        field(43; "Appl.-to Item Entry"; Integer)
        {
            AccessByPermission = TableData Item = R;
            Caption = 'Appl.-to Item Entry';

            trigger OnLookup()
            begin

            end;


        }
        field(50; "Reserved Quantity Inbnd."; Decimal)
        {
            CalcFormula = Sum("Reservation Entry".Quantity WHERE("Source ID" = FIELD("Document No."),
                                                                  "Source Ref. No." = FIELD("Line No."),
                                                                  "Source Type" = CONST(5741),
                                                                  "Source Subtype" = CONST("1"),
                                                                  "Source Prod. Order Line" = FIELD("Derived From Line No."),
                                                                  "Reservation Status" = CONST(Reservation)));
            Caption = 'Reserved Quantity Inbnd.';
            DecimalPlaces = 0 : 5;
            Editable = false;
            FieldClass = FlowField;
        }
        field(51; "Reserved Quantity Outbnd."; Decimal)
        {
            CalcFormula = - Sum("Reservation Entry".Quantity WHERE("Source ID" = FIELD("Document No."),
                                                                   "Source Ref. No." = FIELD("Line No."),
                                                                   "Source Type" = CONST(5741),
                                                                   "Source Subtype" = CONST("0"),
                                                                   "Source Prod. Order Line" = FIELD("Derived From Line No."),
                                                                   "Reservation Status" = CONST(Reservation)));
            Caption = 'Reserved Quantity Outbnd.';
            DecimalPlaces = 0 : 5;
            Editable = false;
            FieldClass = FlowField;
        }
        field(52; "Reserved Qty. Inbnd. (Base)"; Decimal)
        {
            CalcFormula = Sum("Reservation Entry"."Quantity (Base)" WHERE("Source ID" = FIELD("Document No."),
                                                                           "Source Ref. No." = FIELD("Line No."),
                                                                           "Source Type" = CONST(5741),
                                                                           "Source Subtype" = CONST("1"),
                                                                           "Source Prod. Order Line" = FIELD("Derived From Line No."),
                                                                           "Reservation Status" = CONST(Reservation)));
            Caption = 'Reserved Qty. Inbnd. (Base)';
            DecimalPlaces = 0 : 5;
            Editable = false;
            FieldClass = FlowField;
        }
        field(53; "Reserved Qty. Outbnd. (Base)"; Decimal)
        {
            CalcFormula = - Sum("Reservation Entry"."Quantity (Base)" WHERE("Source ID" = FIELD("Document No."),
                                                                            "Source Ref. No." = FIELD("Line No."),
                                                                            "Source Type" = CONST(5741),
                                                                            "Source Subtype" = CONST("0"),
                                                                            "Source Prod. Order Line" = FIELD("Derived From Line No."),
                                                                            "Reservation Status" = CONST(Reservation)));
            Caption = 'Reserved Qty. Outbnd. (Base)';
            DecimalPlaces = 0 : 5;
            Editable = false;
            FieldClass = FlowField;
        }
        field(54; "Shipping Time"; DateFormula)
        {
            AccessByPermission = TableData "Shipping Agent Services" = R;
            Caption = 'Shipping Time';


        }
        field(55; "Reserved Quantity Shipped"; Decimal)
        {
            CalcFormula = Sum("Reservation Entry".Quantity WHERE("Source ID" = FIELD("Document No."),
                                                                  "Source Ref. No." = FILTER(<> 0),
                                                                  "Source Type" = CONST(5741),
                                                                  "Source Subtype" = CONST("1"),
                                                                  "Source Prod. Order Line" = FIELD("Line No."),
                                                                  "Reservation Status" = CONST(Reservation)));
            Caption = 'Reserved Quantity Shipped';
            DecimalPlaces = 0 : 5;
            Editable = false;
            FieldClass = FlowField;
        }
        field(56; "Reserved Qty. Shipped (Base)"; Decimal)
        {
            CalcFormula = Sum("Reservation Entry"."Quantity (Base)" WHERE("Source ID" = FIELD("Document No."),
                                                                           "Source Ref. No." = FILTER(<> 0),
                                                                           "Source Type" = CONST(5741),
                                                                           "Source Subtype" = CONST("1"),
                                                                           "Source Prod. Order Line" = FIELD("Line No."),
                                                                           "Reservation Status" = CONST(Reservation)));
            Caption = 'Reserved Qty. Shipped (Base)';
            DecimalPlaces = 0 : 5;
            Editable = false;
            FieldClass = FlowField;
        }
        field(70; "Direct Transfer"; Boolean)
        {
            Caption = 'Direct Transfer';
        }

        field(71; Remark; Text[500])
        {
            DataClassification = ToBeClassified;
        }
        field(72; "Dimension Set ID"; Integer)
        {
            Caption = 'Dimension Set ID';
            Editable = false;
            TableRelation = "Dimension Set Entry";

            trigger OnLookup()
            begin
                // ShowDimensions();
            end;


        }
        field(73; "Item Category Code"; Code[20])
        {
            Caption = 'Item Category Code';
            TableRelation = "Item Category";
        }
        field(74; "Product Group Code"; Code[10])
        {
            Caption = 'Product Group Code';
            ObsoleteReason = 'Product Groups became first level children of Item Categories.';
            ObsoleteState = Removed;
            ObsoleteTag = '15.0';
        }
        field(75; "Whse. Inbnd. Otsdg. Qty (Base)"; Decimal)
        {
            BlankZero = true;
            CalcFormula = Sum("Warehouse Receipt Line"."Qty. Outstanding (Base)" WHERE("Source Type" = CONST(5741),
                                                                                        "Source Subtype" = CONST("1"),
                                                                                        "Source No." = FIELD("Document No."),
                                                                                        "Source Line No." = FIELD("Line No.")));
            Caption = 'Whse. Inbnd. Otsdg. Qty (Base)';
            DecimalPlaces = 0 : 5;
            Editable = false;
            FieldClass = FlowField;
        }
        field(76; "Whse Outbnd. Otsdg. Qty (Base)"; Decimal)
        {
            BlankZero = true;
            CalcFormula = Sum("Warehouse Shipment Line"."Qty. Outstanding (Base)" WHERE("Source Type" = CONST(5741),
                                                                                         "Source Subtype" = CONST("0"),
                                                                                         "Source No." = FIELD("Document No."),
                                                                                         "Source Line No." = FIELD("Line No.")));
            Caption = 'Whse Outbnd. Otsdg. Qty (Base)';
            DecimalPlaces = 0 : 5;
            Editable = false;
            FieldClass = FlowField;
        }
        field(77; "Completely Shipped"; Boolean)
        {
            Caption = 'Completely Shipped';
            Editable = false;
        }
        field(78; "Completely Received"; Boolean)
        {
            Caption = 'Completely Received';
            Editable = false;
        }
        field(79; "Outbound Whse. Handling Time"; DateFormula)
        {
            Caption = 'Outbound Whse. Handling Time';


        }
        field(80; "Inbound Whse. Handling Time"; DateFormula)
        {
            Caption = 'Inbound Whse. Handling Time';


        }
        field(81; "Transfer-from Bin Code"; Code[20])
        {
            Caption = 'Transfer-from Bin Code';
            TableRelation = "Bin Content"."Bin Code" WHERE("Location Code" = FIELD("Transfer-from Code"), "Item No." = FIELD("Item No."), Quantity = filter(> 0));


        }
        field(82; "Transfer-To Bin Code"; Code[20])
        {
            Caption = 'Transfer-To Bin Code';
            TableRelation = Bin.Code WHERE("Location Code" = FIELD("Transfer-from Code"));


        }
        field(83; "Planning Flexibility"; Enum "Reservation Planning Flexibility")
        {
            Caption = 'Planning Flexibility';


        }

        field(84; "Delivery No."; Decimal)
        {
            DataClassification = ToBeClassified;
        }
        field(85; "WB Ticket No."; code[20])
        {
            DataClassification = ToBeClassified;
            // trigger OnValidate()
            // var
            //     TransferToBinLine: Record "Transfer To Bin Line";
            //     TransferToBinHeader: Record "Transfer To Bin Header";
            //     InspectDataSheets: Codeunit "Inspection Data Sheets";

            // begin
            //     TransferToBinLine.Reset();
            //     TransferToBinLine.SetRange("Document No.", rec."Document No.");
            //     TransferToBinLine.SetRange("Line No.", rec."Line No.");
            //     if TransferToBinLine.FindFirst() then begin
            //         TransferToBinLine."WB Ticket No." := rec."WB Ticket No.";
            //         TransferToBinLine."Vehicle/Equipment No." := rec."Vehicle/Equipment No.";
            //         TransferToBinLine."Document No." := rec."Document No.";
            //         if TransferToBinLine."Line No." = rec."Line No." then
            //             TransferToBinLine."Line No." := rec."Line No."
            //         else
            //             Error('Cannot insert the Invalid Line no');

            //     end;
            //     TransferToBinHeader.Reset();
            //     TransferToBinHeader.SetRange("No.", rec."Document No.");
            //     if TransferToBinHeader.FindFirst() then begin
            //         InspectDataSheets.CreateTransToBinLineInspectDataSheet(TransferToBinHeader, TransferToBinLine);
            //     end;
            // end;
        }
        field(86; "Vehicle/Equipment No."; Code[20])
        {
            DataClassification = ToBeClassified;
        }
        field(87; "Qty from WB"; Decimal)
        {
            DataClassification = ToBeClassified;
        }
        field(88; "Spec ID"; Code[20]) { DataClassification = CustomerContent; Description = 'QC1.00'; TableRelation = "Specification Header"; }
        field(89; "Trans Type"; Option)
        {
            DataClassification = ToBeClassified;
            OptionMembers = "92-LOCATION TRANSFER";
        }
        field(90; "PACKED ITEM"; Code[20])
        {
            DataClassification = ToBeClassified;
        }
        field(91; "WB Qunatity "; Decimal)

        {
            DataClassification = ToBeClassified;
            Caption = 'WB Quantity ';
            Editable = false;
        }

        field(92; "Journal Batch Name"; Code[20])
        {
            DataClassification = ToBeClassified;

        }
        field(93; "Journal Template Name"; Code[20])
        {
            DataClassification = ToBeClassified;
        }
        field(96; "POC UOM"; code[10])
        {
            DataClassification = ToBeClassified;
        }
        //tmy / adarsh/23-1-25
        field(97; "Closed"; Boolean)
        {
            DataClassification = ToBeClassified;
        }
        //tmy adarsh 23-1-25

        // field(94; "Journal Created"; Boolean)
        // {
        //     DataClassification = ToBeClassified;
        // }
        // field(95; "Journal Posted"; Boolean)
        // {
        //     DataClassification = ToBeClassified;
        // }

    }

    keys
    {
        key(Key1; "Document No.", "Line No.")
        {
            Clustered = true;
        }

    }


    var
        TrToBinHdr: Record "Transfer To Bin Header";
        TrackingLine: Record "Transfer Item Tracking";
        UOMMgt: Codeunit "Unit of Measure Management";

    trigger OnInsert()
    var
        TransLine2: Record "Transfer To Bin Line";
        TransHdr: Record "Transfer To Bin Header";
        IsHandled: Boolean;
    begin

        TransHdr.Reset();
        TransHdr.SetRange("No.", "Document No.");
        if TransHdr.FindFirst() then begin
            if TransHdr.Status = TransHdr.Status::Released then
                Error('Cannot add new line as document is released!');
        end;

        TransLine2.Reset();
        TransLine2.SetFilter("Document No.", TrToBinHdr."No.");
        if TransLine2.FindLast() then
            // if "Line No." = 0 then
                "Line No." := rec."Line No." //+ 10000
        else
            "Line No." := 10000;

        IF Rec."Journal Template Name" = '' then
            Rec."Journal Template Name" := 'RECLASS';
        IF Rec."Journal Batch Name" = '' Then
            Rec."Journal Batch Name" := 'DEFAULT';

        TrToBinHdr.Reset();
        TrToBinHdr.SetRange("No.", Rec."Document No.");
        If TrToBinHdr.FindFirst() then
            Rec.Validate("Transfer-from Code", TrToBinHdr."Transfer-from Code");


    end;

    // trigger OnInsert()
    // begin
    //     rec."Transaction Type" := 92;
    // end;

    trigger OnModify()
    begin
        // IF Rec."Transfer-from Code" = '' then begin
        //     TrToBinHdr.Reset();
        //     TrToBinHdr.SetRange("No.", Rec."Document No.");
        //     If TrToBinHdr.FindFirst() then
        //         Rec.Validate("Transfer-from Code", TrToBinHdr."Transfer-from Code");
        // end;
        TrackingLine.Reset();
        TrackingLine.SetRange("Document No.", Rec."Document No.");
        TrackingLine.SetRange("Line No.", Rec."Line No.");
        TrackingLine.SetRange("Item No.", Rec."Item No.");
        if TrackingLine.FindSet() then begin
        end;

    end;

    trigger OnDelete()
    var
        TransHdr: Record "Transfer To Bin Header";
    begin
        TransHdr.Reset();
        TransHdr.SetRange("No.", "Document No.");
        if TransHdr.FindFirst() then begin
            if TransHdr.Status = TransHdr.Status::Released then
                Error('Cannot delete line as document is released!');
        end;
        IF Rec."Qty. Shipped" > 0 then
            Error('This has been posted. Cannot delete this line.');
        TrackingLine.Reset();
        TrackingLine.SetRange("Document No.", Rec."Document No.");
        TrackingLine.SetRange("Line No.", Rec."Line No.");
        TrackingLine.SetRange("Item No.", Rec."Item No.");
        if TrackingLine.FindSet() then begin
            TrackingLine.DeleteAll();
        end;
    end;

    local procedure CalcBaseQty(Qty: Decimal; FromFieldName: Text; ToFieldName: Text): Decimal
    begin
        exit(UOMMgt.CalcBaseQty(
            "Item No.", "Variant Code", "Unit of Measure", Qty, "Qty. per Unit of Measure", "Qty. Rounding Precision (Base)", FieldCaption("Qty. Rounding Precision"), FromFieldName, ToFieldName));
    end;

    procedure InitOutstandingQty()
    begin
        "Outstanding Quantity" := Quantity - "Qty. Shipped";
        "Outstanding Qty. (Base)" := "Quantity (Base)" - "Qty. Shipped (Base)";
        "Completely Shipped" := (Quantity <> 0) and ("Outstanding Quantity" = 0);
    end;

    procedure InitQtyToShip()
    begin
        "Qty. to Ship" := "Outstanding Quantity";
        "Qty. to Ship (Base)" := "Outstanding Qty. (Base)";
    end;

    local procedure ValidateQuantityShipIsBalanced()
    begin
        ValidateQtyIsBalanced(Quantity, "Quantity (Base)", "Qty. to Ship", "Qty. to Ship (Base)", "Qty. Shipped", "Qty. Shipped (Base)");
    end;

    local procedure CheckItemCanBeShipped()
    var
        Text005: Label 'You cannot ship more than %1 units.';
        Text006: Label 'All items have been shipped.';
    begin
        if "Qty. to Ship" > "Outstanding Quantity" then
            if "Outstanding Quantity" > 0 then
                Error(
                  Text005,
                  "Outstanding Quantity")
            else
                Error(Text006);
    end;

    procedure ValidateQtyIsBalanced(TotalQty: Decimal; TotalQtyBase: Decimal; QtyToHandle: Decimal; QtyToHandleBase: Decimal; QtyHandled: Decimal; QtyHandledBase: Decimal)
    var
        RemainingQty: Decimal;
        RemainingQtyBase: Decimal;
        QtyImbalanceDetectedErr: Label 'This will cause the quantity and base quantity fields to be out of balance.';

    begin
        RemainingQty := TotalQty - (QtyToHandle + QtyHandled);
        RemainingQtyBase := TotalQtyBase - (QtyToHandleBase + QtyHandledBase);

        if ((RemainingQty = 0) and (RemainingQtyBase <> 0)) or ((RemainingQtyBase = 0) and (RemainingQty <> 0)) then
            Error(QtyImbalanceDetectedErr);
    end;
}
