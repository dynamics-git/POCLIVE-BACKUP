table 50409 "Inspection Lot"
{
    // version QC1.00

    //  Software Technologies
    // -----------------------------------------
    // Project : Quality Control Addon
    // QC1.00.00
    // No. Sign          Dev     Date            Description
    // --------------------------------------------------------------------------
    // 01  QC1.00.00     GB   07-20-09  New Table

    Caption = 'Inspection Lot';
    LookupPageID = "Inspection Lots";
    DataClassification = CustomerContent;

    fields
    {
        field(1; "Document No."; Code[20])
        {
            Caption = 'Document No.';
            TableRelation = "Purch. Rcpt. Header";
        }
        field(2; "Purch. Line No."; Integer)
        {
            Caption = 'Purch. Line No.';
        }
        field(3; "Line No."; Integer)
        {
            Caption = 'Line No.';
        }
        field(4; "Item No."; Code[20])
        {
            Caption = 'Item No.';
            TableRelation = Item;
        }
        field(5; "Item Description"; Text[50])
        {
            Caption = 'Item Description';
        }
        field(6; "Lot No."; Code[20])
        {
            Caption = 'Lot No.';
        }
        field(7; Quantity; Decimal)
        {
            Caption = 'Quantity';
            MinValue = 0;

            trigger OnValidate();
            begin
                if Quantity <> 0 then begin
                    TESTFIELD(Quantity);
                    TESTFIELD("Inspect. Data Sheet Created", false);
                end;
            end;
        }
        field(8; "Spec ID"; Code[20])
        {
            Caption = 'Spec ID';
            TableRelation = "Specification Header";
        }
        field(9; "Inspect. Data Sheet Created"; Boolean)
        {
            Caption = 'Inspect. Data sheet Created';
        }
        field(10; "Return Receipt Line No."; Integer)
        {
            Description = 'SROQC1.0';
        }
        field(11; Type; Option)
        {
            Description = 'SROQC1.0';
            OptionCaption = '"  ,Return Order,Transfer Order,Reclassification"';
            OptionMembers = "  ","Return Order","Transfer Order",Reclassification;
        }
    }

    keys
    {
        key(Key1; "Document No.", "Purch. Line No.", "Lot No.")
        {
            SumIndexFields = Quantity;
        }
        key(Key2; "Document No.", "Item No.")
        {
            SumIndexFields = Quantity;
        }
    }

    fieldgroups
    {
    }

    trigger OnInsert();
    begin
        TESTFIELD(Quantity);
        PostPurchLine.SETRANGE("Document No.", "Document No.");
        PostPurchLine.SETRANGE("Line No.", "Purch. Line No.");
        PostPurchLine.FIND('-');

        //SROQC1.0
        if "Return Receipt Line No." = 0 then begin
            "Item No." := PostPurchLine."No.";
            "Item Description" := PostPurchLine.Description;
            "Spec ID" := PostPurchLine."Spec ID";
        end;
        //SROQC1.0
    end;

    var
        Item: Record Item;
        PostPurchLine: Record "Purch. Rcpt. Line";
        Text000: Label 'Quantity can not be changed as Inspection Data Sheets already exist for this lot.';

    procedure CopyItemTrackingLots();
    var
        ItemEntryRelation: Record "Item Entry Relation";
        ItemLedgEntry: Record "Item Ledger Entry";
        InspectLot: Record "Inspection Lot";
        TempItemLedgEntry: Record "Item Ledger Entry" temporary;
        LineNo: Integer;
        LotNo: Code[20];
        LotQuantity: Integer;
    begin
        ItemEntryRelation.SETCURRENTKEY("Source ID", "Source Type");
        ItemEntryRelation.SETRANGE("Source Type", DATABASE::"Purch. Rcpt. Line");
        ItemEntryRelation.SETRANGE("Source Subtype", 0);
        ItemEntryRelation.SETRANGE("Source ID", "Document No.");
        ItemEntryRelation.SETRANGE("Source Batch Name", '');
        ItemEntryRelation.SETRANGE("Source Prod. Order Line", 0);
        ItemEntryRelation.SETRANGE("Source Ref. No.", "Purch. Line No.");
        TempItemLedgEntry.DELETEALL;
        LineNo := 10000;
        if ItemEntryRelation.FIND('-') then begin
            repeat
                ItemLedgEntry.GET(ItemEntryRelation."Item Entry No.");
                TempItemLedgEntry := ItemLedgEntry;
                AddTempRecordSet(TempItemLedgEntry);
            until ItemEntryRelation.NEXT = 0;
        end;
        if TempItemLedgEntry.FIND('-') then begin
            InspectLot.SETRANGE("Document No.", "Document No.");
            InspectLot.SETRANGE("Purch. Line No.", "Purch. Line No.");
            if InspectLot.FIND('+') then
                LineNo := InspectLot."Line No.";
            InspectLot.INIT;
            repeat
                InspectLot."Document No." := "Document No.";
                InspectLot."Purch. Line No." := "Purch. Line No.";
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

    procedure CheckItemLotTracking();
    var
        ItemEntryRelation: Record "Item Entry Relation";
    begin
        ItemEntryRelation.SETCURRENTKEY("Source ID", "Source Type");
        ItemEntryRelation.SETRANGE("Source Type", DATABASE::"Purch. Rcpt. Line");
        ItemEntryRelation.SETRANGE("Source Subtype", 0);
        ItemEntryRelation.SETRANGE("Source ID", "Document No.");
        ItemEntryRelation.SETRANGE("Source Batch Name", '');
        ItemEntryRelation.SETRANGE("Source Prod. Order Line", 0);
        ItemEntryRelation.SETRANGE("Source Ref. No.", "Purch. Line No.");
        ItemEntryRelation.SETRANGE("Lot No.", '');
        if ItemEntryRelation.FIND('-') then
            ERROR('%1', ItemEntryRelation."Lot No.")
        else
            MESSAGE('test')
    end;
}

