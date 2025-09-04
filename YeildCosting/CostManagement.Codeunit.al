codeunit 50000 "Cost Management"
{
    trigger OnRun()
    begin

    end;

    procedure CreateResidueEntry(Rec: Record "Item Journal Line")
    var
        MfgSetup: Record "Manufacturing Setup";
        RoutingHdr: Record "Routing Header";
        ProdHdr: Record "Production Order";
        CostSheetLine: Record "Monthly Cost Sheet Line";
        Fam: Record Family;
        ItemJournalLine: Record "Item Journal Line";
        ItemJournalLine2: Record "Item Journal Line";
        ItemJournalLine3: Record "Item Journal Line";
        ItemJournalLine4: Record "Item Journal Line";
        ItemJournalLine5: Record "Item Journal Line";
        ItemNo: Code[20];
        Cnt: Integer;
        Cnt2: Integer;
        FormatDate: Date;
        prodOrdLine: Record "Prod. Order Line";
        LineNo: Integer;
    begin
        MfgSetup.Get();
        if not MfgSetup."POC Cost Calculation" then
            exit;
        MfgSetup.TestField("Residue Cons. Jnl. Batch");
        MfgSetup.TestField("Residue Cons. Jnl. Template");
        if RoutingHdr.Get(Rec."Routing No.") then;
        ProdHdr.Reset();
        ProdHdr.SetRange(ProdHdr.Status, ProdHdr.Status::Released);
        ProdHdr.SetRange("No.", Rec."Order No.");
        if ProdHdr.FindFirst() then
            if Not (ProdHdr."Source Type" = ProdHdr."Source Type"::Family) then
                exit;
        //  RoutingHdr.TestField("Quantity per Hour");
        //ItemJournalLine."Total Hours" := ProdHdr.Quantity / RoutingHdr."Quantity per Hour";
        Fam.Reset();
        Fam.SetRange("No.", ProdHdr."Source No.");
        if Fam.FindFirst() then;
        //Evaluate(FormatDate, Format(WorkDate(), 0, '<Day,2>/<Month,2>/<Year4>'));
        ItemJournalLine3.Reset();
        ItemJournalLine3.SetRange("Journal Template Name", Rec."Journal Template Name");
        ItemJournalLine3.SetRange("Journal Batch Name", Rec."Journal Batch Name");
        ItemJournalLine3.SetRange("Order No.", ProdHdr."No.");
        ItemJournalLine3.SetAutoCalcFields("Output Type");
        ItemJournalLine3.SetRange("Output Type", 'RESIDUE');
        ItemJournalLine3.SetFilter("Output Quantity", '<>%1', 0);
        if ItemJournalLine3.FindSet() then
            repeat
                //*************************************************************************************//
                ItemJournalLine.Reset();
                ItemJournalLine.SetRange("Journal Template Name", Rec."Journal Template Name");
                ItemJournalLine.SetRange("Journal Batch Name", Rec."Journal Batch Name");
                if ItemJournalLine.FindLast() then
                    LineNo := ItemJournalLine."Line No."
                else
                    LineNo := 10000;
                //*************************************************************************************//
                Cnt2 := 0;
                prodOrdLine.Reset();
                prodOrdLine.SetRange(prodOrdLine.Status, prodOrdLine.Status::Released);
                prodOrdLine.SetRange("Prod. Order No.", ProdHdr."No.");
                prodOrdLine.SetAutoCalcFields("Output Type");
                prodOrdLine.SetRange("Output Type", 'FINISHED');
                if prodOrdLine.FindSet() then
                    Cnt := prodOrdLine.Count;
                repeat
                    //Find Posting Group
                    ItemJournalLine4.Reset();
                    ItemJournalLine4.SetRange("Journal Template Name", Rec."Journal Template Name");
                    ItemJournalLine4.SetRange("Journal Batch Name", Rec."Journal Batch Name");
                    ItemJournalLine4.SetRange("Item No.", prodOrdLine."Item No.");
                    if ItemJournalLine4.FindFirst() then;
                    //*************************************
                    //Find Costing % 
                    CostSheetLine.Reset();
                    CostSheetLine.SetRange(CostSheetLine."Document No.", Fam."Structure Code");
                    CostSheetLine.SetRange(CostSheetLine."Item No.", prodOrdLine."Item No.");
                    CostSheetLine.SetRange(Month, Date2DMY(ProdHdr."Starting Date", 2));//WorkDate()
                    CostSheetLine.SetRange(CostSheetLine.Year, Date2DMY(ProdHdr."Starting Date", 3));//WorkDate()
                    if CostSheetLine.FindFirst() then;
                    Cnt2 := Cnt2 + 1;

                    //check source item qty
                    ItemJournalLine5.Reset();
                    ItemJournalLine5.SetRange("Journal Template Name", Rec."Journal Template Name");
                    ItemJournalLine5.SetRange("Journal Batch Name", Rec."Journal Batch Name");
                    ItemJournalLine5.SetRange("Item No.", ItemJournalLine."Source No.");
                    ItemJournalLine5.SetRange("Order No.", ProdHdr."No.");
                    ItemJournalLine5.SetAutoCalcFields("Output Type");
                    ItemJournalLine5.SetRange("Output Type", 'FINISHED');
                    ItemJournalLine5.SetFilter("Output Quantity", '<>%1', 0);
                    if ItemJournalLine5.FindFirst() then begin
                        ItemJournalLine2.Init();
                        ItemJournalLine2."Journal Template Name" := MfgSetup."Residue Cons. Jnl. Template";
                        ItemJournalLine2."Journal Batch Name" := MfgSetup."Residue Cons. Jnl. Batch";
                        ItemJournalLine2."Line No." := LineNo + 1000;
                        ItemJournalLine2.Validate("Item No.", ItemJournalLine3."Item No.");
                        ItemJournalLine2."Posting Date" := Rec."Posting Date";
                        ItemJournalLine2."Order Type" := ItemJournalLine2."Order Type"::Production;
                        ItemJournalLine2."Entry Type" := ItemJournalLine2."Entry Type"::Consumption;
                        ItemJournalLine2."Source Type" := ItemJournalLine2."Source Type"::Item;
                        ItemJournalLine2."Source No." := prodOrdLine."Item No.";
                        ItemJournalLine2."Order No." := Rec."Order No.";
                        ItemJournalLine2."Order Line No." := ItemJournalLine3."Order Line No.";
                        ItemJournalLine2."Document No." := Rec."Document No.";
                        ItemJournalLine2."Location Code" := Rec."Location Code";
                        ItemJournalLine2."Inventory Posting Group" := ItemJournalLine4."Inventory Posting Group";
                        ItemJournalLine2."Gen. Prod. Posting Group" := ItemJournalLine4."Gen. Prod. Posting Group";
                        ItemJournalLine2."Gen. Bus. Posting Group" := ItemJournalLine4."Gen. Bus. Posting Group";
                        ItemJournalLine2."Source Code" := ItemJournalLine4."Source Code";
                        ItemJournalLine2."Gen. Prod. Posting Group" := ItemJournalLine4."Gen. Prod. Posting Group";
                        ItemJournalLine2.Validate("Quantity (Base)", ItemJournalLine3."Quantity (Base)" / cnt);
                        ItemJournalLine2.Validate("Unit Cost", -ItemJournalLine3."Std. Unit Cost");
                        ItemJournalLine2.Validate("Unit Amount", -ItemJournalLine3."Std. Unit Cost");
                        ItemJournalLine2.validate("Output Quantity (Base)", -ItemJournalLine3."Output Quantity (Base)" / Cnt);
                        CostSheetLine.TestField("Yield %");
                        If NOT (CostSheetLine."Output Type" = 'RESIDUE') THEN
                            CostSheetLine.TestField("Costing %");
                        ItemJournalLine2.Amount := -ItemJournalLine3.Amount * CostSheetLine."Calculated Cost";
                        ItemJournalLine2.Insert();
                        LineNo := ItemJournalLine2."Line No.";
                        /*    ItemJournalLine."Calc Perc" := round((CostSheetLine."Calculated Cost" * 0.01), 0.01);
                           ItemJournalLine.Amount := Round((ItemJournalLine."Output Quantity" * ItemJournalLine."Unit Amount" * ItemJournalLine."Calc Perc"), 0.01);
                           if (ItemJournalLine."Entry Type" = ItemJournalLine."Entry Type"::Output) and (ItemJournalLine."Unit Cost Calculation" = ItemJournalLine."Unit Cost Calculation"::Time) then
                               ItemJournalLine.Amount := ItemJournalLine."Total Hours" * ItemJournalLine."Unit Cost";// Modified */
                    end;
                until (prodOrdLine.Next() = 0) or (Cnt2 = Cnt);
            until ItemJournalLine3.next() = 0;
    end;
    //TMY / AYAN / 100225 / modified reverse residue calculation
    procedure CreateResidueEntryCJL(Rec: Record "Item Journal Line")
    var
        MfgSetup: Record "Manufacturing Setup";
        RoutingHdr: Record "Routing Header";
        ProdHdr: Record "Production Order";
        CostSheetLine: Record "Monthly Cost Sheet Line";
        Fam: Record Family;
        ItemJournalLine: Record "Item Journal Line";
        ResLedgEntry: Record "Residue Ledger Entry";
        ItemJournalLine3: Record "Item Journal Line";
        ItemJournalLine4: Record "Item Journal Line";
        ItemJournalLine5: Record "Item Journal Line";
        ItemJnlLine: Record "Item Journal Line";
        ItemNo: Code[20];
        Cnt: Integer;
        Cnt2: Integer;
        FormatDate: Date;
        prodOrdLine: Record "Prod. Order Line";
        LineNo: Integer;

        item: Record Item;
    begin
        DeleteResidueEntry(Rec);
        MfgSetup.Get();
        if not MfgSetup."POC Cost Calculation" then
            exit;
        // MfgSetup.TestField("Residue Cons. Jnl. Batch");
        // MfgSetup.TestField("Residue Cons. Jnl. Template");
        if RoutingHdr.Get(Rec."Routing No.") then;
        ProdHdr.Reset();
        ProdHdr.SetRange(ProdHdr.Status, ProdHdr.Status::Released);
        ProdHdr.SetRange("No.", Rec."Order No.");
        if ProdHdr.FindFirst() then
            if Not (ProdHdr."Source Type" = ProdHdr."Source Type"::Family) then
                exit;
        //  RoutingHdr.TestField("Quantity per Hour");
        //ItemJournalLine."Total Hours" := ProdHdr.Quantity / RoutingHdr."Quantity per Hour";
        Fam.Reset();
        Fam.SetRange("No.", ProdHdr."Source No.");
        if Fam.FindFirst() then;
        //Evaluate(FormatDate, Format(WorkDate(), 0, '<Day,2>/<Month,2>/<Year4>'));
        Clear(ItemJournalLine3);
        ItemJournalLine3.Reset();
        ItemJournalLine3.SetRange("Journal Template Name", Rec."Journal Template Name");
        ItemJournalLine3.SetRange("Journal Batch Name", Rec."Journal Batch Name");
        ItemJournalLine3.SetRange("Order No.", ProdHdr."No.");
        ItemJournalLine3.SetAutoCalcFields("Output Type");
        ItemJournalLine3.SetRange("Output Type", 'RESIDUE');
        ItemJournalLine3.SetFilter("Output Quantity", '<>%1', 0);
        if ItemJournalLine3.FindSet() then begin
            repeat
                //*************************************************************************************//
                ResLedgEntry.Reset();
                ResLedgEntry.SetRange("Journal Template Name", Rec."Journal Template Name");
                ResLedgEntry.SetRange("Journal Batch Name", Rec."Journal Batch Name");
                ResLedgEntry.SetRange("Document No.", Rec."Document No.");
                // ResLedgEntry.SetRange("Source No.", Rec."Source No.");
                if ResLedgEntry.FindLast() then
                    LineNo := ResLedgEntry."Line No." + 10000
                else
                    LineNo := 10000;
                //*************************************************************************************//
                Cnt2 := 0;
                Cnt := 0;
                ItemJnlLine.Reset();
                ItemJnlLine.Setrange("Journal Template Name", Rec."Journal Template Name");
                ItemJnlLine.Setrange("Journal Batch Name", Rec."Journal Batch Name");
                ItemJnlLine.SetRange("Document No.", Rec."Document No.");
                ItemJnlLine.SetAutoCalcFields("Output Type");
                ItemJnlLine.SetRange("Output Type", 'RAW MAT');
                ItemJnlLine.SetFilter(Quantity, '<>%1', 0); //Tecsa-VK 07092024 code uncomment
                if ItemJnlLine.FindSet() then
                    repeat
                        ItemJournalLine5.Reset();
                        ItemJournalLine5.SetRange("Journal Template Name", Rec."Journal Template Name");
                        ItemJournalLine5.SetRange("Journal Batch Name", Rec."Journal Batch Name");
                        ItemJournalLine5.SetRange("Item No.", ItemJnlLine."Source No.");
                        ItemJournalLine5.SetRange("Order No.", ProdHdr."No.");
                        ItemJournalLine5.SetAutoCalcFields("Output Type");
                        ItemJournalLine5.SetRange("Output Type", 'FINISHED');
                        ItemJournalLine5.SetFilter("Output Quantity", '=%1', 0);
                        if not ItemJournalLine5.FindFirst() then
                            Cnt += 1;
                    until ItemJnlLine.Next() = 0;

                ItemJnlLine.Reset();
                ItemJnlLine.Setrange("Journal Template Name", Rec."Journal Template Name");
                ItemJnlLine.Setrange("Journal Batch Name", Rec."Journal Batch Name");
                ItemJnlLine.SetRange("Document No.", Rec."Document No.");
                ItemJnlLine.SetAutoCalcFields("Output Type");
                ItemJnlLine.SetRange("Output Type", 'RAW MAT');
                ItemJnlLine.SetFilter(Quantity, '<>%1', 0); //Tecsa-VK 07092024 code uncomment
                if ItemJnlLine.FindSet() then
                    //  Cnt := ItemJnlLine.Count;
                    repeat
                        //Find Posting Group
                        ItemJournalLine4.Reset();
                        ItemJournalLine4.SetRange("Journal Template Name", Rec."Journal Template Name");
                        ItemJournalLine4.SetRange("Journal Batch Name", Rec."Journal Batch Name");
                        ItemJournalLine4.SetRange("Item No.", prodOrdLine."Item No.");
                        if ItemJournalLine4.FindFirst() then;
                        //*************************************                       
                        //check source item qty
                        ItemJournalLine5.Reset();
                        ItemJournalLine5.SetRange("Journal Template Name", Rec."Journal Template Name");
                        ItemJournalLine5.SetRange("Journal Batch Name", Rec."Journal Batch Name");
                        ItemJournalLine5.SetRange("Item No.", ItemJnlLine."Source No.");
                        ItemJournalLine5.SetRange("Order No.", ProdHdr."No.");
                        ItemJournalLine5.SetAutoCalcFields("Output Type");
                        ItemJournalLine5.SetRange("Output Type", 'FINISHED');
                        ItemJournalLine5.SetFilter("Output Quantity", '=%1', 0);
                        if not ItemJournalLine5.FindFirst() then begin
                            //Find Costing % 
                            CostSheetLine.Reset();
                            CostSheetLine.SetRange(CostSheetLine."Document No.", Fam."Structure Code");
                            CostSheetLine.SetRange(CostSheetLine."Item No.", ItemJnlLine."Source No.");
                            CostSheetLine.SetRange(Month, Date2DMY(ProdHdr."Starting Date", 2)); //WorkDate()
                            CostSheetLine.SetRange(CostSheetLine.Year, Date2DMY(ProdHdr."Starting Date", 3)); //WorkDate()
                            if CostSheetLine.FindFirst() then;
                            Cnt2 := Cnt2 + 1;

                            ResLedgEntry.Init();
                            ResLedgEntry."Journal Template Name" := Rec."Journal Template Name";
                            ResLedgEntry."Journal Batch Name" := Rec."Journal Batch Name";
                            ResLedgEntry."Line No." := LineNo;
                            ResLedgEntry."Prod. Jnl Line No." := ItemJnlLine."Line No.";
                            ResLedgEntry."Source Type" := ResLedgEntry."Source Type"::Item;
                            ResLedgEntry.Validate("Item No.", ItemJnlLine."Item No.");
                            ResLedgEntry."Posting Date" := Rec."Posting Date";
                            ResLedgEntry."Order Type" := ResLedgEntry."Order Type"::Production;
                            ResLedgEntry."Entry Type" := ResLedgEntry."Entry Type"::Output;
                            ResLedgEntry."Source No." := ItemJnlLine."Source No.";
                            ResLedgEntry."Order No." := Rec."Order No.";
                            ResLedgEntry."Order Line No." := ItemJnlLine."Order Line No.";
                            ResLedgEntry."Document No." := Rec."Document No.";
                            ResLedgEntry."Location Code" := ItemJnlLine."Location Code";
                            ResLedgEntry."Bin Code" := ItemJnlLine."Bin Code";
                            ResLedgEntry.Description := ItemJnlLine.Description;
                            ResLedgEntry."Inventory Posting Group" := ItemJnlLine."Inventory Posting Group";
                            ResLedgEntry."Gen. Prod. Posting Group" := ItemJnlLine."Gen. Prod. Posting Group";
                            ResLedgEntry."Gen. Bus. Posting Group" := ItemJnlLine."Gen. Bus. Posting Group";
                            ResLedgEntry."Source Code" := ItemJnlLine."Source Code";
                            ResLedgEntry."Gen. Prod. Posting Group" := ItemJnlLine."Gen. Prod. Posting Group";
                            if cnt = 0 then exit;
                            // Tecsa-VK 07092024
                            // ResLedgEntry.Validate("Output Quantity", ItemJournalLine3."Output Quantity" / cnt);
                            // Tecsa-VK 07092024
                            ResLedgEntry.Validate("Unit Cost", -ItemJournalLine3."Std. Unit Cost");
                            ResLedgEntry.Validate("Unit Amount", -ItemJournalLine3."Std. Unit Cost");
                            // ResLedgEntry."Unit of Measure Code" := ItemJournalLine3."Unit of Measure Code";
                            item.Reset();
                            item.SetRange("No.", ItemJournalLine3."Item No.");
                            if item.FindFirst() then begin
                                ResLedgEntry.Validate("Unit of Measure Code", item."Base Unit of Measure");
                            end;
                            // Tecsa-VK 07092024                    
                            ResLedgEntry.validate("Output Quantity", -ItemJournalLine3."Output Quantity (base)" / Cnt);
                            ResLedgEntry."Residue Factor" := Fam."Residue Factor";
                            // ResLedgEntry.validate("Output Quantity", -Round(ItemJournalLine3."Output Quantity", 0.01));
                            // Tecsa-VK 07092024
                            CostSheetLine.TestField("Yield %");
                            If NOT (CostSheetLine."Output Type" = 'RESIDUE') THEN
                                CostSheetLine.TestField("Costing %");
                            // ResLedgEntry.Amount := -ItemJournalLine3.Amount * CostSheetLine."Calculated Cost" * 0.01;
                            //TMY/ASHIK/30042024 updated formula of ResLedgeEntry Amount 
                            ResLedgEntry.Amount := -(ItemJournalLine3.Amount * CostSheetLine."Calculated Cost");

                            ResLedgEntry.Validate("Unit Cost", -(ResLedgEntry.Amount / ResLedgEntry."Output Quantity"));


                            //TMY / AYAN / 100225 / adding new dummy item and location
                            // item.Reset();
                            // item.SetRange("No.", ItemJournalLine3."Item No.");
                            // if item.FindFirst() then begin
                            //     ResLedgEntry."Dummy Item" := item."Dummy Item";
                            //     ResLedgEntry."Location Code" := MfgSetup."Dummy Location";
                            // end;
                            item.Reset();
                            item.SetRange("No.", ItemJournalLine3."Item No.");
                            if item.FindFirst() then begin
                                ResLedgEntry."Dummy Item" := ItemJournalLine3."Item No.";
                                ResLedgEntry.Validate("Item No.", item."Dummy Item");
                                ResLedgEntry."Location Code" := MfgSetup."Dummy Location";
                            end;

                            ResLedgEntry.Insert();
                            LineNo += 10000;
                            /*    ItemJournalLine."Calc Perc" := round((CostSheetLine."Calculated Cost" * 0.01), 0.01);
                               ItemJournalLine.Amount := Round((ItemJournalLine."Output Quantity" * ItemJournalLine."Unit Amount" * ItemJournalLine."Calc Perc"), 0.01);
                               if (ItemJournalLine."Entry Type" = ItemJournalLine."Entry Type"::Output) and (ItemJournalLine."Unit Cost Calculation" = ItemJournalLine."Unit Cost Calculation"::Time) then
                                   ItemJournalLine.Amount := ItemJournalLine."Total Hours" * ItemJournalLine."Unit Cost";// Modified */
                        end;
                    until (ItemJnlLine.Next() = 0) or (Cnt2 = Cnt);

            UNTIL ItemJournalLine3.NEXT() = 0;



        end;

        Clear(ItemJournalLine3);
        ItemJournalLine3.Reset();
        ItemJournalLine3.SetRange("Journal Template Name", Rec."Journal Template Name");
        ItemJournalLine3.SetRange("Journal Batch Name", Rec."Journal Batch Name");
        ItemJournalLine3.SetRange("Order No.", ProdHdr."No.");
        ItemJournalLine3.SetAutoCalcFields("Output Type");
        ItemJournalLine3.SetRange("Output Type", 'RESIDUE');
        ItemJournalLine3.SetFilter("Output Quantity", '<>%1', 0);
        if ItemJournalLine3.FindSet() then begin
            //TMY / AYAN / 100225 / adding new lines to crate residue line entry
            repeat
                Clear(LineNo);
                ResLedgEntry.Reset();
                ResLedgEntry.SetRange("Journal Template Name", Rec."Journal Template Name");
                ResLedgEntry.SetRange("Journal Batch Name", Rec."Journal Batch Name");
                ResLedgEntry.SetRange("Document No.", Rec."Document No.");
                if ResLedgEntry.FindLast() then
                    LineNo := ResLedgEntry."Line No." + 10000
                else
                    LineNo := 10000;
                //Residue creation from prod jnl page
                ResLedgEntry.Init();
                ResLedgEntry."Journal Template Name" := ItemJournalLine3."Journal Template Name";
                ResLedgEntry."Journal Batch Name" := ItemJournalLine3."Journal Batch Name";
                ResLedgEntry."Line No." := LineNo;
                ResLedgEntry."Prod. Jnl Line No." := ItemJournalLine3."Line No.";
                ResLedgEntry."Source Type" := ResLedgEntry."Source Type"::Item;
                ResLedgEntry.Validate("Item No.", ItemJournalLine3."Item No.");
                //TMY / AYAN / 100225 / adding new dummy item and location
                item.Reset();
                item.SetRange("No.", ItemJournalLine3."Item No.");
                if item.FindFirst() then begin
                    ResLedgEntry."Dummy Item" := ItemJournalLine3."Item No.";
                    ResLedgEntry.Validate("Item No.", item."Dummy Item");
                    ResLedgEntry."Location Code" := MfgSetup."Dummy Location";
                end;
                ResLedgEntry."Posting Date" := ItemJournalLine3."Posting Date";
                ResLedgEntry."Order Type" := ResLedgEntry."Order Type"::Production;
                ResLedgEntry."Entry Type" := ResLedgEntry."Entry Type"::Output;
                ResLedgEntry."Source No." := ItemJournalLine3."Source No.";
                ResLedgEntry."Order No." := ItemJournalLine3."Order No.";
                ResLedgEntry."Order Line No." := ItemJournalLine3."Order Line No.";
                ResLedgEntry."Document No." := ItemJournalLine3."Document No.";
                // ResLedgEntry."Location Code" := ItemJournalLine3."Location Code";
                ResLedgEntry."Bin Code" := ItemJournalLine3."Bin Code";
                ResLedgEntry.Description := ItemJournalLine3.Description;
                ResLedgEntry."Inventory Posting Group" := ItemJournalLine3."Inventory Posting Group";
                ResLedgEntry."Gen. Prod. Posting Group" := ItemJournalLine3."Gen. Prod. Posting Group";
                ResLedgEntry."Gen. Bus. Posting Group" := ItemJournalLine3."Gen. Bus. Posting Group";
                ResLedgEntry."Source Code" := ItemJournalLine3."Source Code";
                ResLedgEntry."Gen. Prod. Posting Group" := ItemJournalLine3."Gen. Prod. Posting Group";
                // ResLedgEntry.Validate("Unit Cost", -ItemJournalLine3."Std. Unit Cost");
                ResLedgEntry.Validate("Unit Amount", -ItemJournalLine3."Std. Unit Cost");
                // ResLedgEntry."Unit of Measure Code" := ItemJournalLine3."Unit of Measure Code";
                item.Reset();
                item.SetRange("No.", ItemJournalLine3."Item No.");
                if item.FindFirst() then begin
                    ResLedgEntry.Validate("Unit of Measure Code", item."Base Unit of Measure");
                end;

                ResLedgEntry.validate("Output Quantity", ABS(ItemJournalLine3."Output Quantity (Base)"));
                ResLedgEntry."Residue Factor" := Fam."Residue Factor";

                ResLedgEntry.Amount := ABS(ItemJournalLine3.Amount);

                //added calculated unit cost for residue entry 
                ResLedgEntry.Validate("Unit Cost", ResLedgEntry.Amount / ResLedgEntry."Output Quantity");


                ResLedgEntry.Insert();
                LineNo += 10000;

            until ItemJournalLine3.Next() = 0;
        end;


        if Not fam."Residue Factor" then
            Commit();
        if fam."Residue Factor" then
            UpdateAmountResidue(Rec); //Not Require
    end;



    //TMY / AYAN / 100225 / old crate residue line code

    // procedure CreateResidueEntryCJL(Rec: Record "Item Journal Line")
    // var
    //     MfgSetup: Record "Manufacturing Setup";
    //     RoutingHdr: Record "Routing Header";
    //     ProdHdr: Record "Production Order";
    //     CostSheetLine: Record "Monthly Cost Sheet Line";
    //     Fam: Record Family;
    //     ItemJournalLine: Record "Item Journal Line";
    //     ResLedgEntry: Record "Residue Ledger Entry";
    //     ItemJournalLine3: Record "Item Journal Line";
    //     ItemJournalLine4: Record "Item Journal Line";
    //     ItemJournalLine5: Record "Item Journal Line";
    //     ItemJnlLine: Record "Item Journal Line";
    //     ItemNo: Code[20];
    //     Cnt: Integer;
    //     Cnt2: Integer;
    //     FormatDate: Date;
    //     prodOrdLine: Record "Prod. Order Line";
    //     LineNo: Integer;
    // begin
    //     DeleteResidueEntry(Rec);
    //     MfgSetup.Get();
    //     if not MfgSetup."POC Cost Calculation" then
    //         exit;
    //     // MfgSetup.TestField("Residue Cons. Jnl. Batch");
    //     // MfgSetup.TestField("Residue Cons. Jnl. Template");
    //     if RoutingHdr.Get(Rec."Routing No.") then;
    //     ProdHdr.Reset();
    //     ProdHdr.SetRange(ProdHdr.Status, ProdHdr.Status::Released);
    //     ProdHdr.SetRange("No.", Rec."Order No.");
    //     if ProdHdr.FindFirst() then
    //         if Not (ProdHdr."Source Type" = ProdHdr."Source Type"::Family) then
    //             exit;
    //     //  RoutingHdr.TestField("Quantity per Hour");
    //     //ItemJournalLine."Total Hours" := ProdHdr.Quantity / RoutingHdr."Quantity per Hour";
    //     Fam.Reset();
    //     Fam.SetRange("No.", ProdHdr."Source No.");
    //     if Fam.FindFirst() then;
    //     //Evaluate(FormatDate, Format(WorkDate(), 0, '<Day,2>/<Month,2>/<Year4>'));
    //     Clear(ItemJournalLine3);
    //     ItemJournalLine3.Reset();
    //     ItemJournalLine3.SetRange("Journal Template Name", Rec."Journal Template Name");
    //     ItemJournalLine3.SetRange("Journal Batch Name", Rec."Journal Batch Name");
    //     ItemJournalLine3.SetRange("Order No.", ProdHdr."No.");
    //     ItemJournalLine3.SetAutoCalcFields("Output Type");
    //     ItemJournalLine3.SetRange("Output Type", 'RESIDUE');
    //     ItemJournalLine3.SetFilter("Output Quantity", '<>%1', 0);
    //     if ItemJournalLine3.FindSet() then
    //         repeat
    //             //*************************************************************************************//
    //             ResLedgEntry.Reset();
    //             ResLedgEntry.SetRange("Journal Template Name", Rec."Journal Template Name");
    //             ResLedgEntry.SetRange("Journal Batch Name", Rec."Journal Batch Name");
    //             ResLedgEntry.SetRange("Document No.", Rec."Document No.");
    //             // ResLedgEntry.SetRange("Source No.", Rec."Source No.");
    //             if ResLedgEntry.FindLast() then
    //                 LineNo := ResLedgEntry."Line No." + 10000
    //             else
    //                 LineNo := 10000;
    //             //*************************************************************************************//
    //             Cnt2 := 0;
    //             Cnt := 0;
    //             ItemJnlLine.Reset();
    //             ItemJnlLine.Setrange("Journal Template Name", Rec."Journal Template Name");
    //             ItemJnlLine.Setrange("Journal Batch Name", Rec."Journal Batch Name");
    //             ItemJnlLine.SetRange("Document No.", Rec."Document No.");
    //             ItemJnlLine.SetAutoCalcFields("Output Type");
    //             ItemJnlLine.SetRange("Output Type", 'RAW MAT');
    //             ItemJnlLine.SetFilter(Quantity, '<>%1', 0); //Tecsa-VK 07092024 code uncomment
    //             if ItemJnlLine.FindSet() then
    //                 repeat
    //                     ItemJournalLine5.Reset();
    //                     ItemJournalLine5.SetRange("Journal Template Name", Rec."Journal Template Name");
    //                     ItemJournalLine5.SetRange("Journal Batch Name", Rec."Journal Batch Name");
    //                     ItemJournalLine5.SetRange("Item No.", ItemJnlLine."Source No.");
    //                     ItemJournalLine5.SetRange("Order No.", ProdHdr."No.");
    //                     ItemJournalLine5.SetAutoCalcFields("Output Type");
    //                     ItemJournalLine5.SetRange("Output Type", 'FINISHED');
    //                     ItemJournalLine5.SetFilter("Output Quantity", '=%1', 0);
    //                     if not ItemJournalLine5.FindFirst() then
    //                         Cnt += 1;
    //                 until ItemJnlLine.Next() = 0;

    //             ItemJnlLine.Reset();
    //             ItemJnlLine.Setrange("Journal Template Name", Rec."Journal Template Name");
    //             ItemJnlLine.Setrange("Journal Batch Name", Rec."Journal Batch Name");
    //             ItemJnlLine.SetRange("Document No.", Rec."Document No.");
    //             ItemJnlLine.SetAutoCalcFields("Output Type");
    //             ItemJnlLine.SetRange("Output Type", 'RAW MAT');
    //             ItemJnlLine.SetFilter(Quantity, '<>%1', 0); //Tecsa-VK 07092024 code uncomment
    //             if ItemJnlLine.FindSet() then
    //                 //  Cnt := ItemJnlLine.Count;
    //                 repeat
    //                     //Find Posting Group
    //                     ItemJournalLine4.Reset();
    //                     ItemJournalLine4.SetRange("Journal Template Name", Rec."Journal Template Name");
    //                     ItemJournalLine4.SetRange("Journal Batch Name", Rec."Journal Batch Name");
    //                     ItemJournalLine4.SetRange("Item No.", prodOrdLine."Item No.");
    //                     if ItemJournalLine4.FindFirst() then;
    //                     //*************************************                       
    //                     //check source item qty
    //                     ItemJournalLine5.Reset();
    //                     ItemJournalLine5.SetRange("Journal Template Name", Rec."Journal Template Name");
    //                     ItemJournalLine5.SetRange("Journal Batch Name", Rec."Journal Batch Name");
    //                     ItemJournalLine5.SetRange("Item No.", ItemJnlLine."Source No.");
    //                     ItemJournalLine5.SetRange("Order No.", ProdHdr."No.");
    //                     ItemJournalLine5.SetAutoCalcFields("Output Type");
    //                     ItemJournalLine5.SetRange("Output Type", 'FINISHED');
    //                     ItemJournalLine5.SetFilter("Output Quantity", '=%1', 0);
    //                     if not ItemJournalLine5.FindFirst() then begin
    //                         //Find Costing % 
    //                         CostSheetLine.Reset();
    //                         CostSheetLine.SetRange(CostSheetLine."Document No.", Fam."Structure Code");
    //                         CostSheetLine.SetRange(CostSheetLine."Item No.", ItemJnlLine."Source No.");
    //                         CostSheetLine.SetRange(Month, Date2DMY(ProdHdr."Starting Date", 2)); //WorkDate()
    //                         CostSheetLine.SetRange(CostSheetLine.Year, Date2DMY(ProdHdr."Starting Date", 3)); //WorkDate()
    //                         if CostSheetLine.FindFirst() then;
    //                         Cnt2 := Cnt2 + 1;

    //                         ResLedgEntry.Init();
    //                         ResLedgEntry."Journal Template Name" := Rec."Journal Template Name";
    //                         ResLedgEntry."Journal Batch Name" := Rec."Journal Batch Name";
    //                         ResLedgEntry."Line No." := LineNo;
    //                         ResLedgEntry."Prod. Jnl Line No." := ItemJnlLine."Line No.";
    //                         ResLedgEntry."Source Type" := ResLedgEntry."Source Type"::Item;
    //                         ResLedgEntry.Validate("Item No.", ItemJnlLine."Item No.");
    //                         ResLedgEntry."Posting Date" := Rec."Posting Date";
    //                         ResLedgEntry."Order Type" := ResLedgEntry."Order Type"::Production;
    //                         ResLedgEntry."Entry Type" := ResLedgEntry."Entry Type"::Output;
    //                         ResLedgEntry."Source No." := ItemJnlLine."Source No.";
    //                         ResLedgEntry."Order No." := Rec."Order No.";
    //                         ResLedgEntry."Order Line No." := ItemJnlLine."Order Line No.";
    //                         ResLedgEntry."Document No." := Rec."Document No.";
    //                         ResLedgEntry."Location Code" := ItemJnlLine."Location Code";
    //                         ResLedgEntry."Bin Code" := ItemJnlLine."Bin Code";
    //                         ResLedgEntry.Description := ItemJnlLine.Description;
    //                         ResLedgEntry."Inventory Posting Group" := ItemJnlLine."Inventory Posting Group";
    //                         ResLedgEntry."Gen. Prod. Posting Group" := ItemJnlLine."Gen. Prod. Posting Group";
    //                         ResLedgEntry."Gen. Bus. Posting Group" := ItemJnlLine."Gen. Bus. Posting Group";
    //                         ResLedgEntry."Source Code" := ItemJnlLine."Source Code";
    //                         ResLedgEntry."Gen. Prod. Posting Group" := ItemJnlLine."Gen. Prod. Posting Group";
    //                         if cnt = 0 then exit;
    //                         // Tecsa-VK 07092024
    //                         // ResLedgEntry.Validate("Output Quantity", ItemJournalLine3."Output Quantity" / cnt);
    //                         // Tecsa-VK 07092024
    //                         ResLedgEntry.Validate("Unit Cost", -ItemJournalLine3."Std. Unit Cost");
    //                         ResLedgEntry.Validate("Unit Amount", -ItemJournalLine3."Std. Unit Cost");
    //                         ResLedgEntry."Unit of Measure Code" := ItemJournalLine3."Unit of Measure Code";
    //                         // Tecsa-VK 07092024                    
    //                         ResLedgEntry.validate("Output Quantity", -Round(ItemJournalLine3."Output Quantity" / Cnt, 0.01));
    //                         ResLedgEntry."Residue Factor" := Fam."Residue Factor";
    //                         // ResLedgEntry.validate("Output Quantity", -Round(ItemJournalLine3."Output Quantity", 0.01));
    //                         // Tecsa-VK 07092024
    //                         CostSheetLine.TestField("Yield %");
    //                         If NOT (CostSheetLine."Output Type" = 'RESIDUE') THEN
    //                             CostSheetLine.TestField("Costing %");
    //                         // ResLedgEntry.Amount := -ItemJournalLine3.Amount * CostSheetLine."Calculated Cost" * 0.01;
    //                         //TMY/ASHIK/30042024 updated formula of ResLedgeEntry Amount 
    //                         ResLedgEntry.Amount := -(ItemJournalLine3.Amount * CostSheetLine."Calculated Cost");
    //                         ResLedgEntry.Insert();
    //                         LineNo += 10000;
    //                         /*    ItemJournalLine."Calc Perc" := round((CostSheetLine."Calculated Cost" * 0.01), 0.01);
    //                            ItemJournalLine.Amount := Round((ItemJournalLine."Output Quantity" * ItemJournalLine."Unit Amount" * ItemJournalLine."Calc Perc"), 0.01);
    //                            if (ItemJournalLine."Entry Type" = ItemJournalLine."Entry Type"::Output) and (ItemJournalLine."Unit Cost Calculation" = ItemJournalLine."Unit Cost Calculation"::Time) then
    //                                ItemJournalLine.Amount := ItemJournalLine."Total Hours" * ItemJournalLine."Unit Cost";// Modified */
    //                     end;
    //                 until (ItemJnlLine.Next() = 0) or (Cnt2 = Cnt);
    //         UNTIL ItemJournalLine3.NEXT() = 0;
    //     if Not fam."Residue Factor" then
    //         Commit();
    //     if fam."Residue Factor" then
    //         UpdateAmountResidue(Rec); //Not Require
    // end;

    procedure UpdateAmountOld(Rec: Record "Item Journal Line")
    var
        ItemJnlLine: Record "Item Journal Line";
        ItemJnlLine2: Record "Item Journal Line";
        NetAmount: Decimal;
    begin
        /*  ItemJnlLine.Reset();
         ItemJnlLine.Setrange("Journal Template Name", Rec."Journal Template Name");
         ItemJnlLine.Setrange("Journal Batch Name", Rec."Journal Batch Name");
         ItemJnlLine.SetRange("Document No.", Rec."Document No.");
         ItemJnlLine.SetAutoCalcFields("Output Type");
         ItemJnlLine.SetRange("Output Type", 'FINISHED');
         if ItemJnlLine.FindSet() then
             repeat
                 ItemJnlLine.Validate(Amount);
                 ItemJnlLine.Modify();
             until ItemJnlLine.Next() = 0; */
        //*************************************************************************
        NetAmount := 0;
        ItemJnlLine.Reset();
        ItemJnlLine.Setrange("Journal Template Name", Rec."Journal Template Name");
        ItemJnlLine.Setrange("Journal Batch Name", Rec."Journal Batch Name");
        ItemJnlLine.SetRange("Document No.", Rec."Document No.");
        ItemJnlLine.SetAutoCalcFields("Output Type");
        ItemJnlLine.SetRange("Output Type", 'RAW MAT');
        ItemJnlLine.SetFilter(Quantity, '<>%1', 0);
        if ItemJnlLine.FindSet() then
            repeat
                ItemJnlLine2.Reset();
                ItemJnlLine2.Setrange("Journal Template Name", Rec."Journal Template Name");
                ItemJnlLine2.Setrange("Journal Batch Name", Rec."Journal Batch Name");
                ItemJnlLine2.SetRange("Document No.", Rec."Document No.");
                ItemJnlLine2.SetAutoCalcFields("Output Type");
                ItemJnlLine2.SetRange("Output Type", 'RESIDUE');
                ItemJnlLine2.SetRange("Source No.", ItemJnlLine."Source No.");
                if ItemJnlLine2.FindSet() then
                    repeat
                        NetAmount := ItemJnlLine.Amount - ItemJnlLine2.Amount;
                        ItemJnlLine.Validate(ItemJnlLine.Amount, NetAmount);
                        ItemJnlLine.Modify();
                    until ItemJnlLine2.Next() = 0;
            until ItemJnlLine.Next() = 0;
        //************************************************************************
    end;
    //Adjust from Residue Ledger
    procedure UpdateAmountResidue(Rec: Record "Item Journal Line")
    var
        ItemJnlLine2: Record "Residue Ledger Entry";
        ItemJnlLine: Record "Item Journal Line";
        NetAmount: Decimal;
        TotAdj: Decimal;
        ProdHdr: Record "Production Order";
    begin
        ProdHdr.Reset();
        ProdHdr.SetRange(ProdHdr.Status, ProdHdr.Status::Released);
        ProdHdr.SetRange("No.", Rec."Order No.");
        if ProdHdr.FindFirst() then
            if Not (ProdHdr."Source Type" = ProdHdr."Source Type"::Family) then
                exit;
        /*  ItemJnlLine.Reset();
         ItemJnlLine.Setrange("Journal Template Name", Rec."Journal Template Name");
         ItemJnlLine.Setrange("Journal Batch Name", Rec."Journal Batch Name");
         ItemJnlLine.SetRange("Document No.", Rec."Document No.");
         ItemJnlLine.SetAutoCalcFields("Output Type");
         ItemJnlLine.SetRange("Output Type", 'FINISHED');
         if ItemJnlLine.FindSet() then
             repeat
                 ItemJnlLine.Validate(Amount);
                 ItemJnlLine.Modify();
             until ItemJnlLine.Next() = 0; */
        //*************************************************************************
        NetAmount := 0;

        ItemJnlLine.Reset();
        ItemJnlLine.Setrange("Journal Template Name", Rec."Journal Template Name");
        ItemJnlLine.Setrange("Journal Batch Name", Rec."Journal Batch Name");
        ItemJnlLine.SetRange("Document No.", Rec."Document No.");
        ItemJnlLine.SetAutoCalcFields("Output Type");
        ItemJnlLine.SetRange("Output Type", 'RAW MAT');
        ItemJnlLine.SetFilter(Quantity, '<>%1', 0);
        if ItemJnlLine.FindSet() then
            repeat
                TotAdj := 0;
                ItemJnlLine2.Reset();
                ItemJnlLine2.Setrange("Journal Template Name", Rec."Journal Template Name");
                ItemJnlLine2.Setrange("Journal Batch Name", Rec."Journal Batch Name");
                ItemJnlLine2.SetRange("Document No.", Rec."Document No.");
                ItemJnlLine2.Setrange("Item No.", ItemJnlLine."Item No.");
                ItemJnlLine2.Setrange("Prod. Jnl Line No.", ItemJnlLine."Line No.");
                if ItemJnlLine2.FindSet() then begin
                    repeat
                        TotAdj += ItemJnlLine2.Amount;
                    until ItemJnlLine2.Next() = 0;
                    NetAmount := ItemJnlLine.Amount + TotAdj;
                    ItemJnlLine.Validate(ItemJnlLine.Amount, NetAmount);
                    ItemJnlLine.Modify();
                end;
            until ItemJnlLine.Next() = 0;
        Commit();
        //************************************************************************
    end;

    procedure UpdateAmount(Rec: Record "Item Journal Line")
    var
        ItemJnlLine2: Record "Residue Ledger Entry";
        ItemJnlLine: Record "Item Journal Line";
        NetAmount: Decimal;
        TotAdj: Decimal;
        ProdHdr: Record "Production Order";
    begin
        ProdHdr.Reset();
        ProdHdr.SetRange(ProdHdr.Status, ProdHdr.Status::Released);
        ProdHdr.SetRange("No.", Rec."Order No.");
        if ProdHdr.FindFirst() then
            if Not (ProdHdr."Source Type" = ProdHdr."Source Type"::Family) then
                exit;
        //*************************************************************************
        NetAmount := 0;

        ItemJnlLine.Reset();
        ItemJnlLine.Setrange("Journal Template Name", Rec."Journal Template Name");
        ItemJnlLine.Setrange("Journal Batch Name", Rec."Journal Batch Name");
        ItemJnlLine.SetRange("Document No.", Rec."Document No.");
        ItemJnlLine.SetAutoCalcFields("Output Type");
        ItemJnlLine.SetRange("Output Type", 'RAW MAT');
        ItemJnlLine.SetFilter(Quantity, '<>%1', 0);
        if ItemJnlLine.FindSet() then
            repeat
                TotAdj := 0;
                ItemJnlLine2.Reset();
                ItemJnlLine2.Setrange("Journal Template Name", Rec."Journal Template Name");
                ItemJnlLine2.Setrange("Journal Batch Name", Rec."Journal Batch Name");
                ItemJnlLine2.SetRange("Document No.", Rec."Document No.");
                ItemJnlLine2.Setrange("Item No.", ItemJnlLine."Item No.");
                ItemJnlLine2.Setrange("Prod. Jnl Line No.", ItemJnlLine."Line No.");
                if ItemJnlLine2.FindSet() then begin
                    repeat
                        TotAdj += ItemJnlLine2.Amount;
                    until ItemJnlLine2.Next() = 0;
                    NetAmount := ItemJnlLine.Amount + TotAdj;
                    ItemJnlLine.Validate(ItemJnlLine.Amount, NetAmount);
                    ItemJnlLine.Modify();
                end;
            until ItemJnlLine.Next() = 0;
        //************************************************************************
    end;
    //////////////////////////////
    procedure ReCalculate(Rec: Record "Item Journal Line")
    var
        ItemJnlLine2: Record "Item Journal Line";
        ProdHdr: Record "Production Order";
    begin
        ProdHdr.Reset();
        ProdHdr.SetRange(ProdHdr.Status, ProdHdr.Status::Released);
        ProdHdr.SetRange("No.", Rec."Order No.");
        if ProdHdr.FindFirst() then
            if Not (ProdHdr."Source Type" = ProdHdr."Source Type"::Family) then
                exit;
        ItemJnlLine2.Reset();
        ItemJnlLine2.Setrange("Journal Template Name", Rec."Journal Template Name");
        ItemJnlLine2.Setrange("Journal Batch Name", Rec."Journal Batch Name");
        ItemJnlLine2.SetRange("Document No.", Rec."Document No.");
        ItemJnlLine2.SetAutoCalcFields("Output Type");
        ItemJnlLine2.SetRange("Output Type", 'RAW MAT');
        ItemJnlLine2.SetFilter(Quantity, '<>%1', 0);
        if ItemJnlLine2.FindSet() then
            repeat
                CalcCostPerc(ItemJnlLine2);
            until ItemJnlLine2.Next() = 0;
    end;

    procedure CalcCostPerc(var ItemJournalLine: Record "Item Journal Line")
    var
        // RoutingHdr: Record "Routing Header";
        ProdHdr: Record "Production Order";
        CostSheetLine: Record "Monthly Cost Sheet Line";
        CostSheetLine2: Record "Monthly Cost Sheet Line";
        Fam: Record Family;
        WC: Record "Work Center";
        BOMComp: Record "Prod. Order Component";
        CostSheetLineComp: Record "Monthly Cost Sheet Line";
        CostSheetLineComp2: Record "Monthly Cost Sheet Line";
        ProdLine: Record "Prod. Order Line";
        totalRemainingQty: Decimal;
        IJLForTotalQty: Record "Item Journal Line";
        totalQuantity: Decimal;
        prevItem: Code[20];
    begin
        MfgSetup.Get();
        if not MfgSetup."POC Cost Calculation" then
            exit;
        //Tecsa VK 24092024
        if WC.Get(ItemJournalLine."No.") then;
        ProdHdr.Reset();
        ProdHdr.SetRange(ProdHdr.Status, ProdHdr.Status::Released);
        ProdHdr.SetRange("No.", ItemJournalLine."Order No.");
        if ProdHdr.FindFirst() then begin
            if ProdHdr."POC Prod. Journal" then
                CalcCostPercWC(ItemJournalLine)
            else begin

                if Not (ProdHdr."Source Type" = ProdHdr."Source Type"::Family) then
                    exit;
                Fam.Reset();
                Fam.SetRange("No.", ProdHdr."Source No.");
                if Fam.FindFirst() then begin
                    ItemJournalLine."Structure Code" := Fam."Structure Code";
                    ItemJournalLine.Modify();
                end;
                //Tecsa VK 24092024
                if (ItemJournalLine."Entry Type" = ItemJournalLine."Entry Type"::Consumption) and (ItemJournalLine.Quantity = 0) then
                    exit;
                if (ItemJournalLine."Entry Type" = ItemJournalLine."Entry Type"::Output) and (ItemJournalLine."Output Quantity" = 0) then
                    exit;
                // if RoutingHdr.Get(ItemJournalLine."Routing No.") then;
                //Tecsa VK 24092024
                /*
                if WC.Get(ItemJournalLine."No.") then;
                ProdHdr.Reset();
                ProdHdr.SetRange(ProdHdr.Status, ProdHdr.Status::Released);
                ProdHdr.SetRange("No.", ItemJournalLine."Order No.");
                if ProdHdr.FindFirst() then;
                if Not (ProdHdr."Source Type" = ProdHdr."Source Type"::Family) then
                    exit;  
            Fam.Reset();
            Fam.SetRange("No.", ProdHdr."Source No.");
            if Fam.FindFirst() then
                ItemJournalLine."Structure Code" := Fam."Structure Code";
        */
                //TMMY / AYAN / Checking monthly costsheet line has item with prod line item and bomcom item
                Clear(totalRemainingQty);
                ProdLine.Reset();
                ProdLine.SetRange(Status, ProdLine.Status::Released);
                ProdLine.SetRange("Prod. Order No.", ProdHdr."No.");
                if ProdLine.FindSet() then
                    repeat
                        CostSheetLineComp2.Reset();
                        CostSheetLineComp2.SetRange("Document No.", Fam."Structure Code");
                        CostSheetLineComp2.SetRange(Month, Date2DMY(ProdHdr."Starting Date", 2));//WorkDate()
                        CostSheetLineComp2.SetRange(Year, Date2DMY(ProdHdr."Starting Date", 3));//WorkDate()
                                                                                                //checkig item no filter to find if costsheet line have the same item as ProdLine item
                        CostSheetLineComp2.SetRange("Item No.", ProdLine."Item No.");
                        if Not CostSheetLineComp2.FindFirst() then
                            Error('Item no. %1 not found in Monthly Costsheet Line', ProdLine."Item No.");
                        //Tecsa VK 30012025
                        // totalRemainingQty += ProdLine."Remaining Quantity";
                        totalRemainingQty += ProdLine."Remaining Qty. (Base)";//TMY / AYAN / 160625 / added reamining qty. base for UOM calculation
                                                                              //Tecsa VK 30012025
                    until ProdLine.Next() = 0;

                BOMComp.Reset();
                BOMComp.SetRange(Status, BOMComp.Status::Released);
                BOMComp.SetRange("Prod. Order No.", ProdLine."Prod. Order No.");
                if BOMComp.FindSet() then
                    repeat
                        //i have prod and bom line all
                        CostSheetLineComp2.Reset();
                        CostSheetLineComp2.SetRange("Document No.", Fam."Structure Code");
                        CostSheetLineComp2.SetRange(Month, Date2DMY(ProdHdr."Starting Date", 2)); //WorkDate()
                        CostSheetLineComp2.SetRange(Year, Date2DMY(ProdHdr."Starting Date", 3)); //WorkDate()

                        //checkig item no filter to find if costsheet line have the same item as BOMComp item
                        CostSheetLineComp2.SetRange("Item No.", BOMComp."Item No.");
                        if Not CostSheetLineComp2.FindFirst() then
                            Error('Item no. %1 not found in Monthly Costsheet Line', BOMComp."Item No.");

                    until BOMComp.Next() = 0;


                ItemJournalLine.CalcFields("Output Type");
                if not (ItemJournalLine."Output Type" = 'RESIDUE') then begin
                    //RoutingHdr.TestField("Quantity per Hour");
                    //  ItemJournalLine."Total Hours" := ProdHdr.Quantity / RoutingHdr."Quantity per Hour";
                    //Wrok Center 
                    //getting totalQty


                    if (ItemJournalLine.Type = ItemJournalLine.Type::"Work Center") and (Wc."Cost Driver" = WC."Cost Driver"::Time) and (ItemJournalLine."No." <> '') and (Wc."Cost Method" = Wc."Cost Method"::Labour) then begin
                        WC.TestField("Production Quantity");
                        WC.Testfield("No. of Labour");

                        // ItemJournalLine."Total Hours" := (ProdHdr.Quantity / WC."Production Quantity") * WC."No. of Labour";
                        //using remaining
                        ItemJournalLine."Total Hours" := (totalRemainingQty / WC."Production Quantity") * WC."No. of Labour";
                        ItemJournalLine."Unit Cost" := ItemJournalLine."Unit Amount";
                    end;
                    if (ItemJournalLine.Type = ItemJournalLine.Type::"Work Center") and (Wc."Cost Driver" = WC."Cost Driver"::Time) and (ItemJournalLine."No." <> '') and (Wc."Cost Method" = Wc."Cost Method"::Machine) then begin
                        WC.TestField("Production Quantity");
                        WC.Testfield("No. of Machine");
                        // ItemJournalLine."Total Hours" := (ProdHdr.Quantity / WC."Production Quantity") * WC."No. of Machine";
                        //using remaing
                        ItemJournalLine."Total Hours" := (totalRemainingQty / WC."Production Quantity") * WC."No. of Machine";
                        ItemJournalLine."Unit Cost" := ItemJournalLine."Unit Amount";
                    end;
                end;
                if ItemJournalLine."Entry Type" = ItemJournalLine."Entry Type"::Consumption then begin

                    //Compare Monthly Cost Sheet and BOM Component
                    BOMComp.Reset();
                    BOMComp.SetRange(Status, BOMComp.Status::Released);
                    BOMComp.SetRange("Prod. Order No.", ProdHdr."No.");
                    if BOMComp.FindSet() then
                        repeat
                            CostSheetLineComp.Reset();
                            CostSheetLineComp.SetRange(CostSheetLineComp."Item No.", BOMComp."Item No.");
                            if not CostSheetLineComp.FindFirst() then
                                Error('Item No : %1 is not matching with Structure Code: %2 , please fix before proceed!!!', BOMComp."Item No.", ProdHdr."Source No.");
                        until BOMComp.Next() = 0;
                    //end
                    CostSheetLine2.Reset();
                    CostSheetLine2.SetRange("Document No.", Fam."Structure Code");
                    CostSheetLine2.SetRange("Output Type", 'RAW MAT');
                    CostSheetLine2.SetRange("Item No.", ItemJournalLine."Item No.");
                    CostSheetLine2.SetRange(Month, Date2DMY(ProdHdr."Starting Date", 2)); //WorkDate()
                    CostSheetLine2.SetRange(Year, Date2DMY(ProdHdr."Starting Date", 3));//WorkDate()
                    if CostSheetLine2.Findfirst() then
                        CostSheetLine2.TestField("Yield %");
                    CostSheetLine.Reset();
                    CostSheetLine.SetRange("Document No.", Fam."Structure Code");
                    CostSheetLine.SetRange("Item No.", ItemJournalLine."Source No.");
                    CostSheetLine.SetRange(Month, Date2DMY(ProdHdr."Starting Date", 2));//WorkDate()
                    CostSheetLine.SetRange(Year, Date2DMY(ProdHdr."Starting Date", 3)); //WorkDate()
                    if CostSheetLine.FindSet() then begin
                        ItemJournalLine."Calc Perc" := (CostSheetLine."Calculated Cost");
                        ItemJournalLine."Total Hours" := 0;
                        // ItemJournalLine.Amount := Round((ItemJournalLine.Quantity * ItemJournalLine."Std. Unit Cost" * ItemJournalLine."Calc Perc"), 0.01);
                        //TMY/Ashik/30042024/ Updated Formula= Consumtion qty*STD COST*calc% = Amount.insted Consumtion QTY we used Production Order header qty 
                        //Tecsa VK 30012025
                        // ItemJournalLine.Amount := (ProdHdr.Quantity * ItemJournalLine."Std. Unit Cost" * ItemJournalLine."Calc Perc" * CostSheetLine2."Yield %");
                        ItemJournalLine.Amount := (totalRemainingQty * ItemJournalLine."Std. Unit Cost" * ItemJournalLine."Calc Perc" * CostSheetLine2."Yield %");
                        //Tecsa VK 30012025
                        ItemJournalLine.Validate(Amount);
                    end;
                end else
                    if (ItemJournalLine."Entry Type" = ItemJournalLine."Entry Type"::Output) and (Wc."Cost Driver" = WC."Cost Driver"::Time) then begin
                        CostSheetLine.Reset();
                        CostSheetLine.SetRange("Document No.", Fam."Structure Code");
                        CostSheetLine.SetRange("Item No.", ItemJournalLine."Source No.");
                        CostSheetLine.SetRange(Month, Date2DMY(ProdHdr."Starting Date", 2));//WorkDate()
                        CostSheetLine.SetRange(Year, Date2DMY(ProdHdr."Starting Date", 3)); //WorkDate()
                        if CostSheetLine.FindSet() then begin
                            ItemJournalLine."Calc Perc" := CostSheetLine."Calculated Cost";
                            ItemJournalLine.Amount := (ItemJournalLine."Total Hours" * ItemJournalLine."Std. Unit Cost" * ItemJournalLine."Calc Perc");
                            ItemJournalLine.Validate(Amount);
                            ItemJournalLine."Unit Amount" := (ItemJournalLine.Amount / ItemJournalLine."Quantity (Base)");
                            ItemJournalLine.Validate("Unit Amount");
                            ItemJournalLine."Unit Cost" := ItemJournalLine."Unit Amount";

                            ItemJournalLine."POC Calc Amount" := (ItemJournalLine."Total Hours" * ItemJournalLine."Std. Unit Cost" * ItemJournalLine."Calc Perc");
                        end;
                    end;
                if (ItemJournalLine."Entry Type" = ItemJournalLine."Entry Type"::Output) and (Wc."Cost Driver" = WC."Cost Driver"::Units) then begin
                    CostSheetLine.Reset();
                    CostSheetLine.SetRange("Document No.", Fam."Structure Code");
                    CostSheetLine.SetRange("Item No.", ItemJournalLine."Source No.");
                    CostSheetLine.SetRange(Month, Date2DMY(ProdHdr."Starting Date", 2));//WorkDate()
                    CostSheetLine.SetRange(Year, Date2DMY(ProdHdr."Starting Date", 3));//WorkDate()
                    if CostSheetLine.FindSet() then begin
                        ItemJournalLine."Calc Perc" := CostSheetLine."Calculated Cost" / CostSheetLine."Yield %";

                        //newly added by Amit Sir
                        // ItemJournalLine."Calc Perc" := CostSheetLine."Calculated Cost";
                        ItemJournalLine.Amount := (ItemJournalLine."Quantity (base)" * ItemJournalLine."Std. Unit Cost" * ItemJournalLine."Calc Perc");
                        ItemJournalLine.Validate(Amount);
                        ItemJournalLine."Unit Amount" := (ItemJournalLine.Amount / ItemJournalLine."Quantity (base)");
                        ItemJournalLine.Validate("Unit Amount");
                        ItemJournalLine."Unit Cost" := ItemJournalLine."Unit Amount";

                        ItemJournalLine."POC Calc Amount" := (ItemJournalLine.Quantity * ItemJournalLine."Std. Unit Cost" * ItemJournalLine."Calc Perc");

                    end
                end;
                if (ItemJournalLine."Output Type" = 'RESIDUE') then begin
                    ItemJournalLine.Amount := (ItemJournalLine."Output Quantity (Base)" * ItemJournalLine."Std. Unit Cost");
                    ItemJournalLine."Unit Amount" := ItemJournalLine."Std. Unit Cost";
                    ItemJournalLine."Unit Cost" := ItemJournalLine."Std. Unit Cost";
                end;

                /*  if (ItemJournalLine."Entry Type" = ItemJournalLine."Entry Type"::Output) and (ItemJournalLine."Unit Cost Calculation" = ItemJournalLine."Unit Cost Calculation"::Time) then begin
                     ItemJournalLine."Std. Unit Cost" := ItemJournalLine."Unit Cost";
                     ItemJournalLine.Amount := ItemJournalLine."Total Hours" * ItemJournalLine."Std. Unit Cost" * ItemJournalLine."Calc Perc";// Modified
                     ItemJournalLine.Validate(Amount);
                 end; */
                //ItemJournalLine.Amount := ItemJournalLine."Total Hours" * ItemJournalLine."Unit Cost"; Modified

                // RAW MAT Consumption type calc 
                // ItemJournalLine.Amount := Total Consumption Qty(Total Output) * Unit Amount or Unit Cost * Cost Perc
                //For Overhead calc for Output (FINISHED GOOD)
                //if Work center type item UOM = UNIT then 
                // ItemJournalLine.Amount := Unit Amount or Unit Cost * OutPut Quantity * Cost %
                //if Work center type item UOM = Hour then SKIP
                //Unit amount Validation 
                ItemJournalLine.Modify();
                // ItemJournalLine2.get(ItemJournalLine."Journal Template Name", ItemJournalLine."Journal Batch Name", ItemJournalLine."Line No.");
                // ItemJournalLine2 := ItemJournalLine;
                // ItemJournalLine2.copy(ItemJournalLine);

            end;
        end;

    end;

    procedure CalcCostPercWC(var ItemJournalLine: Record "Item Journal Line")
    var
        // RoutingHdr: Record "Routing Header";
        ProdHdr: Record "Production Order";
        CostSheetLine: Record "Monthly Cost Sheet Line";
        CostSheetLine2: Record "Monthly Cost Sheet Line";
        Fam: Record Family;
        WC: Record "Work Center";
        BOMComp: Record "Prod. Order Component";
        CostSheetLineComp: Record "Monthly Cost Sheet Line";
        CostSheetLineComp2: Record "Monthly Cost Sheet Line";
        ProdLine: Record "Prod. Order Line";
        totalRemainingQty: Decimal;
        IJLForTotalQty: Record "Item Journal Line";
        totalQuantity: Decimal;
        prevItem: Code[20];
        IUOM: Record "Item Unit of Measure";
    begin
        MfgSetup.Get();
        if not MfgSetup."POC Cost Calculation" then
            exit;
        //Tecsa VK 24092024
        if WC.Get(ItemJournalLine."No.") then;
        ProdHdr.Reset();
        ProdHdr.SetRange(ProdHdr.Status, ProdHdr.Status::Released);
        ProdHdr.SetRange("No.", ItemJournalLine."Order No.");
        if ProdHdr.FindFirst() then;
        if Not (ProdHdr."Source Type" = ProdHdr."Source Type"::Family) then
            exit;
        //Tecsa VK 24092024
        if (ItemJournalLine."Entry Type" = ItemJournalLine."Entry Type"::Consumption) and (ItemJournalLine.Quantity = 0) then
            exit;
        if (ItemJournalLine."Entry Type" = ItemJournalLine."Entry Type"::Output) and (ItemJournalLine."Output Quantity" = 0) then
            exit;

        //TMMY / AYAN / Checking monthly costsheet line has item with prod line item and bomcom item
        Clear(totalRemainingQty);
        ProdLine.Reset();
        ProdLine.SetRange(Status, ProdLine.Status::Released);
        ProdLine.SetRange("Prod. Order No.", ProdHdr."No.");
        if ProdLine.FindSet() then begin
            repeat
                totalRemainingQty += ProdLine."Remaining Qty. (Base)";
            until ProdLine.Next() = 0;
        end;



        ItemJournalLine.CalcFields("Output Type");
        if not (ItemJournalLine."Output Type" = 'RESIDUE') then begin


            if (ItemJournalLine.Type = ItemJournalLine.Type::"Work Center") and (Wc."Cost Driver" = WC."Cost Driver"::Time) and (ItemJournalLine."No." <> '') and (Wc."Cost Method" = Wc."Cost Method"::Labour) then begin
                WC.TestField("Production Quantity");
                WC.Testfield("No. of Labour");
                ItemJournalLine."Total Hours" := (totalRemainingQty / WC."Production Quantity") * WC."No. of Labour";
                ItemJournalLine."Unit Cost" := ItemJournalLine."Unit Amount";
            end;
            if (ItemJournalLine.Type = ItemJournalLine.Type::"Work Center") and (Wc."Cost Driver" = WC."Cost Driver"::Time) and (ItemJournalLine."No." <> '') and (Wc."Cost Method" = Wc."Cost Method"::Machine) then begin
                WC.TestField("Production Quantity");
                WC.Testfield("No. of Machine");
                // ItemJournalLine."Total Hours" := (ProdHdr.Quantity / WC."Production Quantity") * WC."No. of Machine";
                //using remaing
                ItemJournalLine."Total Hours" := (totalRemainingQty / WC."Production Quantity") * WC."No. of Machine";
                ItemJournalLine."Unit Cost" := ItemJournalLine."Unit Amount";
            end;
        end;

        if (ItemJournalLine."Entry Type" = ItemJournalLine."Entry Type"::Output) and (Wc."Cost Driver" = WC."Cost Driver"::Time) then begin

            ItemJournalLine.Amount := (ItemJournalLine."Total Hours" * ItemJournalLine."Std. Unit Cost");
            ItemJournalLine.Validate(Amount);
            ItemJournalLine."Unit Amount" := (ItemJournalLine.Amount / ItemJournalLine."Quantity (Base)");
            ItemJournalLine.Validate("Unit Amount");
            ItemJournalLine."Unit Cost" := ItemJournalLine."Unit Amount";

            ItemJournalLine."POC Calc Amount" := (ItemJournalLine."Total Hours" * ItemJournalLine."Std. Unit Cost");

        end;
        if (ItemJournalLine."Entry Type" = ItemJournalLine."Entry Type"::Output) and (Wc."Cost Driver" = WC."Cost Driver"::Units) then begin
            //newly added by Amit Sir
            Fam.Reset();
            Fam.SetRange("No.", ProdHdr."Source No.");
            if Fam.FindFirst() then begin
                IUOM.Reset();
                IUOM.SetRange("Item No.", ItemJournalLine."Item No.");
                IUOM.SetRange(Code, Fam."POC Reporting UOM");
                if IUOM.FindFirst() then begin
                    If ItemJournalLine."Unit of Measure Code" <> Fam."POC Reporting UOM" then begin
                        ItemJournalLine.Amount := ((ItemJournalLine."Quantity (Base)" / IUOM."Qty. per Unit of Measure") * ItemJournalLine."Std. Unit Cost");
                        ItemJournalLine.Validate(Amount);
                        ItemJournalLine."Unit Amount" := (ItemJournalLine.Amount / ItemJournalLine."Quantity (Base)");
                        ItemJournalLine.Validate("Unit Amount");
                        ItemJournalLine."Unit Cost" := ItemJournalLine."Unit Amount";
                        ItemJournalLine."POC Calc Amount" := (ItemJournalLine.Quantity * ItemJournalLine."Std. Unit Cost");
                    end else begin
                        ItemJournalLine.Amount := (ItemJournalLine."Quantity" * ItemJournalLine."Std. Unit Cost");
                        ItemJournalLine.Validate(Amount);
                        ItemJournalLine."Unit Amount" := (ItemJournalLine.Amount / ItemJournalLine."Quantity (Base)");
                        ItemJournalLine.Validate("Unit Amount");
                        ItemJournalLine."Unit Cost" := ItemJournalLine."Unit Amount";

                        ItemJournalLine."POC Calc Amount" := (ItemJournalLine.Quantity * ItemJournalLine."Std. Unit Cost");
                    end;
                end;

            end;

        end;
        ItemJournalLine.Modify();

    end;

    procedure DeleteResidueEntry(Rec: Record "Item Journal Line")
    var
        RLE: Record "Residue Ledger Entry";
        ProdHdr: Record "Production Order";
    begin
        ProdHdr.Reset();
        ProdHdr.SetRange(ProdHdr.Status, ProdHdr.Status::Released);
        ProdHdr.SetRange("No.", Rec."Order No.");
        if ProdHdr.FindFirst() then
            if Not (ProdHdr."Source Type" = ProdHdr."Source Type"::Family) then
                exit;
        RLE.Reset();
        RLE.SetRange("Journal Template Name", Rec."Journal Template Name");
        RLE.SetRange("Journal Batch Name", Rec."Journal Batch Name");
        RLE.SetRange("Document No.", Rec."Document No.");
        RLE.SetRange(Status, RLE.Status::Open);// Tecsa-VK 07092024
        RLE.SetRange("Journal Created", false); // Tecsa-VK 07092024
        if RLE.FindSet() then
            RLE.DeleteAll();
    end;
    ///Create Consumpition Journal
    procedure CreateConsumpJnl(ResLedgEntry2: Record "Residue Ledger Entry")
    var
        ItemJnlLineJnl: Record "Item Journal Line";
        ItemJnlCheck: Record "Item Journal Line";
        ItemTrackingCode: Code[20];
        ReservationEntry: Record "Reservation Entry";
        ItemTrackingSetup: Record "Item Tracking Setup";
        ResLedgEntry3: Record "Residue Ledger Entry";
        ItemNo: Code[20];
    begin
        ItemJnlCheck.Reset();
        ItemJnlCheck.SetRange("Document No.", ResLedgEntry2."Document No.");
        //ItemJnlCheck.SetRange("Item No.", ResLedgEntry2."Item No.");
        ItemJnlCheck.SetRange("Source No.", ResLedgEntry2."Item No.");
        ItemJnlCheck.SetRange("Order Line No.", ResLedgEntry2."Order Line No.");
        if ItemJnlCheck.FindFirst() then exit;
        MfgSetup.Get();
        MfgSetup.TestField("Residue Cons. Jnl. Template");
        MfgSetup.TestField("Residue Cons. Jnl. Batch");
        ItemJnlLineJnl.Init();
        ItemJnlLineJnl."Journal Template Name" := MfgSetup."Residue Cons. Jnl. Template";
        ItemJnlLineJnl."Journal Batch Name" := MfgSetup."Residue Cons. Jnl. Batch";
        //ItemJnlLineJnl.SetUpNewLine(LastItemJnlLine);
        ItemJnlLineJnl."Line No." := NextConsumpJnlLineNo + 1000;
        ItemJnlLineJnl.Validate("Entry Type", ItemJnlLineJnl."Entry Type"::Consumption);
        ItemJnlLineJnl.Validate("Order Type", ItemJnlLineJnl."Order Type"::Production);
        ItemJnlLineJnl.Validate("Order No.", ResLedgEntry2."Document No.");
        ItemJnlLineJnl.Validate("Source No.", ResLedgEntry2."Item No.");
        ItemJnlLineJnl.Validate("Posting Date", ResLedgEntry2."Posting Date");
        ItemJnlLineJnl.Validate("Item No.", ResLedgEntry2."Item No.");
        // ItemJnlLineJnl.Validate("Unit of Measure Code", ResLedgEntry2."Unit of Measure Code");
        ItemJnlLineJnl.Validate("Unit of Measure Code", ResLedgEntry2."Unit of Measure Code");
        ItemJnlLineJnl.Description := ResLedgEntry2.Description;

        // ItemJnlLineJnl.validate(Quantity, Abs(ResLedgEntry2."Output Quantity"));
        ItemJnlLineJnl.validate(Quantity, ResLedgEntry2."Output Quantity");//TMY / AYAN / setting amount positive

        // ValidateItemJnlLineQuantity(QtyToPost, QtyToPost < OriginalQtyToPost);
        // ItemJnlLineJnl."Variant Code" := "Prod. Order Component"."Variant Code";
        ItemJnlLineJnl.Validate("Location Code", ResLedgEntry2."Location Code");
        ItemJnlLineJnl.Validate("Order Line No.", ResLedgEntry2."Order Line No.");

        // ItemJnlLineJnl.Validate(Amount, ResLedgEntry2.Amount);
        ItemJnlLineJnl.Validate(Amount, ResLedgEntry2.Amount);//TMY / AYAN / setting amount positive

        ItemJnlLineJnl."Residue Adj Entry Created" := true; // Tecsa-VK 07092024
        ItemJnlLineJnl."Residue Adj Line No." := ResLedgEntry2."Line No."; // Tecsa-VK 20092024
        // ItemJnlLineJnl.Validate("Prod. Order Comp. Line No.", ResLedgEntry2."Line No.");
        if ItemJnlLineJnl.Insert() then begin
            // CreateResvEntryForConsmpJournal(ItemJnlLineJnl);
            ResLedgEntry3.Reset();
            ResLedgEntry3.SetRange("Document No.", ResLedgEntry2."Document No.");
            ResLedgEntry3.SetRange("Source No.", ResLedgEntry2."Source No.");
            ResLedgEntry3.SetFilter(Status, '%1', ResLedgEntry3.Status::Open);
            if ResLedgEntry3.FindFirst() then begin
                ResLedgEntry3."Journal Created" := true;
                ResLedgEntry3.Status := ResLedgEntry3.Status::"Consumption Created";
                ResLedgEntry3.Modify();
            end;
        end;
    end;
    // Function for Creating Reservation Line for Adjustment Consumption Journal
    procedure CreateResvEntryForConsmpJournal(var ItemJnlLineJnl: Record "Item Journal Line"; var pAssignedLot: Text)
    var
        ItemLedgerEntry: Record "Item Ledger Entry";
        ItemLedEntry2: Record "Item Ledger Entry";
        WarehouseEntry: record "Warehouse Entry";
        WarehouseEntryQtyCalc: record "Warehouse Entry";
        Qty, LotQty : Decimal;
        AssignedLot: Text;
        LotNo: Code[50];
    begin
        // Tecsa-VK 07092024
        //Find Lot No from Item Ledger Entry
        Clear(LotQty);
        Clear(AssignedLot);
        Qty := Abs(ItemJnlLineJnl.Quantity);
        ItemLedgerEntry.Reset();
        ItemLedgerEntry.SetRange("Document No.", ItemJnlLineJnl."Document No.");
        ItemLedgerEntry.SetRange("Source No.", ItemJnlLineJnl."Source No.");
        ItemLedgerEntry.SetRange("Item No.", ItemJnlLineJnl."Item No.");
        ItemLedgerEntry.SetRange("Entry Type", ItemLedgerEntry."Entry Type"::Consumption);
        ItemLedgerEntry.SetFilter("Lot No.", '<>%1', '');
        ItemLedgerEntry.SetRange("Residue Adj Entry", false);
        if ItemLedgerEntry.FindSet() then
            repeat
                ItemLedEntry2.Reset();
                ItemLedEntry2.SetRange("Item No.", ItemLedgerEntry."Item No.");
                ItemLedEntry2.SetRange(Positive, true);
                ItemLedEntry2.SetRange(Open, true);
                ItemLedEntry2.SetRange("Lot No.", ItemLedgerEntry."Lot No.");
                if ItemLedEntry2.FindSet() then begin
                    ItemLedEntry2.CalcSums("Remaining Quantity");
                    if ItemLedEntry2."Remaining Quantity" > 0 then begin
                        if ItemLedEntry2."Remaining Quantity" >= Qty then
                            LotQty := Qty;
                        if ItemLedEntry2."Remaining Quantity" < Qty then
                            LotQty := ItemLedEntry2."Remaining Quantity";

                        if AssignedLot = '' then
                            AssignedLot := '<>' + ItemLedEntry2."Lot No."
                        else
                            AssignedLot := '|<>' + ItemLedEntry2."Lot No.";
                        InsertReservationEntry(ItemJnlLineJnl, ItemLedEntry2."Lot No.", LotQty);
                        Qty := Qty - LotQty;
                    end;
                end;
            until (ItemLedgerEntry.Next() = 0) Or (Qty = 0);
        if Qty > 0 then begin
            if ItemJnlLineJnl."Bin Code" = '' then begin
                ItemLedgerEntry.Reset();
                ItemLedgerEntry.SetRange("Item No.", ItemJnlLineJnl."Item No.");
                ItemLedgerEntry.SetRange(Positive, true);
                ItemLedgerEntry.SetRange(Open, true);
                if AssignedLot <> '' then
                    ItemLedgerEntry.SetFilter("Lot No.", '%1', AssignedLot);
                if ItemLedgerEntry.FindSet() then
                    repeat
                        ItemLedgerEntry.CalcSums("Remaining Quantity");
                        if ItemLedgerEntry."Remaining Quantity" > 0 then begin
                            if ItemLedgerEntry."Remaining Quantity" >= Qty then
                                LotQty := Qty;
                            if ItemLedgerEntry."Remaining Quantity" < Qty then
                                LotQty := ItemLedgerEntry."Remaining Quantity";
                            InsertReservationEntry(ItemJnlLineJnl, ItemLedgerEntry."Lot No.", LotQty);
                            Qty := Qty - LotQty;
                        end;
                    until (ItemLedgerEntry.Next() = 0) Or (Qty = 0);
            end else begin
                LotNo := '';
                WarehouseEntry.Reset();
                WarehouseEntry.SetCurrentKey("Location Code", "Item No.", "Variant Code", "Zone Code", "Bin Code", "Lot No.");
                WarehouseEntry.SetRange("Item No.", ItemJnlLineJnl."Item No.");
                WarehouseEntry.SetRange("Bin Code", ItemJnlLineJnl."Bin Code");
                WarehouseEntry.SetRange("Location Code", ItemJnlLineJnl."Location Code");
                // if pAssignedLot <> '' then
                //     WarehouseEntry.SetFilter("Lot No.", '%1', pAssignedLot);
                if WarehouseEntry.FindSet() then
                    repeat
                        if (LotNo = '') or (LotNo <> WarehouseEntry."Lot No.") then begin
                            if StrPos(pAssignedLot, WarehouseEntry."Lot No.") = 0 then begin
                                WarehouseEntryQtyCalc.Reset();
                                WarehouseEntryQtyCalc.SetRange("Item No.", WarehouseEntry."Item No.");
                                WarehouseEntryQtyCalc.SetRange("Bin Code", WarehouseEntry."Bin Code");
                                WarehouseEntryQtyCalc.SetRange("Location Code", WarehouseEntry."Location Code");
                                WarehouseEntryQtyCalc.SetFilter("Lot No.", '%1', WarehouseEntry."Lot No.");
                                if WarehouseEntryQtyCalc.FindSet() then begin
                                    WarehouseEntryQtyCalc.CalcSums(Quantity);
                                end;
                                if WarehouseEntryQtyCalc."Quantity" > 0 then begin
                                    if WarehouseEntryQtyCalc."Quantity" >= Qty then
                                        LotQty := Qty;
                                    if WarehouseEntryQtyCalc."Quantity" < Qty then begin
                                        LotQty := WarehouseEntryQtyCalc."Quantity";
                                        if pAssignedLot = '' then
                                            pAssignedLot := WarehouseEntryQtyCalc."Lot No."
                                        else
                                            pAssignedLot := ',' + WarehouseEntryQtyCalc."Lot No.";
                                    end;
                                    InsertReservationEntry(ItemJnlLineJnl, WarehouseEntryQtyCalc."Lot No.", LotQty);
                                    Qty := Qty - LotQty;
                                end;
                            end;
                        end;
                        LotNo := WarehouseEntry."Lot No.";
                    until (WarehouseEntry.Next() = 0) Or (Qty = 0);
            end;
        end;
        // Tecsa-VK 07092024
    end;

    procedure InsertReservationEntry(var ItemJnlLineJnl: Record "Item Journal Line"; pLotNo: Code[50]; pQty: Decimal)
    var
        ReservationEntry: Record "Reservation Entry";
        ItemUOM: Record "Item Unit of Measure";
        EntryNo: Integer;
    begin
        // Initialize the Reservation Entry record for item tracking
        if ReservationEntry.FindLast() then
            EntryNo := ReservationEntry."Entry No." + 1
        else
            EntryNo := 1;

        ReservationEntry.Reset();
        ReservationEntry.Init();
        ReservationEntry."Entry No." := EntryNo + 1;
        ReservationEntry.Validate("Item No.", ItemJnlLineJnl."Item No.");
        ReservationEntry.Validate("Location Code", ItemJnlLineJnl."Location Code");
        ReservationEntry.Validate("Source ID", 'CONSUMP');
        ReservationEntry.Validate("Source Ref. No.", ItemJnlLineJnl."Line No.");
        ReservationEntry.Validate(Positive, false);
        ReservationEntry.Validate("Source Type", 83);
        ReservationEntry.Validate("Source Subtype", 5);
        ReservationEntry.Validate("Lot No.", pLotNo); //ItemLedgerEntry."Lot No."
        ReservationEntry."Item Tracking" := ReservationEntry."Item Tracking"::"Lot No.";
        ReservationEntry.Validate("Reservation Status", ReservationEntry."Reservation Status"::Prospect);
        ReservationEntry.Validate("Creation Date", WorkDate());
        ReservationEntry."Created By" := CopyStr(UserId, 1, 9);
        ReservationEntry.Validate("Quantity (Base)", -pQty); // -ItemJnlLineJnl."Quantity"
        ReservationEntry.Validate("Shipment Date", WorkDate());
        ItemUOM.Reset();
        ItemUOM.SetRange("Item No.", ItemJnlLineJnl."Item No.");
        ItemUOM.SetRange(Code, ItemJnlLineJnl."Unit of Measure Code");
        ReservationEntry.Validate(Quantity, -(pQty / ItemUOM."Qty. per Unit of Measure")); //ItemJnlLineJnl."Quantity"
        ReservationEntry.Validate("Source Batch Name", 'RESIDUE');
        ReservationEntry.Insert();
    end;

    procedure NextConsumpJnlLineNo(): Integer
    var
        ItemJnlLineJnl2: Record "Item Journal Line";
        LineNo: Integer;
    begin
        ItemJnlLineJnl2.Reset();
        ItemJnlLineJnl2.SetRange("Journal Template Name", MfgSetup."Residue Cons. Jnl. Template");
        ItemJnlLineJnl2.SetRange("Journal Batch Name", MfgSetup."Residue Cons. Jnl. Batch");
        if ItemJnlLineJnl2.FindLast() then
            LineNo := ItemJnlLineJnl2."Line No."
        else
            LineNo := 10000;
        exit(LineNo);
    end;

    procedure CreateAutoGeneralJournalFromResidueEntries(var ResidueEntry: Record "Value Entry")
    var
        GenJournalLine: Record "Gen. Journal Line";
        GenJournalTemplate: Record "Gen. Journal Template";
        GenJournalBatch: Record "Gen. Journal Batch";
        // GenJnlLineNo: Integer;
        ErrorMessage: Text;
        MfgSetup: Record "Manufacturing Setup";
        NoSeriesMgmt: Codeunit NoSeriesManagement;
        GenLedSetup: Record "General Ledger Setup";
    begin
        MfgSetup.Get();
        //TMY / AYAN / 281024 / Bug377 - Adding gen journal batch selection in gen led setup.
        GenLedSetup.get();
        MfgSetup.TestField("Residue Cr. Account");
        MfgSetup.TestField("Residue Dr. Account");
        //TMY / AYAN / 281024 / Bug377 - Adding gen journal batch selection in gen led setup.
        GenLedSetup.TestField("Residue Template Name");
        GenLedSetup.TestField("Residue Batch Name");
        if not GenJournalTemplate.Get(GenLedSetup."Residue Template Name") then
            Error('General Journal Template does not exist.');
        if not GenJournalBatch.Get(GenLedSetup."Residue Template Name", GenLedSetup."Residue Batch Name") then
            Error('General Journal Batch does not exist.');
        // if not GenJournalTemplate.Get('GENERAL') then
        //     Error('General Journal Template does not exist.');
        // if not GenJournalBatch.Get('GENERAL', 'DEFAULT') then
        //     Error('General Journal Batch does not exist.');
        // Loop through the selected Residue Ledger Entries
        if ResidueEntry.FindSet() then
            repeat
                GenJournalLine.Init();
                GenJournalLine."Journal Template Name" := GenJournalTemplate.Name;
                GenJournalLine."Journal Batch Name" := GenJournalBatch.Name;
                //Tecsa VK
                GenJournalLine."Line No." := GenJournalLine.GetNewLineNo(GenJournalTemplate.Name, GenJournalBatch.Name);//GenJnlLineNo; 

                //Tecsa VK
                // GenJournalLine."Document No." := GenJournalBatch."Posting No. Series";
                GenJournalLine."Document No." := NoSeriesMgmt.GetNextNo(GenJournalBatch."Posting No. Series", WorkDate(), true);

                // GenJournalLine.Validate("Document No.", GenJournalBatch."Posting No. Series");

                GenJournalLine.Validate("Account Type", GenJournalLine."Account Type"::"G/L Account"); // Example: G/L Account
                GenJournalLine.Validate("Account No.", MfgSetup."Residue Cr. Account"); // Map your field accordingly

                IF ResidueEntry."Output Type" = 'RESIDUE' then
                    GenJournalLine.Validate(Amount, ResidueEntry."Cost Amount (Expected)")
                ELSE
                    GenJournalLine.Validate(Amount, ResidueEntry."Cost Amount (Actual)");
                GenJournalLine.Validate("Posting Date", ResidueEntry."Posting Date");//WorkDate; // Example: Use the current work date
                // GenJournalLine."Document Type" := GenJournalLine."Document Type"::" "; // Adjust as necessary
                GenJournalLine.Validate("Bal. Account Type", GenJournalLine."Bal. Account Type"::"G/L Account");
                GenJournalLine.Validate("Bal. Account No.", MfgSetup."Residue Dr. Account");
                GenJournalLine.Description := ResidueEntry.Description;
                GenJournalLine.Validate("External Document No.", ResidueEntry."Document No.");
                GenJournalLine."Source No." := ResidueEntry."Source No.";
                //Tecsa VK
                GenJournalLine."Residue Value Entry No" := ResidueEntry."Entry No.";
                //Tecsa VK

                //TMY / AYAN / 301024 / BUG379-  General Journal Add Field Item No Source No
                GenJournalLine.Validate("Item No.", ResidueEntry."Item No.");
                if not GenJournalLine.Insert() then begin
                    ErrorMessage := StrSubstNo('Error inserting journal line for Residue Entry %1: %2', ResidueEntry."Entry No.", GetLastErrorText());
                    Error(ErrorMessage);
                end;
                // GenJnlLineNo += 10000;   //Tecsa VK

                ResidueEntry."Residue Gen. Jnl Created" := true;
                ResidueEntry.Modify();

            until ResidueEntry.Next() = 0;

        Message('General Journal lines created successfully.');
    end;

    procedure CreateGeneralJournalFromResidueEntries(var ResidueEntryRef: RecordRef)
    var
        GenJournalLine: Record "Gen. Journal Line";
        GenJournalTemplate: Record "Gen. Journal Template";
        GenJournalBatch: Record "Gen. Journal Batch";
        ResidueEntry: Record "Value Entry";
        GenJnlLineNo: Integer;
        ErrorMessage: Text;
        MfgSetup: Record "Manufacturing Setup";
    begin
        MfgSetup.Get();
        MfgSetup.TestField("Residue Cr. Account");
        MfgSetup.TestField("Residue Dr. Account");
        if not GenJournalTemplate.Get('GENERAL') then
            Error('General Journal Template does not exist.');
        if not GenJournalBatch.Get('GENERAL', 'DEFAULT') then
            Error('General Journal Batch does not exist.');

        // Ensure ResidueEntryRef is a Residue Ledger Entry table
        ResidueEntryRef.SetTable(ResidueEntry);

        // Loop through the selected Residue Ledger Entries
        if ResidueEntryRef.FindSet() then
            repeat
                ResidueEntryRef.SetTable(ResidueEntry);

                GenJournalLine.Init();
                GenJournalLine."Journal Template Name" := GenJournalTemplate.Name;
                GenJournalLine."Journal Batch Name" := GenJournalBatch.Name;
                GenJournalLine."Line No." := GenJnlLineNo;

                GenJournalLine."Account Type" := GenJournalLine."Account Type"::"G/L Account"; // Example: G/L Account
                GenJournalLine."Account No." := MfgSetup."Residue Cr. Account"; // Map your field accordingly
                GenJournalLine.Amount := ResidueEntry."Cost Amount (Actual)";
                GenJournalLine."Posting Date" := WorkDate; // Example: Use the current work date
                GenJournalLine."Document Type" := GenJournalLine."Document Type"::" "; // Adjust as necessary
                GenJournalLine."Bal. Account Type" := GenJournalLine."Bal. Account Type"::"G/L Account";
                GenJournalLine."Bal. Account No." := MfgSetup."Residue Dr. Account";
                GenJournalLine.Description := ResidueEntry.Description;
                if not GenJournalLine.Insert() then begin
                    ErrorMessage := StrSubstNo('Error inserting journal line for Residue Entry %1: %2', ResidueEntry."Entry No.", GetLastErrorText());
                    Error(ErrorMessage);
                end;

                GenJnlLineNo += 10000;

            until ResidueEntryRef.Next() = 0;

        Message('General Journal lines created successfully.');
    end;


    procedure CalculateAmtBasedOutputLine(template: Text; batch: Text; docno: Code[20])
    var
        ItemJnlLine: Record "Item Journal Line";
        ProdHdr: Record "Production Order";
        MonthlyCostSheetLine: Record "Monthly Cost Sheet Line";
        totalQty: Decimal;
        Previtem: Code[20];
        WC: Record "Work Center";
    begin
        Clear(totalQty);
        Clear(Previtem);
        ItemJnlLine.Reset();
        ItemJnlLine.SetRange("Journal Template Name", template);
        ItemJnlLine.SetRange("Journal Batch Name", batch);
        ItemJnlLine.SetRange("Document No.", docno);
        ItemJnlLine.SetRange("Entry Type", ItemJnlLine."Entry Type"::Output);
        ItemJnlLine.SetFilter(Quantity, '<>%1', 0);
        if ItemJnlLine.FindSet() then
            repeat
                if (Previtem = '') or (Previtem <> ItemJnlLine."Item No.") then
                    // totalQty += ItemJnlLine."Output Quantity";
                    totalQty += ItemJnlLine."Output Quantity (Base)"; //TMY / AYAN / 160625 / added base for UOM take care.

                Previtem := ItemJnlLine."Item No.";
                ProdHdr.Reset();
                ProdHdr.SetRange(ProdHdr.Status, ProdHdr.Status::Released);
                ProdHdr.SetRange("No.", ItemJnlLine."Order No.");
                IF ProdHdr.FindFirst() then begin
                    ProdHdr."Updated Qty" := totalQty;
                    ProdHdr.Modify();
                end;
                // CalcCostPerc(ItemJnlLine);
                if WC.Get(ItemJnlLine."No.") then;

                if (ItemJnlLine.Type = ItemJnlLine.Type::"Work Center") and (Wc."Cost Driver" = WC."Cost Driver"::Time) and (ItemJnlLine."No." <> '') and (Wc."Cost Method" = Wc."Cost Method"::Labour) then begin
                    WC.TestField("Production Quantity");
                    WC.Testfield("No. of Labour");
                    ItemJnlLine."Total Hours" := (totalQty / WC."Production Quantity") * WC."No. of Labour";
                    ItemJnlLine."Unit Cost" := ItemJnlLine."Unit Amount";
                end;
                if (ItemJnlLine.Type = ItemJnlLine.Type::"Work Center") and (Wc."Cost Driver" = WC."Cost Driver"::Time) and (ItemJnlLine."No." <> '') and (Wc."Cost Method" = Wc."Cost Method"::Machine) then begin
                    WC.TestField("Production Quantity");
                    WC.Testfield("No. of Machine");
                    ItemJnlLine."Total Hours" := (totalQty / WC."Production Quantity") * WC."No. of Machine";
                    ItemJnlLine."Unit Cost" := ItemJnlLine."Unit Amount";
                end;
                ItemJnlLine.Modify();
            until ItemJnlLine.Next() = 0;

        ItemJnlLine.Reset();
        ItemJnlLine.SetRange("Journal Template Name", template);
        ItemJnlLine.SetRange("Journal Batch Name", batch);
        ItemJnlLine.SetRange("Document No.", docno);
        ItemJnlLine.SetRange("Entry Type", ItemJnlLine."Entry Type"::Consumption);
        ItemJnlLine.SetFilter(Quantity, '<>%1', 0);
        if ItemJnlLine.FindSet() then begin
            ProdHdr.Reset();
            ProdHdr.SetRange(ProdHdr.Status, ProdHdr.Status::Released);
            ProdHdr.SetRange("No.", ItemJnlLine."Order No.");
            IF ProdHdr.FindFirst() then;
            repeat
                MonthlyCostSheetLine.Reset();
                MonthlyCostSheetLine.SetRange("Document No.", ItemJnlLine."Structure Code");
                MonthlyCostSheetLine.SetRange("Item No.", ItemJnlLine."Item No.");
                MonthlyCostSheetLine.SetRange(Month, Date2DMY(ProdHdr."Starting Date", 2)); //WorkDate()
                MonthlyCostSheetLine.SetRange(Year, Date2DMY(ProdHdr."Starting Date", 3));
                IF MonthlyCostSheetLine.FindFirst() then begin
                    ItemJnlLine.Amount := (totalQty * ItemJnlLine."Std. Unit Cost" * ItemJnlLine."Calc Perc" * MonthlyCostSheetLine."Yield %");
                    ItemJnlLine.Validate(Amount);
                    ItemJnlLine.Modify();

                end;
            until ItemJnlLine.Next() = 0;
        end;
        ;
    end;

    var
        MfgSetup: Record "Manufacturing Setup";
        CostHandled: Boolean;
        // ItemJournalLine2: Record "Item Journal Line";
        ConsumpJnl: Page "Consumption Journal";
}