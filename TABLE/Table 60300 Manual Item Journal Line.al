
//TMY-ashik-2-19-2025
table 60300 "Manual Item Journal Line"
{
    Caption = 'Manual Item Journal Line';
    DataClassification = CustomerContent;

    fields
    {

        field(1; "Journal Template Name"; Code[20])
        {
            DataClassification = ToBeClassified;
        }
        field(2; "Journal Batch Name"; Code[20])
        {
            DataClassification = ToBeClassified;
        }
        field(3; "Item No."; Code[20])
        {
            Caption = 'Item No.';
            TableRelation = Item;

            trigger OnValidate()
            var
                ItemRec: Record Item;
            begin
                ItemRec.Reset();
                ItemRec.SetRange("No.", "Item No.");
                if ItemRec.FindFirst then begin
                    Rec.Description := ItemRec.Description;
                end;
            end;
        }
        field(4; "Posting Date"; Date)
        {
            Caption = 'Posting Date';
        }
        field(5; "Entry Type"; Enum "Item Ledger Entry Type")
        {
            Caption = 'Entry Type';


        }
        field(7; "Document No."; Code[20])
        {
            Caption = 'Document No.';
        }
        field(8; Description; Text[100])
        {
            Caption = 'Description';
        }
        field(9; "Location Code"; Code[10])
        {
            Caption = 'Location Code';
            TableRelation = Location;

        }
        field(13; Quantity; Decimal)
        {
            Caption = 'Quantity';
            DecimalPlaces = 0 : 5;
            trigger OnValidate()
            begin
                if Rec.Quantity < 0 then
                    rec.Validate("Entry Type", rec."Entry Type"::"Negative Adjmt.")
                else
                    rec.Validate("Entry Type", rec."Entry Type"::"Positive Adjmt.");
                Rec.Modify();
            end;


        }
        field(15; "Invoiced Quantity"; Decimal)
        {
            Caption = 'Invoiced Quantity';
            DecimalPlaces = 0 : 5;
            Editable = false;
        }
        field(16; "Unit Amount"; Decimal)
        {
            AutoFormatType = 2;
            Caption = 'Unit Amount';


        }
        field(17; "Unit Cost"; Decimal)
        {
            AutoFormatType = 2;
            Caption = 'Unit Cost';

        }
        field(18; Amount; Decimal)
        {
            AutoFormatType = 1;
            Caption = 'Amount';

            trigger OnValidate()
            begin
                CalcAvg();
            end;


        }
        field(22; "Discount Amount"; Decimal)
        {
            AutoFormatType = 1;
            Caption = 'Discount Amount';
            Editable = false;
        }
        field(23; "Qty. (Calculated)"; Decimal)
        {
            Caption = 'Qty. (Calculated)';
            DecimalPlaces = 0 : 5;
            Editable = false;
            trigger OnValidate()
            begin
                CalcAvg();
            end;
        }
        field(24; "Qty. (Phys. Inventory)"; Decimal)
        {
            Caption = 'Qty. (Phys. Inventory)';
            DecimalPlaces = 0 : 5;
            trigger OnValidate()
            begin
                rec.Quantity := rec."Qty. (Phys. Inventory)" - rec."Qty. (Calculated)";
                Rec.Validate(Quantity);
                Rec.Modify();
                CalcAvg();
            end;

        }
        field(25; "Bin Code"; Code[20])
        {
            Caption = 'Bin Code';

        }
        field(26; "Qty. per Unit of Measure"; Decimal)
        {
            Caption = 'Qty. per Unit of Measure';
            DecimalPlaces = 0 : 5;
            Editable = false;
            InitValue = 1;
        }

        field(27; "Line No."; Integer)
        {
            DataClassification = ToBeClassified;
        }

        field(5413; "Quantity (Base)"; Decimal)
        {
            Caption = 'Quantity (Base)';
            DecimalPlaces = 0 : 5;


        }
        field(5415; "Invoiced Qty. (Base)"; Decimal)
        {
            Caption = 'Invoiced Qty. (Base)';
            DecimalPlaces = 0 : 5;
            Editable = false;
        }


        field(5809; "Unit Cost (Calculated)"; Decimal)
        {
            AutoFormatType = 2;
            Caption = 'Unit Cost (Calculated)';
            Editable = false;
        }

        field(5810; "Variant Code"; Code[10])
        {
            Caption = 'Variant Code';
            TableRelation = "Item Variant".Code where("Item No." = field("Item No."));
        }

        field(5811; "Cost Avg. (Calculated)"; Decimal)
        {
            DataClassification = ToBeClassified;
            Editable = false;
        }
        field(5812; "Cost Avg. (Phys. Inventory)"; Decimal)
        {
            DataClassification = ToBeClassified;
            Editable = false;
        }
        field(5813; "Item Ref. No."; Text[50])
        {
            DataClassification = ToBeClassified;
            Editable = false;

        }

    }

    keys
    {
        // key(Key2; "Item No.", "Location Code", "Bin Code")
        // {
        // }
        key(Key1; "Journal Template Name", "Journal Batch Name", "Line No.")
        {
            Clustered = true;
        }
        key(Key2; "Entry Type", "Item No.", "Variant Code", "Location Code", "Bin Code", "Posting Date")
        {
            IncludedFields = "Quantity (Base)";
        }

    }



    procedure SendToIjl()
    var
        ItemJournalLine: Record "Item Journal Line";
        NoSeriesMgmt: Codeunit NoSeriesManagement;
        ItemJnlLineTemp: Record "Item Journal Line";
        lastLineNo: Integer;
        DocNo: Code[20];
        InventorySetup: Record "Inventory Setup";
        Item: Record Item;
        ItemJournalTemplateRec: Record "Item Journal Template";
        ItemJournalBatchRec: Record "Item Journal Batch";
    begin
        InventorySetup.Get();
        InventorySetup.TestField("Manual Phy Inv Template Name");
        InventorySetup.TestField("Manual Phy Inv Batch Name");
        Rec.Reset();
        rec.SetFilter(Quantity, '<> %1', 0);
        if rec.FindSet() then begin
            repeat
                ItemJnlLineTemp.Reset();
                ItemJnlLineTemp.SetRange("Journal Template Name", InventorySetup."Manual Phy Inv Template Name");
                ItemJnlLineTemp.SetRange("Journal Batch Name", InventorySetup."Manual Phy Inv Batch Name");
                If ItemJnlLineTemp.FindLast() then
                    lastLineNo := ItemJnlLineTemp."Line No." + 10000
                else
                    lastLineNo := 10000;

                ItemJournalBatchRec.Get(InventorySetup."Manual Phy Inv Template Name", InventorySetup."Manual Phy Inv Batch Name");
                DocNo := NoSeriesMgmt.GetNextNo(ItemJournalBatchRec."No. Series", today, false);
                Item.Reset();
                Item.SetRange("No.", Rec."Item No.");
                Item.FindFirst();


                ItemJournalLine.INIT;
                ItemJournalLine."Journal Template Name" := InventorySetup."Manual Phy Inv Template Name";
                ItemJournalLine."Journal Batch Name" := InventorySetup."Manual Phy Inv Batch Name";
                ItemJournalLine."Posting Date" := Rec."Posting Date";
                ItemJournalLine."Line No." := lastLineNo;
                ItemJournalLine."Document No." := DocNo;


                if ItemJournalLine.Insert() then begin
                    ItemJournalLine.Validate("Item No.", Rec."Item No.");

                    IF rec."Entry Type" = rec."Entry Type"::"Negative Adjmt." then begin
                        ItemJournalLine."Entry Type" := ItemJournalLine."Entry Type"::"Negative Adjmt.";
                        ItemJournalLine."Quantity" := Abs(rec.Quantity);
                        ItemJournalLine.Validate(Quantity);
                    end else begin
                        ItemJournalLine."Entry Type" := ItemJournalLine."Entry Type"::"Positive Adjmt.";
                        ItemJournalLine."Quantity" := rec.Quantity;
                        ItemJournalLine.Validate(Quantity);

                    end;
                    ItemJournalLine.Validate("Location Code", rec."Location Code");
                    // ItemJournalLine.Validate("Bin Code", rec."Bin Code");
                    ItemJournalLine."Bin Code" := rec."Bin Code";
                    ItemJournalLine."Gen. Prod. Posting Group" := Item."Gen. Prod. Posting Group";

                    if Item.FindFirst() then begin

                        ItemJournalLine.Validate("Unit Cost", Item."Unit Cost");
                        ItemJournalLine.Validate("Unit of Measure Code", Item."Base Unit of Measure");
                        // ItemJournalLine.Validate("Unit Amount", rec."Unit Amount");
                    end;



                    if rec.Description <> '' then
                        ItemJournalLine.Description := rec.Description
                    else
                        ItemJournalLine.Description := Item.Description;
                    ItemJournalLine.Modify();
                end;

                rec.Delete();
            until rec.Next() = 0;
            Message('Send to Item Journal Successfully');
        end;

    end;



    procedure SendToJournal(var ManualPhyInvRec: Record "Manual Item Journal Line")
    var
        ItemJournalLine: Record "Item Journal Line";
        NoSeriesMgmt: Codeunit NoSeriesManagement;
        ItemJnlLineTemp: Record "Item Journal Line";
        lastLineNo: Integer;
        DocNo: Code[20];
        InventorySetup: Record "Inventory Setup";
        Item: Record Item;
        ItemJournalTemplateRec: Record "Item Journal Template";
        ItemJournalBatchRec: Record "Item Journal Batch";
    begin
        InventorySetup.Get();
        InventorySetup.TestField("Manual Phy Inv Template Name");
        InventorySetup.TestField("Manual Phy Inv Batch Name");
        // ManualPhyInvRec.Reset();
        // ManualPhyInvRec.SetFilter(Quantity, '<> %1', 0);
        if ManualPhyInvRec.FindSet() then begin
            repeat
                IF ManualPhyInvRec.Quantity <> 0 then begin
                    ItemJnlLineTemp.Reset();
                    ItemJnlLineTemp.SetRange("Journal Template Name", ManualPhyInvRec."Journal Template Name");
                    ItemJnlLineTemp.SetRange("Journal Batch Name", ManualPhyInvRec."Journal Batch Name");
                    If ItemJnlLineTemp.FindLast() then
                        lastLineNo := ItemJnlLineTemp."Line No." + 10000
                    else
                        lastLineNo := 10000;

                    ItemJournalBatchRec.Get(ManualPhyInvRec."Journal Template Name", ManualPhyInvRec."Journal Batch Name");
                    DocNo := NoSeriesMgmt.GetNextNo(ItemJournalBatchRec."No. Series", today, false);
                    Item.Reset();
                    Item.SetRange("No.", ManualPhyInvRec."Item No.");
                    Item.FindFirst();


                    ItemJournalLine.INIT;
                    ItemJournalLine."Journal Template Name" := ManualPhyInvRec."Journal Template Name";
                    ItemJournalLine."Journal Batch Name" := ManualPhyInvRec."Journal Batch Name";
                    ItemJournalLine."Posting Date" := ManualPhyInvRec."Posting Date";
                    ItemJournalLine."Line No." := lastLineNo;
                    ItemJournalLine."Document No." := DocNo;


                    if ItemJournalLine.Insert() then begin
                        ItemJournalLine.Validate("Item No.", ManualPhyInvRec."Item No.");

                        IF ManualPhyInvRec."Entry Type" = ManualPhyInvRec."Entry Type"::"Negative Adjmt." then begin
                            ItemJournalLine."Entry Type" := ItemJournalLine."Entry Type"::"Negative Adjmt.";
                            ItemJournalLine."Quantity" := Abs(ManualPhyInvRec.Quantity);
                            ItemJournalLine.Validate(Quantity);
                        end else begin
                            ItemJournalLine."Entry Type" := ItemJournalLine."Entry Type"::"Positive Adjmt.";
                            ItemJournalLine."Quantity" := ManualPhyInvRec.Quantity;
                            ItemJournalLine.Validate(Quantity);

                        end;
                        ItemJournalLine.Validate("Location Code", ManualPhyInvRec."Location Code");
                        // ItemJournalLine.Validate("Bin Code", ManualPhyInvRec."Bin Code");
                        ItemJournalLine."Bin Code" := ManualPhyInvRec."Bin Code";
                        ItemJournalLine."Gen. Prod. Posting Group" := Item."Gen. Prod. Posting Group";

                        if Item.FindFirst() then begin

                            // ItemJournalLine.Validate("Unit Cost", Item."Unit Cost");
                            ItemJournalLine.Validate("Unit of Measure Code", Item."Base Unit of Measure");
                            // ItemJournalLine.Validate("Unit Amount", ManualPhyInvRec."Unit Amount");
                        end;
                        if ManualPhyInvRec."Unit Cost" <> 0 then
                            ItemJournalLine.Validate("Unit Cost", ManualPhyInvRec."Unit Cost")
                        else
                            ItemJournalLine.Validate("Unit Cost", Item."Unit Cost");

                        ItemJournalLine.Validate("Unit Amount", ItemJournalLine."Unit Cost");




                        if ManualPhyInvRec.Description <> '' then
                            ItemJournalLine.Description := ManualPhyInvRec.Description
                        else
                            ItemJournalLine.Description := Item.Description;
                        ItemJournalLine.Modify();
                    end;

                    ManualPhyInvRec.Delete();
                end;

            until ManualPhyInvRec.Next() = 0;
            Message('Send to Item Journal Successfully');
        end;

    end;


    local procedure CalcAvg()
    begin
        // if Rec.Amount <> 0 then begin
        //     rec.Validate("Cost Avg. (Calculated)", Rec.Amount / Rec."Qty. (Calculated)");
        //     rec.Validate("Cost Avg. (Phys. Inventory)", Rec.Amount / Rec."Qty. (Phys. Inventory)");
        //     Rec.Modify();
        // end;
    end;

}
