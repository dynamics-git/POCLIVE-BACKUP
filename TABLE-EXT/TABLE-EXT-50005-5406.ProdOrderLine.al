tableextension 50405 "Prod. Order Line" extends "Prod. Order Line"
{
    fields
    {
        modify("Production BOM No.")
        {
            trigger OnAfterValidate()
            var
                xItem: Record Item;
                MfgSetup: Record "Manufacturing Setup";
                PH: Record "Production Order";
            begin
                MfgSetup.Get();
                if MfgSetup."Prod. BOM Update" = false then exit;
                PH.Reset();
                PH.SetRange(Status, Ph.Status::Released);
                PH.SetRange("No.", "Prod. Order No.");
                PH.SetRange("Source Type", PH."Source Type"::Family);
                if not PH.FindFirst() then exit;
                if xItem.Get("Item No.") then begin
                    xItem.Validate("Production BOM No.", "Production BOM No.");
                    xItem.Modify();
                end;


            end;
        }
        field(27003100; "WIP QC Enabled"; Boolean)
        {
            DataClassification = CustomerContent;
            Description = 'QC1.00';
        }
        field(27003101; "WIP Spec ID"; Code[20])
        {
            DataClassification = CustomerContent;
            Description = 'QC1.00';
            TableRelation = "Specification Header";

            //TMY / AYAN / 280525 / no need to validate spec type  - by arif

            //TMY / AYAN / 201224 / adding validate to set WIP type
            // trigger OnValidate()
            // var
            //     Specs: Record "Specification Header";
            // begin
            //     if Rec."WIP Spec ID" <> '' then begin
            //         Specs.Reset();
            //         Specs.SetRange("Spec ID", Rec."WIP Spec ID");
            //         If Specs.FindFirst() then begin
            //             // Rec.Validate("WIP Source Type", Specs."WIP Source Type");
            //         end;
            //     end;

            // end;

        }
        field(27003102; "Freequency No. Sent to Quality"; Decimal)
        {
            DataClassification = CustomerContent;
            Description = 'QC1.00';
            Editable = false;
            Caption = 'Frequency No. Sent to Quality';
        }
        field(27003103; "Freequency No. Sending to Quality"; Decimal)
        {
            DataClassification = CustomerContent;
            Description = 'QC1.00';
            MinValue = 0;
            Caption = 'Frequency No. Sending to Quality';

        }
        field(27003104; "Quantity Accepted"; Decimal)
        {
            Description = 'QC1.00';
            Editable = false;

            FieldClass = FlowField;
            CalcFormula = Sum("Quality Ledger Entry".Quantity WHERE("Source Type" = FILTER(WIP), "Order No." = FIELD("Prod. Order No."), "Order Line No." = FIELD("Line No."), "Entry Type" = FILTER(Accepted), "Operation No." = FILTER('')));
        }
        field(27003105; "Quantity Rejected"; Decimal)
        {
            Description = 'QC1.00';
            Editable = false;
            FieldClass = FlowField;
            CalcFormula = Sum("Quality Ledger Entry".Quantity WHERE("Source Type" = FILTER(WIP), "Order No." = FIELD("Prod. Order No."), "Order Line No." = FIELD("Line No."), "Entry Type" = FILTER(Reject), "Operation No." = FILTER('')));
        }
        field(27003106; "Quantity Rework"; Decimal)
        {
            Description = 'QC1.00';
            Editable = false;
            FieldClass = FlowField;
            CalcFormula = Sum("Quality Ledger Entry".Quantity WHERE("Source Type" = FILTER(WIP), "Order No." = FIELD("Prod. Order No."), "Order Line No." = FIELD("Line No."), "Entry Type" = FILTER(Rework), "Operation No." = FILTER('')));
        }
        field(27003107; "Spec Version Code"; Code[20])
        {
            DataClassification = CustomerContent;
            Description = 'QC1.00';
            TableRelation = "Specification Version"."Version Code" WHERE("Specification No." = FIELD("WIP Spec ID"));
        }
        field(50000; "Output Type"; Code[20])
        {
            Caption = 'Output Type';
            Editable = false;
            // FieldClass = FlowField;
            // CalcFormula = lookup("Monthly Cost Sheet Line"."Output Type" where("Item No." = field("Item No.")));

        }
        modify("Item No.")
        {
            trigger OnAfterValidate()
            var
                prodHdr: Record "Production Order";
                costSheetStructure: Record "Cost Sheet Structure";
                Fam: Record Family;
                FamLine: Record "Family Line";
            begin
                prodHdr.Reset();
                prodHdr.SetRange("No.", "Prod. Order No.");
                if prodHdr.FindFirst() then begin
                    costSheetStructure.Reset();
                    costSheetStructure.SetRange("Structure Code", prodHdr."Structure Code");
                    costSheetStructure.SetRange("Item No.", rec."Item No.");
                    if costSheetStructure.FindFirst() then
                        Rec."Output Type" := costSheetStructure."Output Type";


                    //inser family line no;
                    // FamLine.Reset();
                    // FamLine.SetRange("Family No.", ProdHdr."Source No.");
                    // FamLine.SetRange("Item No.", Rec."Item No.");
                    // if FamLine.FindSet() then begin
                    //     repeat


                    //     until
                    // end;
                end;
            end;
        }
        field(50002; "Batch No."; Code[20])
        {
            Caption = 'Batch No.';

        }
        field(50003; "Plant Code"; code[10])
        {
            DataClassification = ToBeClassified;
        }
        field(50004; "Section Code"; code[10])
        {
            DataClassification = ToBeClassified;
        }
        field(50005; "Inspection Time"; Time)
        {
            DataClassification = ToBeClassified;
        }

        //TMY / AYAN / 191224 / adding source type
        field(70326; "WIP Source Type"; Option)
        {
            Caption = 'Spec Type';
            // OptionMembers = "In Bound",WIP,Calibration,"Out Bound","Production";
            OptionMembers = " ","Production","WIP";
        }
        field(70327; "Feed Tank"; Code[20])
        {
            Caption = 'Feed Tank';
            DataClassification = ToBeClassified;
        }
        field(70328; "Discharge Tank"; Code[20])
        {
            Caption = 'Discharge Tank';
            DataClassification = ToBeClassified;
        }
        field(70329; "Product Code"; Code[20])
        {
            Caption = 'Product Code';
            DataClassification = ToBeClassified;
        }
        field(70330; "Feed"; Code[20])
        {
            Caption = 'Feed';
            DataClassification = ToBeClassified;
        }
        field(70331; "Fraction"; Code[20])
        {
            Caption = 'Fraction';
            DataClassification = ToBeClassified;
        }
        field(70332; "QC Type"; Option)
        {
            Caption = 'QC Type';
            // OptionMembers = "In Bound",WIP,Calibration,"Out Bound","Production";
            OptionMembers = " ","WIP","Production";
        }

    }

    trigger OnAfterInsert()
    var
        ProdOrderHdr: Record "Production Order";
    begin
        ProdOrderHdr.Reset();
        ProdOrderHdr.SetRange(Status, ProdOrderHdr.Status::Released);
        ProdOrderHdr.SetRange("No.", Rec."Prod. Order No.");
        If ProdOrderHdr.FindFirst() then begin
            if ProdOrderHdr."Spec ID" <> '' then begin
                Rec.Validate("WIP Spec ID", ProdOrderHdr."Spec ID");
                rec.Modify();
            end;
        end;

    end;

    trigger OnAfterModify()
    var
        ProdOrderHdr: Record "Production Order";
    begin
        ProdOrderHdr.Reset();
        ProdOrderHdr.SetRange(Status, ProdOrderHdr.Status::Released);
        ProdOrderHdr.SetRange("No.", Rec."Prod. Order No.");
        If ProdOrderHdr.FindFirst() then begin
            if ProdOrderHdr."Spec ID" <> '' then begin
                Rec.Validate("WIP Spec ID", ProdOrderHdr."Spec ID");
                rec.Modify();
            end;
        end;

    end;
}