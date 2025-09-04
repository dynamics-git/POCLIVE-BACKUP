report 50009 "Update OutPut"
{
    UsageCategory = ReportsAndAnalysis;
    ApplicationArea = All;
    ProcessingOnly = true;
    dataset
    {
        dataitem("Item Journal Line"; "Item Journal Line")
        {
            column(LocCode; LocCode)
            {

            }
            column(BinCode; BinCode)
            {

            }
            column(OutPutQty; OutPutQty)
            {

            }
            trigger OnAfterGetRecord()
            var
                ItemJnlLine: Record "Item Journal Line";
                CostMgt: Codeunit "Cost Management";
            begin
                // Evaluate(OutPutQty, OutPutQtyTxt);
                ItemJnlLine.Reset();
                ItemJnlLine.SetRange("Journal Template Name", "Journal Template Name");
                ItemJnlLine.SetRange("Journal Batch Name", "Journal Batch Name");
                ItemJnlLine.SetRange("Document No.", "Document No.");
                ItemJnlLine.SetRange("Item No.", "Item No.");
                if ItemJnlLine.FindSet() then
                    repeat
                        //ItemJnlLine.validate("Output Quantity", OutPutQty); //TMY-ashik-9-oct-2024
                        ItemJnlLine."Output Quantity" := OutPutQty;
                        // if "Location Code" <> '' then
                        ItemJnlLine."Location Code" := LocCode;
                        // IF "Bin Code" <> '' then
                        ItemJnlLine."Bin Code" := BinCode;
                        ItemJnlLine.Modify();
                        ItemJnlLine.validate("Output Quantity", OutPutQty);
                        ItemJnlLine.Modify();

                    // ItemJnlLine.validate("Output Quantity");
                    until ItemJnlLine.Next() = 0;

                /*   "Item Journal Line".CalcFields("Output Type");
                  if "Item Journal Line"."Output Type" = 'RESIDUE' then begin
                      if "Output Quantity" <> 0 then
                          CostMgt.CalcCostPerc("Item Journal Line");
                      Commit();
                      if ("Item Journal Line"."Output Type" = 'RESIDUE') and ("Item Journal Line"."Calc Perc" <> 0) then begin
                          CostMgt.DeleteResidueEntry("Item Journal Line");
                          CostMgt.ReCalculate("Item Journal Line");
                          Commit();
                          CostMgt.CreateResidueEntryCJL("Item Journal Line");
                          //CostMgt.UpdateAmountResidue("Item Journal Line");
                      end; 
            end*/
            end;

            trigger OnPreDataItem()
            begin
                template := GetFilter("Journal Template Name");
                batch := GetFilter("Journal Batch Name");
                docno := GetFilter("Document No.");
            end;

            trigger OnPostDataItem()
            var
                ItemJnlLine: Record "Item Journal Line";
                ProdHdr: Record "Production Order";
                MonthlyCostSheetLine: Record "Monthly Cost Sheet Line";
                CostMangement: Codeunit "Cost Management";
                totalQty: Decimal;
                Previtem: Code[20];
            begin
                CostMangement.CalculateAmtBasedOutputLine(template, batch, docno);
                // Clear(totalQty);
                // Clear(Previtem);
                // ItemJnlLine.Reset();
                // ItemJnlLine.SetRange("Journal Template Name", template);
                // ItemJnlLine.SetRange("Journal Batch Name", batch);
                // ItemJnlLine.SetRange("Document No.", docno);
                // ItemJnlLine.SetRange("Entry Type", ItemJnlLine."Entry Type"::Output);
                // if ItemJnlLine.FindSet() then
                //     repeat
                //         if (Previtem = '') or (Previtem <> ItemJnlLine."Item No.") then
                //             totalQty += ItemJnlLine."Output Quantity";

                //         Previtem := ItemJnlLine."Item No.";
                //     until ItemJnlLine.Next() = 0;

                // ItemJnlLine.Reset();
                // ItemJnlLine.SetRange("Journal Template Name", template);
                // ItemJnlLine.SetRange("Journal Batch Name", batch);
                // ItemJnlLine.SetRange("Document No.", docno);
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
                //             ItemJnlLine.Amount := (totalQty * ItemJnlLine."Std. Unit Cost" * ItemJnlLine."Calc Perc" * MonthlyCostSheetLine."Yield %");
                //             ItemJnlLine.Validate(Amount);
                //             ItemJnlLine.Modify();
                //         end;
                //     until ItemJnlLine.Next() = 0;
                // end;
            end;
        }

    }

    requestpage
    {
        layout
        {
            area(Content)
            {
                group(GroupName)
                {
                    field(OutPutQty; OutPutQty)
                    {
                        ApplicationArea = All;
                        Caption = 'Output Quanity';
                        DecimalPlaces = 2 : 2;

                    }
                    field(LocCode; LocCode)
                    {
                        ApplicationArea = All;
                        Caption = 'Location Code';
                        TableRelation = Location;
                        trigger OnValidate()
                        var
                            binRec: Record Bin;
                        begin
                            binRec.Reset();
                            binRec.SetRange("Location Code", LocCode);

                        end;
                    }
                    field(BinCode; BinCode)
                    {
                        ApplicationArea = all;
                        Caption = 'Bin Code';
                        // TableRelation = Bin.Code ;
                        // Lookup = true;
                        // LookupPageId = "Bin List";
                        trigger OnLookup(var Text: Text): Boolean
                        var
                            BIN: Record Bin;
                        begin
                            BIN.Reset();
                            BIN.SetRange("Location Code", LocCode);

                            if BIN.FindFirst() then begin
                                if Page.RunModal(Page::"Bin List", BIN) = Action::LookupOK then BinCode := BIN."Code"
                            end;
                        end;

                    }

                }
            }
        }
    }

    var
        OutPutQty: Decimal;
        // OutPutQtyTxt: Text;
        LocCode: Code[20];

        BinCode: Code[20];
        binRec: Record Bin;
        template: Text;
        batch: Text;
        docno: Code[20];
}