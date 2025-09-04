pageextension 52013 "Production Journal Ext" extends "Production Journal"
{
    layout
    {
        addafter("Item No.")
        {
            //TMY / AYAN / Added output type in Production Jnl
            field("Output Type"; Rec."Output Type")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the value of the Output Type field.', Comment = '%';
            }
        }
        addafter("Unit of Measure Code")
        {
            field("Calc Perc"; Rec."Calc Perc")
            {
                ApplicationArea = All;
                Caption = 'Calculated Percentage';
            }
        }
        addafter(Quantity)
        {
            field("POC_Cons Qty"; Rec."POC_Cons Qty")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the value of the POC_Cons Qty field.', Comment = '%';
                trigger OnValidate()
                var
                    ItemJnlLine: Record "Item Journal Line";
                    ProdHdr: Record "Production Order";
                    MonthlyCostSheetLine: Record "Monthly Cost Sheet Line";
                    totalQty: Decimal;
                    Previtem: Code[20];
                begin
                    clear(gTempAmount);
                    gTempAmount := rec.Amount;
                    if rec."POC_Cons Qty" <> 0 then begin
                        rec.Validate(Quantity, rec."POC_Cons Qty");
                        rec.Modify();

                        rec."Unit Amount" := gTempAmount / rec.Quantity;
                        rec."Unit Cost" := gTempAmount / rec.Quantity;
                        rec.Amount := gTempAmount;
                    end else begin
                        rec.Validate(Quantity, rec."POC_Cons Qty");
                        rec.Modify();

                        rec."Unit Amount" := 0;
                        rec."Unit Cost" := 0;
                        rec.Amount := 0;
                    end;



                    CurrPage.SaveRecord();
                    CurrPage.Update();
                    rec.Modify();
                end;
            }
        }

        modify(Quantity)
        {
            Editable = false;

            trigger OnAfterValidate()
            var
                ItemJnlLine: Record "Item Journal Line";
                ProdHdr: Record "Production Order";
                MonthlyCostSheetLine: Record "Monthly Cost Sheet Line";
                totalQty: Decimal;
                Previtem: Code[20];
            begin
                // rec.Modify();
                /*  Rec.CalcFields("Output Type");
                 if (Rec."Output Type" = 'RESIDUE') and (Rec."Calc Perc" <> 0) and
                  (Rec.Quantity <> xRec.Quantity) then begin
                     CostMgt.DeleteResidueEntry(Rec);
                     CostMgt.ReCalculate(Rec);
                     CurrPage.Update();
                     CostMgt.CreateResidueEntryCJL(Rec);
                     // CostMgt.UpdateAmountResidue(Rec);
                 end; */


                /// calculating for only consption line
                // if Rec."Entry Type" = rec."Entry Type"::Consumption then
                //     CostMgt.CalculateAmtBasedOutputLine("Journal Template Name", "Journal Batch Name", rec."Document No.");
                // CostMgt.CalculateAmtBasedOutputLine("Journal Template Name", "Journal Batch Name", DocNo);
                // Clear(totalQty);
                // ItemJnlLine.Reset();
                // ItemJnlLine.SetRange("Journal Template Name", Rec."Journal Template Name");
                // ItemJnlLine.SetRange("Journal Batch Name", rec."Journal Batch Name");
                // ItemJnlLine.SetRange("Document No.", rec."Document No.");
                // ItemJnlLine.SetRange("Entry Type", ItemJnlLine."Entry Type"::Output);
                // if ItemJnlLine.FindSet() then
                //     repeat
                //         if (Previtem = '') or (Previtem <> ItemJnlLine."Item No.") then
                //             totalQty += ItemJnlLine."Output Quantity";

                //         Previtem := ItemJnlLine."Item No.";
                //     until ItemJnlLine.Next() = 0;

                // ItemJnlLine.Reset();
                // ItemJnlLine.SetRange("Journal Template Name", Rec."Journal Template Name");
                // ItemJnlLine.SetRange("Journal Batch Name", rec."Journal Batch Name");
                // ItemJnlLine.SetRange("Document No.", rec."Document No.");
                // ItemJnlLine.SetRange("Entry Type", ItemJnlLine."Entry Type"::Consumption);
                // if ItemJnlLine.FindSet() then begin
                //     ProdHdr.Reset();
                //     ProdHdr.SetRange(ProdHdr.Status, ProdHdr.Status::Released);
                //     ProdHdr.SetRange("No.", ItemJnlLine."Order No.");
                //     IF ProdHdr.FindFirst() then;
                //     repeat
                //         MonthlyCostSheetLine.Reset();
                //         MonthlyCostSheetLine.SetRange("Document No.", ItemJnlLine."Structure Code");
                //         MonthlyCostSheetLine.SetRange("Item No.", ItemJnlLine."Item No.");
                //         MonthlyCostSheetLine.SetRange(Month, Date2DMY(ProdHdr."Starting Date", 2)); //WorkDate()
                //         MonthlyCostSheetLine.SetRange(Year, Date2DMY(ProdHdr."Starting Date", 3));
                //         IF MonthlyCostSheetLine.FindFirst() then begin
                //             //TMY / ayan / 290125 / adding check if calc perc not present in ijl then take fro MCS.
                //             // if ItemJnlLine."Calc Perc" <> 0 then
                //             //     ItemJnlLine.Amount := (totalQty * ItemJnlLine."Std. Unit Cost" * ItemJnlLine."Calc Perc" * MonthlyCostSheetLine."Yield %")
                //             // else
                //             //     ItemJnlLine.Amount := (totalQty * ItemJnlLine."Std. Unit Cost" * MonthlyCostSheetLine."Calculated Cost" * MonthlyCostSheetLine."Yield %");

                //             ItemJnlLine.Amount := (totalQty * ItemJnlLine."Std. Unit Cost" * ItemJnlLine."Calc Perc" * MonthlyCostSheetLine."Yield %");
                //             ItemJnlLine.Validate(Amount);
                //             ItemJnlLine.Modify();
                //         end;
                //     until ItemJnlLine.Next() = 0;

                // end;
                // end;

                // Rec.Modify();
            end;
        }
        modify("Output Quantity")
        {
            // Visible = true;
            Editable = false;
            trigger OnAfterValidate()
            begin
                Rec.CalcFields("Output Type");
                if (Rec."Output Type" = 'RESIDUE') and (Rec."Calc Perc" <> 0) and
                 (Rec."Output Quantity" <> xRec."Output Quantity") then begin
                    CostMgt.DeleteResidueEntry(Rec);
                    CostMgt.ReCalculate(Rec);
                    CurrPage.Update();
                    CostMgt.CreateResidueEntryCJL(Rec);
                    // CostMgt.UpdateAmountResidue(Rec);
                end;
            end;
        }

        // Add changes to page layout here
        addafter(Quantity)
        {

            field("Total Hours"; Rec."Total Hours")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the value of the Total Hours field.';
                Editable = false;
            }
            field("Std. Unit Cost"; Rec."Std. Unit Cost")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the value of the Std. Unit Cost field.';
                trigger OnValidate()
                begin
                    CalcAmount();
                    Rec.CalcFields("Output Type");
                    if (Rec."Output Type" = 'RESIDUE') and (Rec."Calc Perc" <> 0) and
                     (Rec."Std. Unit Cost" <> xRec."Std. Unit Cost") then begin
                        CostMgt.DeleteResidueEntry(Rec);
                        CostMgt.ReCalculate(Rec);
                        CurrPage.Update();
                        CostMgt.CreateResidueEntryCJL(Rec);
                    end;
                END;
            }
        }
        addafter("Calc Perc")
        {
            field(Amount; Amount)
            {
                ApplicationArea = All;
                Editable = false;

            }

        }

        modify("Location Code")
        {
            Visible = true;
            trigger OnAfterValidate()
            var
                RsduLedgEntry: Record "Residue Ledger Entry";
            begin
                RsduLedgEntry.Reset();
                RsduLedgEntry.SetRange("Document No.", Rec."Document No.");
                RsduLedgEntry.SetRange("Prod. Jnl Line No.", Rec."Line No.");
                RsduLedgEntry.SetRange("Item No.", Rec."Item No.");
                RsduLedgEntry.SetRange("Source No.", Rec."Source No.");
                IF RsduLedgEntry.FindSet() then begin
                    repeat
                        RsduLedgEntry.Validate("Location Code", Rec."Location Code");
                        RsduLedgEntry.Modify();
                    until RsduLedgEntry.Next() = 0;
                end;



            end;
        }
        modify("Bin Code")
        {
            Visible = true;
            trigger OnAfterValidate()
            var
                RsduLedgEntry: Record "Residue Ledger Entry";
            begin
                RsduLedgEntry.Reset();
                RsduLedgEntry.SetRange("Document No.", Rec."Document No.");
                RsduLedgEntry.SetRange("Prod. Jnl Line No.", Rec."Line No.");
                RsduLedgEntry.SetRange("Item No.", Rec."Item No.");
                RsduLedgEntry.SetRange("Source No.", Rec."Source No.");
                IF RsduLedgEntry.FindFirst() then begin
                    RsduLedgEntry.Validate("Bin Code", Rec."Bin Code");
                    RsduLedgEntry.Modify();
                end;


            end;
        }

    }

    actions
    {

        // Add changes to page actions here
        modify(Post)
        {

            trigger OnBeforeAction()
            begin
                IF Rec."Document No." <> '' then
                    DocNo := rec."Document No."
            end;

            trigger OnAfterAction()
            var
                MfgSetup: Record "Manufacturing Setup";
                ConsumpJnlLine: Record "Item Journal Line";
                CostMgt: Codeunit "Cost Management";
                ItemJnlPostBatchCu: Codeunit "Item Jnl.-Post Batch";
                ResLedgEntry: Record "Residue Ledger Entry";
                AssignedLot: Text;
            begin
                MfgSetup.Get();
                AssignedLot := '';
                ConsumpJnlLine.Reset;
                ConsumpJnlLine.SetRange("Journal Template Name", MfgSetup."Residue Cons. Jnl. Template");
                ConsumpJnlLine.SetRange("Journal Batch Name", MfgSetup."Residue Cons. Jnl. Batch");
                ConsumpJnlLine.SetRange("Document No.", DocNo);
                if ConsumpJnlLine.FindSet() then begin
                    //  CODEUNIT.Run(CODEUNIT::"Item Jnl.-Post", ConsumpJnlLine);
                    repeat
                        CostMgt.CreateResvEntryForConsmpJournal(ConsumpJnlLine, AssignedLot);
                    until ConsumpJnlLine.Next() = 0;
                    Commit();
                    Clear(ItemJnlPostBatchCu);
                    ItemJnlPostBatchCu.SetSuppressCommit(false);
                    if Not ItemJnlPostBatchCu.Run(ConsumpJnlLine) then begin
                        // CODEUNIT.Run(CODEUNIT::"Item Jnl.-Post", ConsumpJnlLine);
                        ResLedgEntry.Reset();
                        ResLedgEntry.SetRange("Document No.", ConsumpJnlLine."Document No.");
                        ResLedgEntry.SetRange("Source No.", ConsumpJnlLine."Source No.");
                        ResLedgEntry.SetRange("Journal Created", false);
                        if ResLedgEntry.Findset() then
                            repeat
                                ResLedgEntry.Status := ResLedgEntry.Status::Error;
                                ResLedgEntry.Error := GetLastErrorText();
                                ResLedgEntry.Modify();
                            until ResLedgEntry.Next() = 0;
                    end;
                end;
                // MfgSetup.Get();
                // ConsumpJnlLine.Reset;
                // ConsumpJnlLine.SetRange("Journal Template Name", MfgSetup."Residue Cons. Jnl. Template");
                // ConsumpJnlLine.SetRange("Journal Batch Name", MfgSetup."Residue Cons. Jnl. Batch");
                // ConsumpJnlLine.SetRange("Document No.", DocNo);
                // if ConsumpJnlLine.FindSet() then begin
                //     CostMgt.CreateResvEntryForConsmpJournal(ConsumpJnlLine);
                //     // Message('After Filter: %1', DocNo);
                //     CODEUNIT.Run(CODEUNIT::"Item Jnl.-Post", ConsumpJnlLine);
                // end;
            end;
        }


        addafter("&Line")
        {
            // action("update Cons Amount")
            action(Calculate)
            {
                ApplicationArea = All;
                Caption = 'Calc. Costing %';
                Promoted = true;
                PromotedIsBig = true;
                Image = Calculate;
                Visible = false;
                trigger OnAction()
                var
                    ItemJnlLine: Record "Item Journal Line";

                begin
                    ItemJnlLine.Reset();
                    ItemJnlLine.SetRange("Journal Template Name", Rec."Journal Template Name");
                    ItemJnlLine.SetRange("Journal Batch Name", Rec."Journal Batch Name");
                    ItemJnlLine.SetRange("Document No.", Rec."Document No.");
                    if ItemJnlLine.FindSet() then
                        repeat
                            CostMgt.CalcCostPerc(ItemJnlLine);
                        until ItemJnlLine.Next() = 0;
                    CostMgt.CreateResidueEntry(Rec);
                    CostMgt.UpdateAmount(Rec);
                    ItemJnlLine.Reset();
                    ItemJnlLine.SetRange("Journal Template Name", Rec."Journal Template Name");
                    ItemJnlLine.SetRange("Journal Batch Name", Rec."Journal Batch Name");
                    ItemJnlLine.SetRange("Document No.", Rec."Document No.");
                    if ItemJnlLine.FindSet() then;
                    //ItemJnlLine.ModifyAll("Cost Calulated", true);

                end;
            }


            action(UpdateRes)
            {
                ApplicationArea = All;
                Caption = 'Residue Calculation';
                Promoted = true;
                PromotedIsBig = true;
                Visible = false;
                Image = Calculate;
                trigger OnAction()
                begin
                    if Calculated then
                        exit;
                    CostMgt.CreateResidueEntryCJL(Rec);
                    Calculated := true;
                    Message('Process Completed');
                end;
            }
            action(UpdateAmount)
            {
                ApplicationArea = All;
                Caption = 'Update Unit Amount';
                Promoted = true;
                PromotedIsBig = true;
                Image = Calculate;
                Visible = false;
                trigger OnAction()
                var
                    ItemJnlLine: record "Item Journal Line";
                begin
                    CostMgt.UpdateAmountResidue(Rec);
                    ItemJnlLine.Reset();
                    ItemJnlLine.SetRange("Journal Template Name", Rec."Journal Template Name");
                    ItemJnlLine.SetRange("Journal Batch Name", Rec."Journal Batch Name");
                    ItemJnlLine.SetRange("Document No.", Rec."Document No.");
                    if ItemJnlLine.FindSet() then;
                    //ItemJnlLine.ModifyAll("Cost Calulated", true);
                end;
            }
            action(UpdateHours)
            {
                ApplicationArea = All;
                Caption = 'Update Total Hours';
                Promoted = true;
                PromotedIsBig = true;
                Image = Calculate;
                trigger OnAction()
                var
                    ItemJnlLine1: Record "Item Journal Line";
                begin
                    ItemJnlLine1.Reset();
                    ItemJnlLine1.SetRange("Journal Template Name", Rec."Journal Template Name");
                    ItemJnlLine1.SetRange("Journal Batch Name", Rec."Journal Batch Name");
                    ItemJnlLine1.SetRange("Document No.", Rec."Document No.");
                    ItemJnlLine1.SetRange("Line No.", Rec."Line No.");
                    if ItemJnlLine1.FindSet() then
                        Report.RunModal(50007, true, false, ItemJnlLine1);
                end;
            }
            action(UpdateOutput)
            {
                ApplicationArea = All;
                Caption = 'Update Output';
                Promoted = true;
                PromotedIsBig = true;
                Image = Calculate;
                trigger OnAction()
                var
                    ItemJnlLine1: Record "Item Journal Line";
                begin
                    ItemJnlLine1.Reset();
                    ItemJnlLine1.SetRange("Journal Template Name", Rec."Journal Template Name");
                    ItemJnlLine1.SetRange("Journal Batch Name", Rec."Journal Batch Name");
                    ItemJnlLine1.SetRange("Document No.", Rec."Document No.");
                    ItemJnlLine1.SetRange("Line No.", Rec."Line No.");
                    if ItemJnlLine1.FindSet() then
                        Report.RunModal(50009, true, false, ItemJnlLine1);
                end;
            }
            action(ActionName)
            {
                ApplicationArea = All;
                Caption = 'Residue Ledger List';
                RunObject = page "Residue Ledger List";
                RunPageLink = "Journal Template Name" = field("Journal Template Name"), "Journal Batch Name" = field("Journal Batch Name"), "Document No." = field("Document No.");

            }
        }
    }

    trigger OnQueryClosePage(CloseAction: Action): Boolean
    var
        ItemJnlLine: Record "Item Journal Line";
        RLE: Record "Residue Ledger Entry";
    begin
        /*   RLE.Reset();
          RLE.SetRange("Journal Template Name", Rec."Journal Template Name");
          RLE.SetRange("Journal Batch Name", Rec."Journal Batch Name");
          RLE.SetRange("Document No.", Rec."Document No.");
          if RLE.FindSet() then
              RLE.DeleteAll();

          ItemJnlLine.Reset();
          ItemJnlLine.SetRange("Journal Template Name", Rec."Journal Template Name");
          ItemJnlLine.SetRange("Journal Batch Name", Rec."Journal Batch Name");
          ItemJnlLine.SetRange("Document No.", Rec."Document No.");
          if ItemJnlLine.FindSet() then; */
        // ItemJnlLine.ModifyAll("Cost Calulated", false);
    end;

    trigger OnOpenPage()
    begin
        Calculated := false;
    end;

    procedure CalcAmount()
    begin
        if WC.Get(Rec."No.") then;
        if Rec."Entry Type" = Rec."Entry Type"::Consumption then
            Rec.Validate(Amount, Round((Rec.Quantity * Rec."Std. Unit Cost" * Rec."Calc Perc"), 0.01));
        if (Rec."Entry Type" = Rec."Entry Type"::Output) and (Wc."Cost Driver" = WC."Cost Driver"::Time) then
            Rec.validate(Amount, Round((Rec."Total Hours" * Rec."Std. Unit Cost" * Rec."Calc Perc"), 0.01));
        if (Rec."Entry Type" = Rec."Entry Type"::Output) and (Wc."Cost Driver" = WC."Cost Driver"::Units) then begin
            Rec.Validate("Unit Cost", Rec."Std. Unit Cost");
            Rec.Validate("Unit Amount", Rec."Std. Unit Cost");
        end;
        if Rec."Output Type" = 'RESIDUE' then BEGIN
            Rec.Validate("Unit Cost", Rec."Std. Unit Cost");
            Rec.Validate("Unit Amount", Rec."Std. Unit Cost");
        END;


    end;

    var
        CostMgt: Codeunit "Cost Management";
        WC: Record "Work Center";
        Calculated: Boolean;

        DocNo: Code[20];


        gTempAmount: Decimal;
}