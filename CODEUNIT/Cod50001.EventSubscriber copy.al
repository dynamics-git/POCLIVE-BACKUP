// codeunit 50001 "Event Subscriber"
// {
//     //TMY/Samia//250823
//     [EventSubscriber(ObjectType::Page, Page::"Blanket Sales Order", 'OnAfterValidateEvent', 'Sell-to Customer No.', true, true)]
//     local procedure OnAfterValidateEvent(var Rec: Record "Sales Header")
//     begin
//         if (Rec."Blanket Order" = false) and (Rec."Contract Order" = false) then
//             Error('Please enable Blanket Order or Contract Order.');
//     end;

//     /*    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Create Prod. Order Lines", 'OnCopyFromFamilyOnBeforeInsertProdOrderLine', '', true, true)]
//        local procedure "Create Prod. Order Lines_OnCopyFromFamilyOnBeforeInsertProdOrderLine"
//        (
//            var ProdOrderLine: Record "Prod. Order Line";
//            FamilyLine: Record "Family Line"
//        )
//        begin
//            ProdOrderLine."Routing No." := FamilyLine."Rounting Code";
//        end;
//     *///MR

//     [EventSubscriber(ObjectType::Codeunit, Codeunit::"Production Journal Mgt", 'OnBeforeRunProductionJnl', '', true, true)]
//     local procedure "Production Journal Mgt_OnBeforeRunProductionJnl"
//     (
//         ToTemplateName: Code[10];
//         ToBatchName: Code[10];
//         ProdOrder: Record "Production Order";
//         ActualLineNo: Integer;
//         PostingDate: Date;
//         var IsHandled: Boolean
//     )
//     var
//         ResLedgEntry: Record "Residue Ledger Entry";
//         CostMgt2: Codeunit "Cost Management";
//         ItemJnlLine2: record "Item Journal Line";
//     begin
//         MfgSetup.Get();
//         if not MfgSetup."POC Cost Calculation" then
//             exit;
//         if Not (ProdOrder."Source Type" = ProdOrder."Source Type"::Family) then
//             exit;
//         ItemJnlLine2.Reset();
//         ItemJnlLine2.Setrange("Order No.", ProdOrder."No.");
//         if ItemJnlLine2.FindFirst() then;
//         ResLedgEntry.Reset();
//         ResLedgEntry.SetRange("Document No.", ProdOrder."No.");
//         ResLedgEntry.DeleteJnlLine();
//         CostMgt2.CreateResidueEntryCJL(ItemJnlLine2);
//     end;

//     [EventSubscriber(ObjectType::Codeunit, Codeunit::"Production Journal Mgt", 'OnCreateJnlLinesOnBeforeCheckProdOrderLine', '', true, true)]
//     local procedure "Production Journal Mgt_OnCreateJnlLinesOnBeforeCheckProdOrderLine"(var ProdOrderLine: Record "Prod. Order Line")
//     var
//         CostLine: Record "Monthly Cost Sheet Line";
//         Fam: Record Family;
//         ProdHeader: Record "Production Order";
//     begin
//         MfgSetup.Get();
//         if MfgSetup."POC Cost Calculation" then begin
//             ProdHeader.Get(ProdHeader.Status::Released, ProdOrderLine."Prod. Order No.");
//             if not (ProdHeader."Source Type" = ProdHeader."Source Type"::Family) then
//                 exit;
//             Fam.Reset();
//             Fam.Get(ProdHeader."Source No.");
//             CostLine.Reset();
//             CostLine.SetRange("Document No.", Fam."Structure Code");
//             CostLine.SetRange("Item No.", ProdOrderLine."Item No.");
//             CostLine.SetRange("Output Type", 'RESIDUE');
//             if CostLine.FindFirst() then begin

//                 ProdOrderLine."Routing No." := '';
//             end;

//         end;
//     end;

//     //MR 07122023

//     [EventSubscriber(ObjectType::Codeunit, Codeunit::"Production Journal Mgt", 'OnAfterInsertOutputJnlLine', '', true, true)]
//     local procedure "Production Journal Mgt_OnAfterInsertOutputJnlLine"(var ItemJournalLine: Record "Item Journal Line")
//     var
//         RoutingHdr: Record "Routing Header";
//         ProdHdr: Record "Production Order";
//         CostSheetLine: Record "Monthly Cost Sheet Line";
//         Fam: Record Family;
//         ItemJnlLine: Record "Item Journal Line";
//         CostMgt: Codeunit "Cost Management";
//     // RPO: Page "Released Production Order"

//     begin
//         MfgSetup.Get();
//         if not MfgSetup."POC Cost Calculation" then
//             exit;
//         ProdHdr.Get(ProdHdr.Status::Released, ItemJournalLine."Order No.");
//         if not (ProdHdr."Source Type" = ProdHdr."Source Type"::Family) then
//             exit;
//         if (ItemJournalLine."Unit Cost" <> 0) and (ItemJournalLine."Std. Unit Cost" = 0) then begin
//             ItemJournalLine.Validate("Std. Unit Cost", ItemJournalLine."Unit Cost"); // 01022024 Never change
//         end;
//         if ItemJournalLine."Output Type" = 'RESIDUE' then begin
//             Fam.Reset();
//             Fam.SetRange("No.", ProdHdr."Source No.");
//             if Fam.FindFirst() then;
//             CostSheetLine.Reset();
//             CostSheetLine.SetRange("Document No.", Fam."Structure Code");
//             CostSheetLine.SetRange("Item No.", ItemJournalLine."Source No.");
//             CostSheetLine.SetRange(Month, Date2DMY(WorkDate(), 2));
//             CostSheetLine.SetRange(Year, Date2DMY(WorkDate(), 3));
//             if CostSheetLine.FindSet() then begin
//                 ItemJournalLine.Validate("Std. Unit Cost", CostSheetLine."Sales Price");
//             end;
//         end;
//         /*
//   if ItemJournalLine."Unit Cost" <> 0 then begin
//       ItemJournalLine."Std. Unit Cost" := ItemJournalLine."Unit Cost";
//   end;
//   ItemJnlLine.Reset();
//   ItemJnlLine.SetRange("Journal Template Name", ItemJournalLine."Journal Template Name");
//   ItemJnlLine.SetRange("Journal Batch Name", ItemJournalLine."Journal Batch Name");
//   ItemJnlLine.SetRange("Document No.", ItemJournalLine."Document No.");
//   if ItemJnlLine.FindSet() then
//       repeat
//           CostMgt.CalcCostPerc(ItemJnlLine);
//       until ItemJnlLine.Next() = 0;

//    CostMgt.CreateResidueEntry(ItemJournalLine);

//    CostMgt.UpdateAmount(ItemJournalLine);

//   // 17012024
//   */
//         /*
//         MfgSetup.Get();
//         if not MfgSetup."POC Cost Calculation" then
//             exit;
//         if RoutingHdr.Get(ItemJournalLine."Routing No.") then;
//         ProdHdr.Reset();
//         ProdHdr.SetRange(ProdHdr.Status, ProdHdr.Status::Released);
//         ProdHdr.SetRange("No.", ItemJournalLine."Order No.");
//         if ProdHdr.FindFirst() then;
//         Fam.Reset();
//         Fam.SetRange("No.", ProdHdr."Source No.");
//         if Fam.FindFirst() then;
//         //Ignore Quantity per hour for Residue 
//         CostSheetLine.Reset();
//         CostSheetLine.SetRange("Document No.", Fam."Structure Code");
//         CostSheetLine.SetRange("Item No.", ItemJournalLine."Source No.");
//         CostSheetLine.SetRange("Output Type", 'RESIDUE');
//         if not CostSheetLine.FindFirst() then begin
//             RoutingHdr.TestField("Quantity per Hour");
//             ItemJournalLine."Total Hours" := ProdHdr.Quantity / RoutingHdr."Quantity per Hour";
//             ItemJournalLine.Modify();
//         end;
//         //Add Auto Calc
//         ItemJnlLine.Reset();
//         ItemJnlLine.SetRange("Journal Template Name", ItemJournalLine."Journal Template Name");
//         ItemJnlLine.SetRange("Journal Batch Name", ItemJournalLine."Journal Batch Name");
//         if ItemJnlLine.FindSet() then
//             repeat
//                 CostMgt.CalcCostPerc(ItemJnlLine);
//             until ItemJnlLine.Next() = 0;

//         CostMgt.CreateResidueEntry(ItemJournalLine);

//         CostMgt.UpdateAmount(ItemJournalLine);
//         */
//         /*
//         if ItemJournalLine."Entry Type" = ItemJournalLine."Entry Type"::Consumption then begin
//             CostSheetLine.Reset();
//             CostSheetLine.SetRange("Document No.", Fam."Structure Code");
//             CostSheetLine.SetRange("Item No.", ItemJournalLine."Source No.");
//             CostSheetLine.SetRange(Month, Date2DMY(WorkDate(), 2));
//             CostSheetLine.SetRange(Year, Date2DMY(WorkDate(), 3));
//             if CostSheetLine.FindSet() then begin
//                 ItemJournalLine."Calc Perc" := round((CostSheetLine."Calculated Cost" * 0.01), 0.01);
//                 ItemJournalLine.Amount := Round((ProdHdr.Quantity * ItemJournalLine."Unit Amount" * ItemJournalLine."Calc Perc"), 0.01);
//                 //ItemJournalLine.Validate(Amount);
//             end;
//         end else
//             if (ItemJournalLine."Entry Type" = ItemJournalLine."Entry Type"::Output) and (ItemJournalLine."Unit Cost Calculation" = ItemJournalLine."Unit Cost Calculation"::Units) then begin
//                 CostSheetLine.Reset();
//                 CostSheetLine.SetRange("Document No.", Fam."Structure Code");
//                 CostSheetLine.SetRange("Item No.", ItemJournalLine."Source No.");
//                 CostSheetLine.SetRange(Month, Date2DMY(WorkDate(), 2));
//                 CostSheetLine.SetRange(Year, Date2DMY(WorkDate(), 3));
//                 if CostSheetLine.FindSet() then begin
//                     ItemJournalLine."Calc Perc" := round((CostSheetLine."Calculated Cost" * 0.01), 0.01);
//                     ItemJournalLine.Amount := Round((ItemJournalLine."Output Quantity" * ItemJournalLine."Unit Amount" * ItemJournalLine."Calc Perc"), 0.01);
//                     //ItemJournalLine.Validate(Amount);
//                 end;
//             end;
//         if (ItemJournalLine."Entry Type" = ItemJournalLine."Entry Type"::Output) and (ItemJournalLine."Unit Cost Calculation" = ItemJournalLine."Unit Cost Calculation"::Time) then begin
//             if ItemJournalLine."Total Hours" <> 0 then
//                 ItemJournalLine.Amount := ItemJournalLine."Total Hours" * ItemJournalLine."Unit Cost";// Modified
//             //ItemJournalLine.Validate(Amount);
//         end;
//         ItemJournalLine.CalcFields("Output Type");
//         if ItemJournalLine."Output Type" = 'RESIDUE' then begin
//             ItemJournalLine."Unit Amount" := ItemJournalLine."Unit Cost";
//             ItemJournalLine.Amount := ItemJournalLine."Unit Cost" * ItemJournalLine."Output Quantity";
//         end;
//         //ItemJournalLine.Amount := ItemJournalLine."Total Hours" * ItemJournalLine."Unit Cost"; Modified

//         // RAW MAT Consumption type calc 
//         // ItemJournalLine.Amount := Total Consumption Qty(Total Output) * Unit Amount or Unit Cost * Cost Perc
//         //For Overhead calc for Output (FINISHED GOOD)
//         //if Work center type item UOM = UNIT then 
//         // ItemJournalLine.Amount := Unit Amount or Unit Cost * OutPut Quantity * Cost %
//         //if Work center type item UOM = Hour then SKIP
//         //Unit amount Validation 
//         ItemJournalLine.Modify();
//         */
//     end;

//     //TMY/Samia//051023
//     [EventSubscriber(ObjectType::Codeunit, Codeunit::"Blanket Sales Order to Order", 'OnAfterInsertSalesOrderLine', '', true, true)]
//     local procedure OnAfterInsertSalesOrderLine(var SalesOrderLine: Record "Sales Line"; SalesOrderHeader: Record "Sales Header"; BlanketOrderSalesLine: Record "Sales Line"; BlanketOrderSalesHeader: Record "Sales Header")
//     begin
//         SalesOrderLine."Tariff No./HS Code" := BlanketOrderSalesLine."Tariff No./HS Code";
//         SalesOrderLine.Modify();
//     end;

//     [EventSubscriber(ObjectType::Table, database::"Sales Comment Line", 'OnAfterInsertEvent', '', true, true)]
//     local procedure OnAfterInsertEvent_SalesCommentLine(var Rec: Record "Sales Comment Line")
//     var
//         SalesCommentLine: Record "Sales Comment Line";
//         LineNo: Integer;
//     begin
//         // Clear(LineNo);
//         // SalesCommentLine.Reset();
//         // SalesCommentLine.SetRange("Document Type", Rec."Document Type");
//         // SalesCommentLine.SetRange("No.", Rec."No.");
//         // if SalesCommentLine.FindLast() then
//         //     LineNo := SalesCommentLine."Line No." + 10000
//         // else
//         //     LineNo := 10000;

//         if Rec.Comment <> '' then begin
//             // Rec."Line No." := LineNo;
//             Rec."User ID" := UserId;
//             Rec.Date := Today;
//             Rec.Modify();
//         end;



//     end;

//     [EventSubscriber(ObjectType::Codeunit, Codeunit::"Production Journal Mgt", 'OnAfterInsertConsumptionJnlLine', '', true, true)]
//     local procedure "Production Journal Mgt_OnAfterInsertConsumptionJnlLine"(var ItemJournalLine: Record "Item Journal Line")
//     var
//         RoutingHdr: Record "Routing Header";
//         ProdHdr: Record "Production Order";
//         CostSheetLine: Record "Monthly Cost Sheet Line";
//         Fam: Record Family;
//         ItemJnlLine: Record "Item Journal Line";
//         CostMgt: Codeunit "Cost Management";
//         MfgSetup: Record "Manufacturing Setup";
//     begin
//         MfgSetup.Get();
//         if not MfgSetup."POC Cost Calculation" then
//             exit;
//         ProdHdr.Get(ProdHdr.Status::Released, ItemJournalLine."Order No.");
//         if not (ProdHdr."Source Type" = ProdHdr."Source Type"::Family) then
//             exit;
//         if (ItemJournalLine."Unit Cost" <> 0) and (ItemJournalLine."Std. Unit Cost" = 0) then begin
//             ItemJournalLine.Validate("Std. Unit Cost", ItemJournalLine."Unit Cost"); // 01022024 Never change
//         end;
//         // Tecsa-VK 07092024
//         ProdHdr.Reset();
//         ProdHdr.SetRange(ProdHdr.Status, ProdHdr.Status::Released);
//         ProdHdr.SetRange("No.", ItemJournalLine."Order No.");
//         if ProdHdr.FindFirst() then;
//         if Not (ProdHdr."Source Type" = ProdHdr."Source Type"::Family) then
//             exit;
//         Fam.Reset();
//         Fam.SetRange("No.", ProdHdr."Source No.");
//         if Fam.FindFirst() then begin
//             ItemJournalLine."Structure Code" := Fam."Structure Code";
//             ItemJournalLine.Modify();
//         end;
//         // Tecsa-VK 07092024
//         /*
//         if ItemJournalLine."Unit Cost" <> 0 then begin
//             ItemJournalLine."Std. Unit Cost" := ItemJournalLine."Unit Cost";
//         end;
//         ItemJnlLine.Reset();
//         ItemJnlLine.SetRange("Journal Template Name", ItemJournalLine."Journal Template Name");
//         ItemJnlLine.SetRange("Journal Batch Name", ItemJournalLine."Journal Batch Name");
//         ItemJnlLine.SetRange("Document No.", ItemJournalLine."Document No.");
//         if ItemJnlLine.FindSet() then
//             repeat
//                 CostMgt.CalcCostPerc(ItemJnlLine);
//             until ItemJnlLine.Next() = 0;
//         //  CostMgt.CreateResidueEntry(ItemJournalLine);
//         // CostMgt.UpdateAmount(ItemJournalLine);
//         // 17012024
// */
//     end;
//     //MR 07122023
//     /*
//         [EventSubscriber(ObjectType::Codeunit, Codeunit::"Production Journal Mgt", 'OnAfterInsertConsumptionJnlLine', '', true, true)]
//         local procedure "Production Journal Mgt_OnAfterInsertConsumptionJnlLine"(var ItemJournalLine: Record "Item Journal Line")
//         var
//             RoutingHdr: Record "Routing Header";
//             ProdHdr: Record "Production Order";
//             CostSheetLine: Record "Monthly Cost Sheet Line";
//             Fam: Record Family;

//         begin
//             MfgSetup.Get();
//             if not MfgSetup."POC Cost Calculation" then
//                 exit;
//             if RoutingHdr.Get(ItemJournalLine."Routing No.") then;
//             ProdHdr.Reset();
//             ProdHdr.SetRange(ProdHdr.Status, ProdHdr.Status::Released);
//             ProdHdr.SetRange("No.", ItemJournalLine."Order No.");
//             if ProdHdr.FindFirst() then;
//             ItemJournalLine.CalcFields("Output Type");
//             if not (ItemJournalLine."Output Type" = 'RESIDUE') then begin
//                 RoutingHdr.TestField("Quantity per Hour");
//                 ItemJournalLine."Total Hours" := ProdHdr.Quantity / RoutingHdr."Quantity per Hour";
//             end;
//             Fam.Reset();
//             Fam.SetRange("No.", ProdHdr."Source No.");
//             if Fam.FindFirst() then;
//             if ItemJournalLine."Entry Type" = ItemJournalLine."Entry Type"::Consumption then begin
//                 if CostHandled then exit;
//                 CostHandled := true;
//                 CostSheetLine.Reset();
//                 CostSheetLine.SetRange("Document No.", Fam."Structure Code");
//                 CostSheetLine.SetRange("Item No.", ItemJournalLine."Source No.");
//                 CostSheetLine.SetRange(Month, Date2DMY(WorkDate(), 2));
//                 CostSheetLine.SetRange(Year, Date2DMY(WorkDate(), 3));
//                 if CostSheetLine.FindSet() then begin
//                     ItemJournalLine."Calc Perc" := round((CostSheetLine."Calculated Cost" * 0.01), 0.01);
//                     ItemJournalLine.Amount := Round((ProdHdr.Quantity * ItemJournalLine."Unit Amount" * ItemJournalLine."Calc Perc"), 0.01);
//                     //ItemJournalLine.Validate(Amount);
//                 end;
//             end else
//                 if (ItemJournalLine."Entry Type" = ItemJournalLine."Entry Type"::Output) and (ItemJournalLine."Unit Cost Calculation" = ItemJournalLine."Unit Cost Calculation"::Units) then begin
//                     CostSheetLine.Reset();
//                     CostSheetLine.SetRange("Document No.", Fam."Structure Code");
//                     CostSheetLine.SetRange("Item No.", ItemJournalLine."Source No.");
//                     CostSheetLine.SetRange(Month, Date2DMY(WorkDate(), 2));
//                     CostSheetLine.SetRange(Year, Date2DMY(WorkDate(), 3));
//                     if CostSheetLine.FindSet() then begin
//                         ItemJournalLine."Calc Perc" := round((CostSheetLine."Calculated Cost" * 0.01), 0.01);
//                         ItemJournalLine.Amount := Round((ItemJournalLine."Output Quantity" * ItemJournalLine."Unit Amount" * ItemJournalLine."Calc Perc"), 0.01);
//                         //ItemJournalLine.Validate(Amount);
//                     end;
//                 end;
//             if (ItemJournalLine."Entry Type" = ItemJournalLine."Entry Type"::Output) and (ItemJournalLine."Unit Cost Calculation" = ItemJournalLine."Unit Cost Calculation"::Time) then begin
//                 ItemJournalLine.Amount := ItemJournalLine."Total Hours" * ItemJournalLine."Unit Cost";// Modified
//                 //ItemJournalLine.Validate(Amount);
//             end;
//             //ItemJournalLine.Amount := ItemJournalLine."Total Hours" * ItemJournalLine."Unit Cost"; Modified

//             // RAW MAT Consumption type calc 
//             // ItemJournalLine.Amount := Total Consumption Qty(Total Output) * Unit Amount or Unit Cost * Cost Perc
//             //For Overhead calc for Output (FINISHED GOOD)
//             //if Work center type item UOM = UNIT then 
//             // ItemJournalLine.Amount := Unit Amount or Unit Cost * OutPut Quantity * Cost %
//             //if Work center type item UOM = Hour then SKIP
//             //Unit amount Validation 
//             ItemJournalLine.Modify();
//         end;
//     */
//     [EventSubscriber(ObjectType::Table, Database::"Item Journal Line", 'OnAfterUpdateAmount', '', true, true)]
//     local procedure "Item Journal Line_OnAfterUpdateAmount"(var ItemJournalLine: Record "Item Journal Line")
//     begin

//     end;

//     [EventSubscriber(ObjectType::Table, Database::"Item Journal Line", 'OnAfterGetUnitAmount', '', true, true)]
//     local procedure "Item Journal Line_OnAfterGetUnitAmount"
//     (
//         var ItemJournalLine: Record "Item Journal Line";
//         UnitCost: Decimal
//     )
//     begin

//     end;

//     [EventSubscriber(ObjectType::Codeunit, Codeunit::"Item Jnl.-Post Line", 'OnPostOutputOnAfterUpdateAmounts', '', true, true)]
//     local procedure "Item Jnl.-Post Line_OnPostOutputOnAfterUpdateAmounts"(var ItemJournalLine: Record "Item Journal Line")
//     var
//         RoutingHdr: Record "Routing Header";
//         ProdHdr: Record "Production Order";
//         CostSheetLine: Record "Monthly Cost Sheet Line";
//         Fam: Record Family;
//     begin
//         /*
//         MfgSetup.Get();
//         if not MfgSetup."POC Cost Calculation" then
//             exit;
//         if RoutingHdr.Get(ItemJournalLine."Routing No.") then;
//         ProdHdr.Reset();
//         ProdHdr.SetRange(ProdHdr.Status, ProdHdr.Status::Released);
//         ProdHdr.SetRange("No.", ItemJournalLine."Order No.");
//         if ProdHdr.FindFirst() then;
//         //
//         ItemJournalLine.CalcFields("Output Type");
//         if not (ItemJournalLine."Output Type" = 'RESIDUE') then begin
//             RoutingHdr.TestField("Quantity per Hour");
//             ItemJournalLine."Total Hours" := ProdHdr.Quantity / RoutingHdr."Quantity per Hour";
//         end;
//         Fam.Reset();
//         Fam.SetRange("No.", ProdHdr."Source No.");
//         if Fam.FindFirst() then;
//         if ItemJournalLine."Entry Type" = ItemJournalLine."Entry Type"::Consumption then begin
//             CostSheetLine.Reset();
//             CostSheetLine.SetRange("Document No.", Fam."Structure Code");
//             CostSheetLine.SetRange("Item No.", ItemJournalLine."Source No.");
//             if CostSheetLine.FindSet() then begin
//                 ItemJournalLine."Calc Perc" := round((CostSheetLine."Calculated Cost" * 0.01), 0.01);
//                 ItemJournalLine.Amount := Round((ProdHdr.Quantity * ItemJournalLine."Unit Amount" * ItemJournalLine."Calc Perc"), 0.01);
//                 //ItemJournalLine.Validate(Amount);
//             end;
//         end else
//             if (ItemJournalLine."Entry Type" = ItemJournalLine."Entry Type"::Output) and (ItemJournalLine."Unit Cost Calculation" = ItemJournalLine."Unit Cost Calculation"::Units) then begin
//                 CostSheetLine.Reset();
//                 CostSheetLine.SetRange("Document No.", Fam."Structure Code");
//                 CostSheetLine.SetRange("Item No.", ItemJournalLine."Source No.");
//                 if CostSheetLine.FindSet() then begin
//                     ItemJournalLine."Calc Perc" := round((CostSheetLine."Calculated Cost" * 0.01), 0.01);
//                     ItemJournalLine.Amount := Round((ItemJournalLine."Output Quantity" * ItemJournalLine."Unit Amount" * ItemJournalLine."Calc Perc"), 0.01);
//                     //ItemJournalLine.Validate(Amount);
//                 end;
//             end;
//         if (ItemJournalLine."Entry Type" = ItemJournalLine."Entry Type"::Output) and (ItemJournalLine."Unit Cost Calculation" = ItemJournalLine."Unit Cost Calculation"::Time) then begin
//             ItemJournalLine.Amount := ItemJournalLine."Total Hours" * ItemJournalLine."Unit Cost";// Modified
//             //ItemJournalLine.Validate(Amount);
//         end;
//         //ItemJournalLine.Amount := ItemJournalLine."Total Hours" * ItemJournalLine."Unit Cost"; Modified

//         // RAW MAT Consumption type calc 
//         // ItemJournalLine.Amount := Total Consumption Qty(Total Output) * Unit Amount or Unit Cost * Cost Perc
//         //For Overhead calc for Output (FINISHED GOOD)
//         //if Work center type item UOM = UNIT then 
//         // ItemJournalLine.Amount := Unit Amount or Unit Cost * OutPut Quantity * Cost %
//         //if Work center type item UOM = Hour then SKIP
//         //Unit amount Validation 
//         ItemJournalLine.Modify();
//         */
//     end;

//     [EventSubscriber(ObjectType::Codeunit, Codeunit::"Item Jnl.-Post Line", 'OnBeforeInsertCapValueEntry', '', true, true)]
//     local procedure "Item Jnl.-Post Line_OnBeforeInsertCapValueEntry"
//     (
//         var ValueEntry: Record "Value Entry";
//         ItemJnlLine: Record "Item Journal Line"
//     )
//     begin

//     end;

//     [EventSubscriber(ObjectType::Codeunit, Codeunit::"Item Jnl.-Post Line", 'OnBeforeInsertCapValueEntryProcedure', '', true, true)]
//     local procedure "Item Jnl.-Post Line_OnBeforeInsertCapValueEntryProcedure"
//     (
//         ItemJournalLine: Record "Item Journal Line";
//         ValueEntryType: Enum "Cost Entry Type";
//         var ValuedQty: Decimal;
//         var InvdQty: Decimal;
//         var AdjdCost: Decimal
//     )
//     var
//         RoutingHdr: Record "Routing Header";
//         ProdHdr: Record "Production Order";
//         CostSheetLine: Record "Monthly Cost Sheet Line";
//         Fam: Record Family;
//         ItemJnlLine2: Record "Item Journal Line";
//     begin
//         /*
//         MfgSetup.Get();
//         if not MfgSetup."POC Cost Calculation" then
//             exit;
//         if RoutingHdr.Get(ItemJournalLine."Routing No.") then;
//         ProdHdr.Reset();
//         ProdHdr.SetRange(ProdHdr.Status, ProdHdr.Status::Released);
//         ProdHdr.SetRange("No.", ItemJournalLine."Order No.");
//         if ProdHdr.FindFirst() then;
//         ItemJournalLine.CalcFields("Output Type");
//         if not (ItemJournalLine."Output Type" = 'RESIDUE') then begin
//             RoutingHdr.TestField("Quantity per Hour");
//             ItemJournalLine."Total Hours" := ProdHdr.Quantity / RoutingHdr."Quantity per Hour";
//         end;
//         Fam.Reset();
//         Fam.SetRange("No.", ProdHdr."Source No.");
//         if Fam.FindFirst() then;
//         if ItemJournalLine."Entry Type" = ItemJournalLine."Entry Type"::Consumption then begin
//             ItemJnlLine2.Reset;
//             ItemJnlLine2.SetRange("Journal Template Name", ItemJournalLine."Journal Template Name");
//             ItemJnlLine2.SetRange("Journal Batch Name", ItemJournalLine."Journal Batch Name");
//             ItemJnlLine2.SetRange("Document No.", ItemJournalLine."Document No.");
//             ItemJnlLine2.CalcFields("Output Type");
//             ItemJnlLine2.SetRange("Output Type", 'RESIDUE');
//             if ItemJnlLine2.FindFirst() then;
//             CostSheetLine.Reset();
//             CostSheetLine.SetRange("Document No.", Fam."Structure Code");
//             CostSheetLine.SetRange("Item No.", ItemJournalLine."Source No.");
//             if CostSheetLine.FindSet() then begin
//                 ItemJournalLine."Calc Perc" := round((CostSheetLine."Calculated Cost" * 0.01), 0.01);
//                 ItemJournalLine.Amount := Round((ProdHdr.Quantity * ItemJournalLine."Unit Amount" * ItemJournalLine."Calc Perc"), 0.01) - ItemJnlLine2.Amount;
//                 AdjdCost := ItemJournalLine.Amount;
//             end;
//         end else
//             if (ItemJournalLine."Entry Type" = ItemJournalLine."Entry Type"::Output) and (ItemJournalLine."Unit Cost Calculation" = ItemJournalLine."Unit Cost Calculation"::Units) then begin
//                 CostSheetLine.Reset();
//                 CostSheetLine.SetRange("Document No.", Fam."Structure Code");
//                 CostSheetLine.SetRange("Item No.", ItemJournalLine."Source No.");
//                 if CostSheetLine.FindSet() then begin
//                     ItemJournalLine."Calc Perc" := round((CostSheetLine."Calculated Cost" * 0.01), 0.01);
//                     ItemJournalLine.Amount := Round((ItemJournalLine."Output Quantity" * ItemJournalLine."Unit Amount" * ItemJournalLine."Calc Perc"), 0.01);
//                     //ItemJournalLine.Validate(Amount);
//                 end;
//             end;
//         /*   if (ItemJournalLine."Entry Type" = ItemJournalLine."Entry Type"::Output) and (ItemJournalLine."Unit Cost Calculation" = ItemJournalLine."Unit Cost Calculation"::Time) then
//             ItemJournalLine.Amount := ItemJournalLine."Total Hours" * ItemJournalLine."Unit Cost";
//         AdjdCost := ItemJournalLine.Amount;
//         ItemJournalLine.CalcFields("Output Type");
//           if ItemJournalLine."Output Type" = 'RESIDUE' then begin
//               AdjdCost := -1 * ItemJournalLine.Amount;
//           end; */

//     end;

//     [EventSubscriber(ObjectType::Codeunit, Codeunit::"Item Jnl.-Post Line", 'OnInitValueEntryOnAfterCalcDirestCost', '', true, true)]
//     local procedure "Item Jnl.-Post Line_OnInitValueEntryOnAfterCalcDirestCost"
//     (
//         var CostAmt: Decimal;
//         var VarianceAmount: Decimal;
//         Item: Record "Item";
//         ItemJournalLine: Record "Item Journal Line";
//         ValueEntry: Record "Value Entry"
//     )
//     begin

//     end;

//     [EventSubscriber(ObjectType::Table, database::"Sales Header", 'OnAfterDeleteEvent', '', true, true)]
//     local procedure OnAfterDeleteEvent_SalesHeader(var Rec: Record "Sales Header")
//     var
//         SalesCallOff: Record "SalesCall-offHdr_POC-Log_Shp";
//         BookingHeader: Record "Booking Header_POC-Log_Shp";
//         SalesCallOffSalesLine: Record "Sales Line";
//         CallOffNos: Text[1020];
//         PrevCallOfNo: Code[20];
//     begin
//         Clear(CallOffNos);
//         SalesCallOff.Reset();
//         SalesCallOff.SetRange("Sales Order No.", Rec."No.");
//         if SalesCallOff.FindSet() then
//             repeat
//                 if CallOffNos = '' then
//                     CallOffNos := SalesCallOff."Call-off ID"
//                 else
//                     CallOffNos := CallOffNos + ',' + SalesCallOff."Call-off ID";
//             until SalesCallOff.Next() = 0;

//         // if CallOffNos <> '' then
//         //     Error('There is/are existing Sales Call-Off(s) %1.', CallOffNos);
//     end;


//     [EventSubscriber(ObjectType::Table, database::"Sales Line", 'OnAfterValidateEvent', 'Unit Price', true, true)]
//     local procedure OnAfterValidateEvent_UnitPrice_SalesLine(var Rec: Record "Sales Line")
//     var
//         SalesHeader: Record "Sales Header";
//         SalesHeader1: Record "Sales Header";
//         SalesLine: Record "Sales Line";
//         Customer: Record Customer;
//         CustNo: Code[20];
//         TotalPrice: Decimal;
//         CurrencyExch: Record "Currency Exchange Rate";
//     begin
//         Clear(CustNo);
//         Clear(TotalPrice);

//         if SalesHeader.Get(Rec."Document Type"::Order, Rec."Document No.") then
//             CustNo := SalesHeader."Sell-to Customer No.";

//         SalesHeader1.Reset();
//         SalesHeader1.SetRange("Document Type", Rec."Document Type"::Order);
//         SalesHeader1.SetRange("Sell-to Customer No.", CustNo);
//         if SalesHeader1.FindSet() then
//             repeat
//                 SalesLine.Reset();
//                 SalesLine.SetRange("Document Type", SalesHeader1."Document Type");
//                 SalesLine.SetRange("Document No.", SalesHeader1."No.");
//                 if SalesLine.FindSet() then
//                     repeat
//                         TotalPrice += (SalesLine."Unit Price" * SalesLine.Quantity);
//                     until SalesLine.Next() = 0;
//             until SalesHeader1.Next() = 0;

//         Customer.Reset();
//         Customer.SetRange("No.", CustNo);
//         Customer.SetFilter("Credit Limit (LCY)", '<%1&>%2', (TotalPrice + (Rec."Unit Price" * Rec.Quantity)), 0);
//         // if Customer.FindFirst() then
//         // Error('Customer %1 Credit Limit of %2 is exceeded.', Customer."No.", Customer."Credit Limit (LCY)"); //// TSA -AYAN -270724 - No Need Credit limit error - Given By Kartikeyani

//     end;

//     [EventSubscriber(ObjectType::Table, database::"Sales Line", 'OnAfterValidateEvent', 'Quantity', true, true)]
//     local procedure OnAfterValidateEvent_Quantity_SalesLine(var Rec: Record "Sales Line")
//     var
//         SalesHeader: Record "Sales Header";
//         SalesHeader1: Record "Sales Header";
//         SalesLine: Record "Sales Line";
//         Customer: Record Customer;
//         CustNo: Code[20];
//         TotalPrice: Decimal;
//         CurrencyExch: Record "Currency Exchange Rate";
//     begin
//         Clear(CustNo);
//         Clear(TotalPrice);

//         if SalesHeader.Get(Rec."Document Type"::Order, Rec."Document No.") then
//             CustNo := SalesHeader."Sell-to Customer No.";

//         SalesHeader1.Reset();
//         SalesHeader1.SetRange("Document Type", Rec."Document Type"::Order);
//         SalesHeader1.SetRange("Sell-to Customer No.", CustNo);
//         if SalesHeader1.FindSet() then
//             repeat
//                 SalesLine.Reset();
//                 SalesLine.SetRange("Document Type", SalesHeader1."Document Type");
//                 SalesLine.SetRange("Document No.", SalesHeader1."No.");
//                 if SalesLine.FindSet() then
//                     repeat
//                         TotalPrice += (SalesLine."Unit Price" * SalesLine.Quantity);
//                     until SalesLine.Next() = 0;
//             until SalesHeader1.Next() = 0;

//         Customer.Reset();
//         Customer.SetRange("No.", CustNo);
//         // Customer.SetFilter("Credit Limit (LCY)", '<%1', (TotalPrice + (Rec."Unit Price" * Rec.Quantity)));
//         Customer.SetFilter("Credit Limit (LCY)", '<%1&>%2', (TotalPrice + (Rec."Unit Price" * Rec.Quantity)), 0);
//         // if Customer.FindFirst() then
//         // Error('Customer %1 Credit Limit of %2 is exceeded.', Customer."No.", Customer."Credit Limit (LCY)"); // TSA -AYAN -270724 - No Need Credit limit error - Given By Kartikeyani

//     end;

//     [EventSubscriber(ObjectType::Codeunit, Codeunit::"Production Journal Mgt", 'OnBeforeDeleteJnlLines', '', true, true)]
//     local procedure "Production Journal Mgt_OnBeforeDeleteJnlLines"
//     (
//         TemplateName: Code[10];
//         BatchName: Code[10];
//         ProdOrderNo: Code[20];
//         ProdOrderLineNo: Integer;
//         var IsHandled: Boolean
//     )
//     begin
//         ProdOrderLineNo := 0;
//     end;


//     /*   [EventSubscriber(ObjectType::Codeunit, Codeunit::"Calculate Prod. Order", 'OnAfterCalculate', '', true, true)]
//       local procedure "Calculate Prod. Order_OnAfterCalculate"
//       (
//           ProdOrderLine: Record "Prod. Order Line";
//           var ErrorOccured: Boolean
//       )
//       var
//           ProdOrd: Record "Production Order";
//           FamLine: Record "Family Line";
//       begin
//           ProdOrd.Reset();
//           ProdOrd.SetRange(ProdOrd.Status, ProdOrd.Status::Released);
//           if ProdOrd.FindFirst() then;
//           FamLine.Reset();
//           FamLine.SetRange("Family No.", ProdOrd."Source No.");
//           FamLine.SetRange("Item No.", ProdOrderLine."Item No.");
//           if FamLine.FindFirst() then begin
//               ProdOrderLine."Production BOM No." := FamLine."Prod. BOM No";
//               ProdOrderLine.Modify();
//           end;
//       end; */



//     [EventSubscriber(ObjectType::Codeunit, Codeunit::"Item Jnl.-Post Line", 'OnAfterPostItemJnlLine', '', true, true)]
//     local procedure "Item Jnl.-Post Line_OnAfterPostItemJnlLine"
//     (
//         var ItemJournalLine: Record "Item Journal Line";
//         ItemLedgerEntry: Record "Item Ledger Entry";
//         var ValueEntryNo: Integer;
//         var InventoryPostingToGL: Codeunit "Inventory Posting To G/L";
//         CalledFromAdjustment: Boolean;
//         CalledFromInvtPutawayPick: Boolean;
//         var ItemRegister: Record "Item Register";
//         var ItemLedgEntryNo: Integer;
//         var ItemApplnEntryNo: Integer
//     )
//     Var
//         ResLedgEntry: Record "Residue Ledger Entry";
//         CostMgt2: Codeunit "Cost Management";
//         ItemJnlPost: Codeunit "Item Jnl.-Post";
//         ConsumpJnlLine: Record "Item Journal Line";
//         MfgSetup: Record "Manufacturing Setup";
//         ConsumpJnlLinetemp: Record "Item Journal Template";
//         FamHdr: Record Family;
//         ProdHdr: Record "Production Order";
//         RecCount: Integer;
//         ValueEntry: Record "Value Entry";
//     begin
//         MfgSetup.Get();
//         if NOT MfgSetup."POC Cost Calculation" then exit;
//         ProdHdr.Reset();
//         ProdHdr.SetRange(Status, ProdHdr.Status::Released);
//         ProdHdr.SetRange("No.", ItemJournalLine."Document No.");
//         If ProdHdr.FindFirst() then
//             FamHdr.Get(ProdHdr."Source No.");
//         if Not (ProdHdr."Source Type" = ProdHdr."Source Type"::Family) then
//             exit;
//         // Message('ON %1 DOC %2', ItemJournalLine."Order No.", ItemJournalLine."Document No.");
//         if FamHdr."Residue Factor" then begin
//             CostMgt2.UpdateAmountResidue(ItemJournalLine);
//             exit;
//         end;
//         ResLedgEntry.Reset();
//         ResLedgEntry.SetRange("Document No.", ItemJournalLine."Document No.");
//         ResLedgEntry.SetRange("Journal Created", false);
//         if ResLedgEntry.Findset() then
//             repeat
//                 CostMgt2.CreateConsumpJnl(ResLedgEntry);
//             until ResLedgEntry.Next() = 0;
//         if ValueEntry.Get(ValueEntryNo) then begin
//             // Custom logic to modify the Value Entry record
//             ValueEntry."Residue Adj Entry Created" := ItemJournalLine."Residue Adj Entry Created";
//             ItemJournalLine.CalcFields("Output Type");
//             ValueEntry."Output Type" := ItemJournalLine."Output Type";
//             if ItemJournalLine."Output Type" = 'RESIDUE' then
//                 ValueEntry."Residue Adj Entry Created" := true;

//             // ValueEntry."Residue Gen. Jnl Posted" := true;
//             ValueEntry.Modify();
//         end;

//     end;

//     // TMY / ADARSH / 26-4-24
//     [EventSubscriber(ObjectType::Codeunit, Codeunit::"Reminder-Issue", 'OnBeforeIssueReminder', '', true, true)]

//     local procedure OnBeforeIssueReminder(var ReminderHeader: Record "Reminder Header"; var ReplacePostingDate: Boolean; var PostingDate: Date; var IsHandled: Boolean; var IssuedReminderHeader: Record "Issued Reminder Header")
//     begin
//         WITH ReminderHeader DO BEGIN
//             UpdateReminderRounding(ReminderHeader);
//             IF (PostingDate <> 0D) AND (ReplacePostingDate OR ("Posting Date" = 0D)) THEN
//                 VALIDATE("Posting Date", PostingDate);
//         end;
//     end;

//     // [EventSubscriber(ObjectType::Codeunit, Codeunit::"FinChrgMemo-Issue", 'OnAfterIssueFinChargeMemo', '', true, true)]

//     // local procedure OnAfterIssueFinChargeMemo(var FinChargeMemoHeader: Record "Finance Charge Memo Header"; IssuedFinChargeMemoNo: Code[20])
//     // begin
//     //     WITH FinChargeMemoHeader DO BEGIN
//     //         UpdateFinanceChargeRounding(FinChargeMemoHeader); // Add this line. 
//     //         IF (PostingDate <> 0D) AND (ReplacePostingDate OR ("Posting Date" = 0D)) THEN
//     //             VALIDATE("Posting Date", PostingDate);
//     //     end;
//     // end;

//     //TMY Adarsh / 8-5-24
//     [EventSubscriber(ObjectType::Codeunit, Codeunit::"Get Source Doc. Outbound", 'OnBeforeOpenWarehouseShipmentPage', '', true, true)]
//     local procedure OnBeforeOpenWarehouseShipmentPage(var GetSourceDocuments: Report "Get Source Documents"; var IsHandled: Boolean)
//     begin
//         // GetSourceDocuments.SetHideDialog(true);
//         IsHandled := true;
//     end;

//     [EventSubscriber(ObjectType::Report, Report::"Get Source Documents", 'OnBeforeShowReceiptDialog', '', true, true)]

//     local procedure OnBeforeShowReceiptDialog(var IsHandled: Boolean; ErrorOccured: Boolean; ActivitiesCreated: Integer; LineCreated: Boolean)
//     begin
//         LineCreated := false;
//     end;
//     //TMY Adarsh / 8-5-24

//     [EventSubscriber(ObjectType::Codeunit, codeunit::NoSeriesManagement, 'OnAfterTestManual', '', true, true)]
//     local procedure OnAfterTestManual(DefaultNoSeriesCode: Code[20])
//     var
//         NoSeries: Record "No. Series";

//     begin

//         NoSeries.Get(DefaultNoSeriesCode);
//     end;

//     [EventSubscriber(ObjectType::Codeunit, Codeunit::"Sales-Post", 'OnBeforePostSalesDoc', '', false, false)]
//     local procedure "Sales-Post_OnBeforePostSalesDoc"(var Sender: Codeunit "Sales-Post"; var SalesHeader: Record "Sales Header"; CommitIsSuppressed: Boolean; PreviewMode: Boolean; var HideProgressWindow: Boolean; var IsHandled: Boolean)
//     var
//         PaymentTerms: Record "Payment Terms";
//     begin

//         IF SalesHeader."Credit Limit Exceeded" then
//             Error('This customer credit limite is exceeded.');

//         IF SalesHeader."Payment Terms Code" <> '' then begin
//             PaymentTerms.Reset();
//             PaymentTerms.SetRange(Code, SalesHeader."Payment Terms Code");
//             IF PaymentTerms.FindFirst() then begin
//                 IF PaymentTerms."LC Received" then begin
//                     IF NOT SalesHeader."LC Received" then
//                         Error('LC not received.');
//                     IF (SalesHeader."LC Received") AND (SalesHeader."LC No." = '') then
//                         Error('LC No. cannot be blank.');

//                 end;
//             end;
//         end;





//         IF SalesHeader."Overdue Shipment" then
//             Error('Overdue Shipment is enabled. You can not proceed for shipment.');
//     end;

//     [EventSubscriber(ObjectType::Codeunit, Codeunit::"Blanket Sales Order to Order", 'OnBeforeSalesOrderHeaderModify', '', false, false)]
//     local procedure "Blanket Sales Order to Order_OnBeforeSalesOrderHeaderModify"(var SalesOrderHeader: Record "Sales Header"; BlanketOrderSalesHeader: Record "Sales Header")
//     begin
//         SalesOrderHeader."Bill of Loading (BL)" := BlanketOrderSalesHeader."Bill of Loading (BL)";
//         SalesOrderHeader."Invoice POC" := BlanketOrderSalesHeader."Invoice POC";
//         SalesOrderHeader."Packing List" := BlanketOrderSalesHeader."Packing List";
//         SalesOrderHeader."Certificate of Analysis (COA)" := BlanketOrderSalesHeader."Certificate of Analysis (COA)";
//         SalesOrderHeader."MaterialSafetyDataSheet (MSDS)" := BlanketOrderSalesHeader."MaterialSafetyDataSheet (MSDS)";
//         SalesOrderHeader."Surveyor Report" := BlanketOrderSalesHeader."Surveyor Report";
//         SalesOrderHeader."Fumigation/Heat Treatment Cert" := BlanketOrderSalesHeader."Fumigation/Heat Treatment Cert";
//         SalesOrderHeader."Certificate of Origin" := BlanketOrderSalesHeader."Certificate of Origin";
//         SalesOrderHeader."Chamber of Commerce" := BlanketOrderSalesHeader."Chamber of Commerce";
//         SalesOrderHeader.AANZFTA := BlanketOrderSalesHeader.AANZFTA;
//         SalesOrderHeader."ACFTA (Form E)" := BlanketOrderSalesHeader."ACFTA (Form E)";
//         SalesOrderHeader.AHKFTA := BlanketOrderSalesHeader.AHKFTA;
//         SalesOrderHeader."Certificate of Insurance" := BlanketOrderSalesHeader."Certificate of Insurance";
//         SalesOrderHeader."AIFTA + Carotar" := BlanketOrderSalesHeader."AIFTA + Carotar";
//         SalesOrderHeader."MICECA + Carotar" := BlanketOrderSalesHeader."MICECA + Carotar";
//         SalesOrderHeader.MPCEPA := BlanketOrderSalesHeader.MPCEPA;
//         SalesOrderHeader.MTFTA := BlanketOrderSalesHeader.MTFTA;
//         SalesOrderHeader.RCEP := BlanketOrderSalesHeader.RCEP;
//         SalesOrderHeader.MCFTA := BlanketOrderSalesHeader.MCFTA;
//         SalesOrderHeader."Veterinary Certificate" := BlanketOrderSalesHeader."Veterinary Certificate";
//         SalesOrderHeader."Health Certificate" := BlanketOrderSalesHeader."Health Certificate";
//         SalesOrderHeader."Radioactive Certificate" := BlanketOrderSalesHeader."Radioactive Certificate";
//         SalesOrderHeader."Phytosanitary Certificate" := BlanketOrderSalesHeader."Phytosanitary Certificate";
//         SalesOrderHeader."Cargo X-Nafeza Invoice Excel" := BlanketOrderSalesHeader."Cargo X-Nafeza Invoice Excel";
//         SalesOrderHeader."PackingDeclaration of Non-Wood" := BlanketOrderSalesHeader."PackingDeclaration of Non-Wood";
//         SalesOrderHeader."Plastic Declaration" := BlanketOrderSalesHeader."Plastic Declaration";
//         SalesOrderHeader."Product Specification" := BlanketOrderSalesHeader."Product Specification";
//         SalesOrderHeader."Halal Certificate" := BlanketOrderSalesHeader."Halal Certificate";
//         SalesOrderHeader."Shipping Certificate" := BlanketOrderSalesHeader."Shipping Certificate";
//         SalesOrderHeader."Beneficiary Certificate" := BlanketOrderSalesHeader."Beneficiary Certificate";
//         SalesOrderHeader.AJCEP := BlanketOrderSalesHeader.AJCEP;
//         SalesOrderHeader.AKFTA := BlanketOrderSalesHeader.AKFTA;
//         SalesOrderHeader."ATIGA (Form D)" := BlanketOrderSalesHeader."ATIGA (Form D)";
//         SalesOrderHeader.CPTPP := BlanketOrderSalesHeader.CPTPP;
//         SalesOrderHeader.MJEPA := BlanketOrderSalesHeader.MJEPA;
//         SalesOrderHeader."Kosher Certificate - Product" := BlanketOrderSalesHeader."Kosher Certificate - Product";
//         SalesOrderHeader."Kosher Certificate - Tank" := BlanketOrderSalesHeader."Kosher Certificate - Tank";

//         SalesOrderHeader.Modify();


//     end;


//     [EventSubscriber(ObjectType::Table, Database::"Invoice Post. Buffer", 'OnAfterInvPostBufferPreparePurchase', '', false, false)]
//     local procedure "Invoice Post. Buffer_OnAfterInvPostBufferPreparePurchase"(var PurchaseLine: Record "Purchase Line"; var InvoicePostBuffer: Record "Invoice Post. Buffer" temporary)
//     begin
//         InvoicePostBuffer.Validate(comment, PurchaseLine.Comment);
//         InvoicePostBuffer.Validate("Reference 1", PurchaseLine."Reference 1");
//         InvoicePostBuffer.Validate("Reference 2", PurchaseLine."Reference 2");
//         InvoicePostBuffer.Validate("Reference 3", PurchaseLine."Reference 3");
//     end;


//     [EventSubscriber(ObjectType::Codeunit, Codeunit::"Purch.-Post", 'OnBeforePostInvPostBuffer', '', false, false)]
//     local procedure "Purch.-Post_OnBeforePostInvPostBuffer"(var GenJnlLine: Record "Gen. Journal Line"; var InvoicePostBuffer: Record "Invoice Post. Buffer" temporary; var PurchHeader: Record "Purchase Header"; var GenJnlPostLine: Codeunit "Gen. Jnl.-Post Line"; PreviewMode: Boolean; CommitIsSupressed: Boolean; var GenJnlLineDocNo: Code[20])
//     begin
//         GenJnlLine.Validate(Comment, InvoicePostBuffer.Comment);
//         GenJnlLine.Validate("Reference 1", InvoicePostBuffer."Reference 1");
//         GenJnlLine.Validate("Reference 2", InvoicePostBuffer."Reference 2");
//         GenJnlLine.Validate("Reference 3", InvoicePostBuffer."Reference 3");

//     end;

//     [EventSubscriber(ObjectType::Codeunit, Codeunit::"Gen. Jnl.-Post Line", 'OnAfterInitGLEntry', '', false, false)]
//     local procedure "Gen. Jnl.-Post Line_OnAfterInitGLEntry"(var GLEntry: Record "G/L Entry"; GenJournalLine: Record "Gen. Journal Line"; Amount: Decimal; AddCurrAmount: Decimal; UseAddCurrAmount: Boolean; var CurrencyFactor: Decimal; var GLRegister: Record "G/L Register")
//     begin

//         GLEntry.Comment := GenJournalLine.Comment;
//         GLEntry."Reference 1" := GenJournalLine."Reference 1";
//         GLEntry."Reference 2" := GenJournalLine."Reference 2";
//         GLEntry."Reference 3" := GenJournalLine."Reference 3";

//     end;


//     [EventSubscriber(ObjectType::Table, Database::"Item Journal Line", 'OnAfterCopyItemJnlLineFromPurchLine', '', false, false)]
//     local procedure "Item Journal Line_OnAfterCopyItemJnlLineFromPurchLine"(var ItemJnlLine: Record "Item Journal Line"; PurchLine: Record "Purchase Line")
//     begin
//         ItemJnlLine.Validate(comment, PurchLine.Comment);
//         ItemJnlLine.Validate("Reference 1", PurchLine."Reference 1");
//         ItemJnlLine.Validate("Reference 2", PurchLine."Reference 2");
//         ItemJnlLine.Validate("Reference 3", PurchLine."Reference 3");

//     end;




//     [EventSubscriber(ObjectType::Codeunit, Codeunit::"Item Jnl.-Post Line", 'OnAfterInitItemLedgEntry', '', false, false)]
//     local procedure "Item Jnl.-Post Line_OnAfterInitItemLedgEntry"(var NewItemLedgEntry: Record "Item Ledger Entry"; var ItemJournalLine: Record "Item Journal Line"; var ItemLedgEntryNo: Integer)
//     begin
//         NewItemLedgEntry.Comment := ItemJournalLine.Comment;
//         NewItemLedgEntry."Reference 1" := ItemJournalLine."Reference 1";
//         NewItemLedgEntry."Reference 2" := ItemJournalLine."Reference 2";
//         NewItemLedgEntry."Reference 3" := ItemJournalLine."Reference 3";

//     end;

//     ///TMY / AYAN / To check sales header booleans in warehouse shipmment selected sales order

//     [EventSubscriber(ObjectType::Codeunit, Codeunit::"Get Source Doc. Outbound", 'OnAfterGetSingleOutboundDoc', '', false, false)]
//     local procedure "Get Source Doc. Outbound_OnAfterGetSingleOutboundDoc"(var WarehouseShipmentHeader: Record "Warehouse Shipment Header")
//     var
//         SalesHeader: Record "Sales Header";
//         PaymentTerms: Record "Payment Terms";
//         warehouseShipmentLine: Record "Warehouse Shipment Line";
//     begin

//         warehouseShipmentLine.Reset();
//         warehouseShipmentLine.SetRange("Source Document", warehouseShipmentLine."Source Document"::"Sales Order");
//         warehouseShipmentLine.SetRange("No.", WarehouseShipmentHeader."No.");
//         if warehouseShipmentLine.FindFirst() then begin
//             SalesHeader.Reset();
//             SalesHeader.SetRange("No.", warehouseShipmentLine."Source No.");
//             IF SalesHeader.FindSet() then begin
//                 IF SalesHeader."Credit Limit Exceeded" then begin
//                     Error('Sales Order %1 Credit Limit Exceeded', SalesHeader."No.");
//                 end;
//                 IF SalesHeader."Overdue Shipment" then begin
//                     Error('Sales Order %1 has overdue shipment', SalesHeader."No.");
//                 end;
//                 IF SalesHeader."Payment Terms Code" <> '' then begin
//                     PaymentTerms.Reset();
//                     PaymentTerms.SetRange(Code, SalesHeader."Payment Terms Code");
//                     IF PaymentTerms.FindFirst() then begin
//                         IF PaymentTerms."LC Received" then begin
//                             IF NOT SalesHeader."LC Received" then begin
//                                 Error('LC not received in Sales Order %1.', SalesHeader."No.");
//                             end;
//                             IF (SalesHeader."LC Received") AND (SalesHeader."LC No." = '') then begin
//                                 Error('LC No. cannot be blank in Sales Order %1', SalesHeader."No.");
//                             end;
//                         end;
//                     end;
//                 end;
//             end;
//         end;






//     end;









//     var
//         MfgSetup: Record "Manufacturing Setup";
//         CostHandled: Boolean;
//         Cnt: Integer;
// }
