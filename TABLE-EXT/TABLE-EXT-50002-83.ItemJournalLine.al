tableextension 50402 "Item Journal Line" extends "Item Journal Line"
{
    fields
    {
        modify(Quantity)
        {
            trigger OnAfterValidate()
            begin
                // if Quantity <> 0 then
                //    CostMgt.CalcCostPerc(Rec);
                // rec.Modify();
            end;

        }
        modify("Output Quantity")
        {
            trigger OnAfterValidate()
            var
                MfgSetup: Record "Manufacturing Setup";
                ProdHdr: Record "Production Order";
                FamHdr: Record Family;
            begin
                MfgSetup.Get();
                if NOT MfgSetup."POC Cost Calculation" then exit;
                Rec.CalcFields("Output Type");
                // if Rec."Output Type" = 'RESIDUE' then begin
                if (Rec."Output Type" in ['RESIDUE', 'FINISHED']) then begin
                    ProdHdr.Reset();
                    ProdHdr.SetRange(Status, ProdHdr.Status::Released);
                    ProdHdr.SetRange("No.", Rec."Document No.");
                    If ProdHdr.FindFirst() then begin
                        FamHdr.Get(ProdHdr."Source No.");
                    end;
                    if Not (ProdHdr."Source Type" = ProdHdr."Source Type"::Family) then
                        exit;
                    // Message('ON %1 DOC %2', ItemJournalLine."Order No.", ItemJournalLine."Document No.");
                    if "Output Quantity" <> 0 then
                        CostMgt.CalcCostPerc(Rec);
                    // if (Rec."Output Type" = 'RESIDUE') and (Rec."Output Quantity" = 0) then
                    //     CostMgt.DeleteResidueEntry(Rec);

                    // if (Rec."Output Type" = 'RESIDUE') then begin //and (Rec."Output Quantity" <> xRec."Output Quantity")
                    if (Rec."Output Type" in ['RESIDUE', 'FINISHED']) then begin
                        CostMgt.DeleteResidueEntry(Rec);
                        CostMgt.ReCalculate(Rec);
                        Commit();
                        CostMgt.CreateResidueEntryCJL(Rec);
                        if FamHdr."Residue Factor" then begin
                            CostMgt.UpdateAmountResidue(Rec);
                        end;
                    end;
                end;
            end;
        }
        field(27003101; "Quality Ledger Entry No."; Integer)
        {
            DataClassification = CustomerContent;
            Description = 'QC1.00';
            TableRelation = "Quality Ledger Entry";
        }
        field(27003102; "After Inspection"; Boolean)
        {
            DataClassification = CustomerContent;
            Description = 'QC1.00';
        }
        field(27003103; "Inspection Receipt No."; Code[20])
        {
            DataClassification = CustomerContent;
            Description = 'QC1.00';
            TableRelation = "Inspection Receipt Header";
        }
        field(50000; "Total Hours"; Decimal)
        {
            DataClassification = ToBeClassified;
            Caption = 'Total Hours';
            trigger OnValidate()
            var
                MfgSetup: Record "Manufacturing Setup";
                ProdHdr: Record "Production Order";
                FamHdr: Record Family;
                Wc: Record "Work Center";

                //AYAN 
                ProdHdr2: Record "Production Order";
                CostSheetLine: Record "Monthly Cost Sheet Line";
            begin
                // if Rec."No." <> '' then
                //     if not Wc.Get(Rec."No.") then
                //         exit;
                // if (Rec.Type = Rec.Type::"Work Center") and (Wc."Cost Driver" = WC."Cost Driver"::Time) and (Rec."No." <> '') and (Wc."Cost Method" = Wc."Cost Method"::Labour) then begin
                //     Wc.Testfield("No. of Labour");
                //     Rec.Amount := (Rec."Total Hours" * Wc."No. of Labour" * Rec."Std. Unit Cost" * Rec."Calc Perc")
                // end;
                // if (Rec.Type = Rec.Type::"Work Center") and (Wc."Cost Driver" = WC."Cost Driver"::Time) and (Rec."No." <> '') and (Wc."Cost Method" = Wc."Cost Method"::Machine) then begin
                //     WC.Testfield("No. of Machine");
                //     Rec.Amount := (Rec."Total Hours" * Wc."No. of Machine" * Rec."Std. Unit Cost" * Rec."Calc Perc")
                // end;
                // Rec.Validate(Amount);
                // Rec."Unit Cost" := Rec."Unit Amount";


                /////AYAN
                if Rec."No." <> '' then
                    if not Wc.Get(Rec."No.") then
                        exit;
                if (Rec.Type = Rec.Type::"Work Center") and (Wc."Cost Driver" = WC."Cost Driver"::Time) and (Rec."No." <> '') and (Wc."Cost Method" = Wc."Cost Method"::Labour) then begin
                    Wc.Testfield("No. of Labour");
                    IF Rec."Calc Perc" <> 0 then begin
                        Rec.Amount := (Rec."Total Hours" * Wc."No. of Labour" * Rec."Std. Unit Cost" * Rec."Calc Perc");
                    end else begin
                        ProdHdr2.Reset();
                        ProdHdr2.Reset();
                        ProdHdr2.SetRange(ProdHdr2.Status, ProdHdr2.Status::Released);
                        ProdHdr2.SetRange("No.", Rec."Order No.");
                        IF ProdHdr2.FindFirst() then begin
                            CostSheetLine.Reset();
                            CostSheetLine.SetRange("Document No.", Rec."Structure Code");
                            CostSheetLine.SetRange("Item No.", Rec."Item No.");
                            CostSheetLine.SetRange(Month, Date2DMY(ProdHdr2."Starting Date", 2)); //WorkDate()
                            CostSheetLine.SetRange(Year, Date2DMY(ProdHdr2."Starting Date", 3));
                            IF CostSheetLine.FindFirst() then begin
                                Rec.Amount := (Rec."Total Hours" * Wc."No. of Labour" * Rec."Std. Unit Cost" * CostSheetLine."Calculated Cost");
                            end;
                        end;

                    end;

                end;
                if (Rec.Type = Rec.Type::"Work Center") and (Wc."Cost Driver" = WC."Cost Driver"::Time) and (Rec."No." <> '') and (Wc."Cost Method" = Wc."Cost Method"::Machine) then begin
                    WC.Testfield("No. of Machine");

                    IF Rec."Calc Perc" <> 0 then begin
                        Rec.Amount := (Rec."Total Hours" * Wc."No. of Machine" * Rec."Std. Unit Cost" * Rec."Calc Perc");
                    end else begin
                        ProdHdr2.Reset();
                        ProdHdr2.Reset();
                        ProdHdr2.SetRange(ProdHdr2.Status, ProdHdr2.Status::Released);
                        ProdHdr2.SetRange("No.", Rec."Order No.");
                        IF ProdHdr2.FindFirst() then begin
                            CostSheetLine.Reset();
                            CostSheetLine.SetRange("Document No.", Rec."Structure Code");
                            CostSheetLine.SetRange("Item No.", Rec."Item No.");
                            CostSheetLine.SetRange(Month, Date2DMY(ProdHdr2."Starting Date", 2)); //WorkDate()
                            CostSheetLine.SetRange(Year, Date2DMY(ProdHdr2."Starting Date", 3));
                            IF CostSheetLine.FindFirst() then begin
                                Rec.Amount := (Rec."Total Hours" * Wc."No. of Machine" * Rec."Std. Unit Cost" * CostSheetLine."Calculated Cost");
                            end;
                        end;

                    end;
                end;
                Rec.Validate(Amount);
                Rec."Unit Amount" := (Rec.Amount / Rec."Quantity (Base)");
                Rec.Validate("Unit Amount");
                Rec."Unit Cost" := Rec."Unit Amount";
            end;
        }
        field(50002; "Calc Perc"; Decimal)
        {
            DataClassification = ToBeClassified;
            Caption = 'Calculated Perc';
            Editable = false;
            DecimalPlaces = 2 : 5;
        }
        field(50001; "Output Type"; Code[20])
        {
            Caption = 'Output Type';
            Editable = false;
            FieldClass = FlowField;
            CalcFormula = lookup("Monthly Cost Sheet Line"."Output Type" where("Item No." = field("Item No."), "Document No." = field("Structure Code")));
        }
        field(50003; "Std. Unit Cost"; Decimal)
        {
            DataClassification = ToBeClassified;
            Caption = 'Std. Unit Cost';
            DecimalPlaces = 2 : 5;
            trigger OnValidate()
            var
                Cnt: Integer;
            begin
                if (Rec."Calc Perc" = 0) then begin //and (Rec.Quantity <> 0) //Tecsa VK 24092022
                    CostMgt.CalcCostPerc(Rec);
                end;
            end;

        }
        field(50004; "No of Labours"; Decimal)
        {
            DataClassification = ToBeClassified;
            Caption = 'No of Labours';
        }
        field(50005; "Cost Calulated"; Boolean)
        {
            DataClassification = ToBeClassified;
            Caption = 'Cost Calulated';
        }
        field(50006; "Cost Driver"; Option)
        {
            Caption = 'Cost Driver';
            OptionCaption = 'Time,Units';
            OptionMembers = Time,Units;
            FieldClass = FlowField;
            CalcFormula = lookup("Work Center"."Cost Driver" where("No." = field("No.")));
        }
        field(50007; "Structure Code"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Structure Code';
            Editable = false;
        }

        field(60007; Comment; Text[300])
        {
            Caption = 'Comment';
            Editable = true;
        }
        field(60008; "Reference 1"; Text[300])
        {
            Caption = 'Reference 1';
            Editable = true;
        }
        field(60009; "Reference 2"; Text[300])
        {
            Caption = 'Reference 2';
            Editable = true;
        }
        field(60010; "Reference 3"; Text[300])
        {
            Editable = true;
        }
        field(50100; "Residue Adj Entry Created"; Boolean)
        {
            DataClassification = ToBeClassified;
        }
        field(50101; "Residue Gen. Jnl Created"; Boolean)
        {
            DataClassification = ToBeClassified;
        }
        field(50102; "Residue Gen. Jnl Posted"; Boolean)
        {
            DataClassification = ToBeClassified;
        }
        field(50104; "Residue Output Jnl Created"; Boolean)
        {
            DataClassification = ToBeClassified;
        }
        field(50105; "Residue Output Jnl Posted"; Boolean)
        {
            DataClassification = ToBeClassified;
        }
        field(50106; "Residue Adj Line No."; Integer)
        {
            DataClassification = ToBeClassified;
        }

        //// adding extra field to add cons qty
        field(50107; "POC_Cons Qty"; Decimal)
        {
            DataClassification = ToBeClassified;
            Caption = 'Manual Cons. Qty';
        }

        //TMY / AYAN / 180225 / adding fields for report
        field(60115; "Ref Order No."; Code[20])
        {
            Caption = 'Ref Order No.';
            DataClassification = ToBeClassified;
        }
        field(60116; "Global Dimension 1 Code"; Code[20])
        {
            CaptionClass = '1,1,1';
            Caption = 'Global Dimension 1 Code';
            TableRelation = "Dimension Value".Code where("Global Dimension No." = const(1));
            DataClassification = ToBeClassified;
        }
        field(60117; "External Doc. No."; Code[35])
        {
            Caption = 'External Doc. No.';
            DataClassification = ToBeClassified;
        }

        //TMY / AYAN / 200225 / adding boolean fields for report
        field(60118; "GMP+"; Boolean)
        {
            Caption = 'GMP +';
            DataClassification = ToBeClassified;
        }
        //TMY Adarsh // 17-12-24 // flow PR No from Purchase Line To ILE//
        field(50108; "PR No."; Code[20])
        {
            Caption = 'PR No.';
            DataClassification = CustomerContent;
        }
        field(50109; "Original Quantity"; Decimal)
        {
            DataClassification = ToBeClassified;
            Caption = 'Outstanding Quantity';
        }
        field(50110; "Ordered Quantity"; Decimal)
        {
            DataClassification = ToBeClassified;
        }
        field(50111; "Recieved Quantity"; Decimal)
        {
            DataClassification = ToBeClassified;
        }
        field(50112; "PO Line Amount"; Decimal)
        {
            // Caption = 'PR No.';
            DataClassification = CustomerContent;
        }
        field(50113; "PO Order Type"; Option)
        {
            DataClassification = CustomerContent;
            OptionMembers = "General","Oil","TOLL";
        }
        field(50114; "PR Direct Unit Cost"; Decimal)
        {
            DataClassification = ToBeClassified;
        }
        // flow PR No from Purchase Line To ILE//

        field(50115; "POC Calc Amount"; Decimal)
        {
            DataClassification = ToBeClassified;
            Editable = false;
        }
        //TMY / AYAN / 310725 / adding reversal date on undo recept
        field(60021; "Reversal Date"; date)
        {
            DataClassification = ToBeClassified;
        }


    }

    trigger OnAfterModify()
    begin
        "Cost Calulated" := false;
    end;

    procedure CreateInspectionDataSheets()
    var
        ProdOrderRoutingLine: Record "Prod. Order Routing Line";
        InspectionDataSheets: Codeunit "Inspection Data Sheets";
    begin
        IF ProdOrderRoutingLine.GET(ProdOrderRoutingLine.Status::Released, "Order No.", "Routing Reference No.", "Routing No.",
          "Operation No.") THEN BEGIN
            ProdOrderRoutingLine."Qty. to Produce" := "Output Quantity";
            IF ProdOrderRoutingLine."Qty. to Produce" <> 0 THEN
                InspectionDataSheets.CreateInprocInspectDataSheet(ProdOrderRoutingLine);
        END;
    end;

    var
        CostMgt: Codeunit "Cost Management";

}