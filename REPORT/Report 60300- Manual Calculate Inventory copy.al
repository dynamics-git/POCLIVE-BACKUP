// report 60300 "Manual Calculate Inventory"
// {
//     Caption = 'Manual Calculate Inventory';
//     // ProcessingOnly = true;


//     dataset
//     {
//         dataitem("Item Ledger Entry"; "Item Ledger Entry")
//         {
//             DataItemTableView = sorting("Entry No.") where("Remaining Quantity" = filter(<> 0));

//             column(totalqty; totalqty) { }
//             column(Entry_No_; "Entry No.")
//             { }
//             column(Document_No_; "Document No.") { }
//             column(Location_Code; "Location Code") { }
//             column(Item_No_; "Item No.") { }
//             column(Quantity; Quantity) { }
//             // dataitem("Warehouse Entry"; "Warehouse Entry")
//             // {
//             //     DataItemTableView = sorting("Entry No.");
//             //     DataItemLink = "Location Code" = field("Location Code"), "Item No." = field("Item No."), "Reference No." = field("Document No.");

//             //     trigger OnAfterGetRecord()
//             //     begin
//             //         InitManualPhyJnl("Warehouse Entry", "Warehouse Entry"."Qty. (Base)");
//             //     end;

//             //     trigger OnPreDataItem()
//             //     var
//             //         myInt: Integer;
//             //     begin
//             //         IF BinCodeFill <> '' then
//             //             SetRange("Bin Code", BinCodeFill);
//             //     end;
//             // }
//             trigger OnAfterGetRecord()
//             var
//                 WarehouseEntry: Record "Warehouse Entry";
//             begin
//                 Clear(totalqty);
//                 WarehouseEntry.Reset();
//                 WarehouseEntry.SetRange("Location Code", "Location Code");
//                 WarehouseEntry.SetRange("Item No.", "Item No.");
//                 WarehouseEntry.SetRange("Reference No.", "Document No.");
//                 if WarehouseEntry.IsEmpty then
//                     InitManualPhyJnlILE("Item Ledger Entry", "Remaining Quantity")
//                 else begin
//                     IF BinCodeFill <> '' then
//                         WarehouseEntry.SetRange("Bin Code", BinCodeFill);
//                     if WarehouseEntry.FindSet() then;
//                     WarehouseEntry.CalcSums("Qty. (Base)");
//                     totalqty += WarehouseEntry."Qty. (Base)";
//                 end;
//             end;

//             trigger OnPreDataItem()
//             var
//                 lItems: Record Item;
//                 itemList: List of [Code[20]];
//                 itemNo: Code[20];
//                 itemString: Text;
//             begin
//                 "Item Ledger Entry".SetFilter("Posting Date", '<=%1', postingDateFill);
//                 if LocationFill <> '' then
//                     "Item Ledger Entry".SetRange("Location Code", LocationFill);

//                 if itemNoFill <> '' then
//                     "Item Ledger Entry".SetRange("Item No.", itemNoFill);
//                 if BusinessAreaFill <> '' then
//                     "Item Ledger Entry".SetRange("Business Area", BusinessAreaFill);
//                 if ItemCategoryFill <> '' then begin
//                     "Item Ledger Entry".SetRange("Item Category", ItemCategoryFill);
//                     "Item Ledger Entry".SetRange("Item Category Code", ItemCategoryFill);
//                 end;
//                 if PackedItemFill <> '' then
//                     "Item Ledger Entry".SetRange("Packed Item", PackedItemFill);

//             end;
//         }

//     }

//     requestpage
//     {
//         // SaveValues = true;

//         layout
//         {
//             area(content)
//             {
//                 group(Options)
//                 {
//                     Caption = 'Options';
//                     field(PostingDate; PostingDateFill)
//                     {
//                         ApplicationArea = Basic, Suite;
//                         Caption = 'Cut-Off Date';
//                         ToolTip = 'Specifies the date for the posting of this batch job. By default, the working date is entered, but you can change it.';

//                     }
//                     field(ItemNo; ItemNoFill)
//                     {
//                         ApplicationArea = Basic, Suite;
//                         Caption = ' ItemNo.';
//                         ToolTip = 'Specifies the number of the Item that is processed by the report or batch job.';
//                         TableRelation = Item."No.";

//                         trigger OnValidate()
//                         begin
//                             if itemNoFill <> '' then begin
//                                 LocationFill := '';
//                                 BinCodeFill := '';
//                             end;

//                         end;
//                     }
//                     field(LocationFill; LocationFill)
//                     {
//                         ApplicationArea = Basic, Suite;
//                         Caption = 'Location Code';
//                         ToolTip = 'Specifies the number of the Item that is processed by the report or batch job.';
//                         // TableRelation = Location.Code;
//                         Lookup = true;

//                         trigger OnLookup(var Text: Text): Boolean
//                         var
//                             location: Record Location;
//                         begin
//                             location.Reset();
//                             if location.FindSet() then begin
//                                 if Page.RunModal(Page::"Location List", location) = Action::LookupOK then LocationFill := location.Code;
//                             end;

//                         end;

//                         trigger OnValidate()
//                         begin
//                             if LocationFill <> '' then begin
//                                 BinCodeFill := '';
//                             end;

//                         end;


//                     }
//                     field(BinCodeFill; BinCodeFill)
//                     {
//                         ApplicationArea = Basic, Suite;
//                         Caption = 'BIN Code';
//                         ToolTip = 'Specifies the number of the bin that is processed by the report or batch job.';
//                         // TableRelation = Bin.Code;
//                         Lookup = true;

//                         trigger OnLookup(var Text: Text): Boolean
//                         var
//                             Bin: Record Bin;
//                         begin
//                             bin.Reset();
//                             bin.SetRange("Location Code", LocationFill);
//                             if Bin.FindSet() then begin
//                                 if Page.RunModal(Page::"Bin List", Bin) = Action::LookupOK then BinCodeFill := Bin.Code;
//                             end;

//                         end;
//                     }
//                     field(ItemCategoryFill; ItemCategoryFill)
//                     {
//                         Caption = 'Item Category';
//                         ApplicationArea = Basic, Suite;
//                         Lookup = true;

//                         trigger OnLookup(var Text: Text): Boolean
//                         var
//                             ItemCategory: Record "Item Category";
//                         begin
//                             ItemCategory.Reset();
//                             if ItemCategory.FindFirst() then begin
//                                 if Page.RunModal(Page::"Item Categories", ItemCategory) = Action::LookupOK then ItemCategoryFill := ItemCategory.Code;
//                             end;
//                         end;
//                     }
//                     field(BusinessAreaFill; BusinessAreaFill)
//                     {
//                         Caption = 'Business Area';
//                         ApplicationArea = Basic, Suite;
//                         Lookup = true;
//                         trigger OnLookup(var Text: Text): Boolean
//                         var
//                             BusinessArea: Record "Dimension Value";
//                         begin
//                             BusinessArea.Reset();
//                             BusinessArea.SetRange("Dimension Code", 'BUSINESSGROUP');
//                             if BusinessArea.FindSet() then begin
//                                 if Page.RunModal(Page::"Dimension Values", BusinessArea) = Action::LookupOK then BusinessAreaFill := BusinessArea.Code;
//                             end;
//                         end;
//                     }
//                     field(PackedItemFill; PackedItemFill)
//                     {
//                         Caption = 'Packed Item';
//                         ApplicationArea = Basic, Suite;
//                         Lookup = true;
//                         trigger OnLookup(var Text: Text): Boolean
//                         var
//                             PackedItem: Record "Packed Item";
//                         begin
//                             PackedItem.Reset();
//                             if PackedItem.FindSet() then begin
//                                 if Page.RunModal(Page::"Packed Item", PackedItem) = Action::LookupOK then PackedItemFill := PackedItem.Code;
//                             end;
//                         end;
//                     }
//                 }
//             }
//         }

//         trigger OnOpenPage()
//         begin
//             if postingDateFill = 0D then
//                 postingDateFill := WorkDate();
//         end;
//     }


//     local procedure InitManualPhyJnl(var WE: Record "Warehouse Entry"; QtyCal: Decimal)
//     var
//         costAmount: Decimal;
//     // ILE: Record "Item Ledger Entry";
//     begin
//         Clear(costAmount);

//         gManualItenJnlLine.Reset();
//         gManualItenJnlLine.SetRange("Item No.", WE."Item No.");
//         gManualItenJnlLine.SetRange("Location Code", WE."Location Code");
//         gManualItenJnlLine.SetRange("Bin Code", WE."Bin Code");
//         if gManualItenJnlLine.FindFirst() then begin
//             gManualItenJnlLine."Qty. (Calculated)" += QtyCal;
//             gManualItenJnlLine."Qty. (Phys. Inventory)" += QtyCal;
//             gManualItenJnlLine.Quantity := 0;
//             gManualItenJnlLine.Validate("Qty. (Calculated)");
//             gManualItenJnlLine.Validate("Qty. (Phys. Inventory)");

//             gItemLedgerEntry.Reset();
//             gItemLedgerEntry.SetRange("Item No.", WE."Item No.");
//             gItemLedgerEntry.SetFilter("Posting Date", '<=%1', postingDateFill);
//             if gItemLedgerEntry.FindSet() then begin
//                 repeat
//                     gItemLedgerEntry.CalcFields("Cost Amount (Actual)");
//                     costAmount += gItemLedgerEntry."Cost Amount (Actual)";
//                 until gItemLedgerEntry.Next() = 0;
//             end;
//             gManualItenJnlLine.Validate(Amount, costAmount);
//             gManualItenJnlLine.Modify();

//             gManualItenJnlLine.Modify();
//         end else begin
//             gManualItenJnlLine.Init();
//             gManualItenJnlLine."Item No." := WE."Item No.";
//             gManualItenJnlLine."Posting Date" := postingDateFill;
//             gManualItenJnlLine."Location Code" := WE."Location Code";
//             gManualItenJnlLine."Bin Code" := WE."Bin Code";
//             gManualItenJnlLine."Qty. (Calculated)" := QtyCal;
//             gManualItenJnlLine."Qty. (Phys. Inventory)" := QtyCal;
//             gManualItenJnlLine.Quantity := 0;

//             if gManualItenJnlLine.Insert() then begin
//                 gItemRec.Reset();
//                 gItemRec.SetRange("No.", WE."Item No.");
//                 if gItemRec.FindFirst() then begin
//                     gManualItenJnlLine."Description" := gItemRec.Description;
//                     gManualItenJnlLine."Item Ref. No." := gItemRec."REFERENCE ID";
//                 end;
//                 gManualItenJnlLine.Validate(Quantity, (gManualItenJnlLine."Qty. (Phys. Inventory)" - gManualItenJnlLine."Qty. (Calculated)"));

//                 if gManualItenJnlLine.Quantity < 0 then
//                     gManualItenJnlLine."Entry Type" := gManualItenJnlLine."Entry Type"::"Negative Adjmt."
//                 else
//                     gManualItenJnlLine."Entry Type" := gManualItenJnlLine."Entry Type"::"Positive Adjmt.";

//                 gItemLedgerEntry.Reset();
//                 gItemLedgerEntry.SetRange("Item No.", WE."Item No.");
//                 gItemLedgerEntry.SetFilter("Posting Date", '<=%1', postingDateFill);
//                 if gItemLedgerEntry.FindSet() then begin
//                     repeat
//                         gItemLedgerEntry.CalcFields("Cost Amount (Actual)");
//                         costAmount += gItemLedgerEntry."Cost Amount (Actual)";
//                     until gItemLedgerEntry.Next() = 0;
//                 end;
//                 gManualItenJnlLine.Validate(Amount, costAmount);
//                 gManualItenJnlLine.Modify();
//             end;
//         end;
//     end;

//     local procedure InitManualPhyJnlILE(var pILE: Record "Item Ledger Entry"; QtyCal: Decimal)
//     var
//         costAmount: Decimal;
//     // ILE: Record "Item Ledger Entry";
//     begin
//         Clear(costAmount);

//         gManualItenJnlLine.Reset();
//         gManualItenJnlLine.SetRange("Item No.", pILE."Item No.");
//         gManualItenJnlLine.SetRange("Location Code", pILE."Location Code");
//         gManualItenJnlLine.SetRange("Bin Code", '');
//         if gManualItenJnlLine.FindFirst() then begin
//             gManualItenJnlLine."Qty. (Calculated)" += QtyCal;
//             gManualItenJnlLine."Qty. (Phys. Inventory)" += QtyCal;
//             gManualItenJnlLine.Quantity := 0;
//             gManualItenJnlLine.Validate("Qty. (Calculated)");
//             gManualItenJnlLine.Validate("Qty. (Phys. Inventory)");

//             gItemLedgerEntry.Reset();
//             gItemLedgerEntry.SetRange("Item No.", pILE."Item No.");
//             gItemLedgerEntry.SetFilter("Posting Date", '<=%1', postingDateFill);
//             if gItemLedgerEntry.FindSet() then begin
//                 repeat
//                     gItemLedgerEntry.CalcFields("Cost Amount (Actual)");
//                     costAmount += gItemLedgerEntry."Cost Amount (Actual)";
//                 until gItemLedgerEntry.Next() = 0;
//             end;
//             gManualItenJnlLine.Validate(Amount, costAmount);
//             gManualItenJnlLine.Modify();

//             gManualItenJnlLine.Modify();
//         end else begin
//             gManualItenJnlLine.Init();
//             gManualItenJnlLine."Item No." := pILE."Item No.";
//             gManualItenJnlLine."Posting Date" := postingDateFill;
//             gManualItenJnlLine."Location Code" := pILE."Location Code";
//             gManualItenJnlLine."Bin Code" := '';
//             gManualItenJnlLine."Qty. (Calculated)" := QtyCal;
//             gManualItenJnlLine."Qty. (Phys. Inventory)" := QtyCal;
//             gManualItenJnlLine.Quantity := 0;

//             if gManualItenJnlLine.Insert() then begin
//                 gItemRec.Reset();
//                 gItemRec.SetRange("No.", pILE."Item No.");
//                 if gItemRec.FindFirst() then begin
//                     gManualItenJnlLine."Description" := gItemRec.Description;
//                     gManualItenJnlLine."Item Ref. No." := gItemRec."REFERENCE ID";
//                 end;
//                 gManualItenJnlLine.Validate(Quantity, (gManualItenJnlLine."Qty. (Phys. Inventory)" - gManualItenJnlLine."Qty. (Calculated)"));

//                 if gManualItenJnlLine.Quantity < 0 then
//                     gManualItenJnlLine."Entry Type" := gManualItenJnlLine."Entry Type"::"Negative Adjmt."
//                 else
//                     gManualItenJnlLine."Entry Type" := gManualItenJnlLine."Entry Type"::"Positive Adjmt.";

//                 gItemLedgerEntry.Reset();
//                 gItemLedgerEntry.SetRange("Item No.", pILE."Item No.");
//                 gItemLedgerEntry.SetFilter("Posting Date", '<=%1', postingDateFill);
//                 if gItemLedgerEntry.FindSet() then begin
//                     repeat
//                         gItemLedgerEntry.CalcFields("Cost Amount (Actual)");
//                         costAmount += gItemLedgerEntry."Cost Amount (Actual)";
//                     until gItemLedgerEntry.Next() = 0;
//                 end;
//                 gManualItenJnlLine.Validate(Amount, costAmount);
//                 gManualItenJnlLine.Modify();
//             end;
//         end;
//     end;

//     trigger OnInitReport()
//     begin
//         gInvSetup.Get();
//         gInvSetup.TestField("Manual Phy Inv Template Name");
//         gInvSetup.TestField("Manual Phy Inv Batch Name");

//     end;

//     var
//         gBin: Record Bin;
//         gLocation: Record Location;

//         gItem: Record Item;
//         LocationFill: Code[20];
//         BinCodeFill: Code[20];
//         itemNoFill: Code[20];
//         postingDateFill: Date;
//         ItemCategoryFill: Code[20];
//         BusinessAreaFill: Code[20];
//         PackedItemFill: Code[20];

//         gWarehouseEntry: Record "Warehouse Entry";
//         gItemLedgerEntry: Record "Item Ledger Entry";
//         gItemJnlLine: Record "Item Journal Line";

//         gManualItenJnlLine: Record "Manual Item Journal Line";

//         gItemRec: Record Item;
//         gInvSetup: Record "Inventory Setup";
//         totalqty: Decimal;

// }
