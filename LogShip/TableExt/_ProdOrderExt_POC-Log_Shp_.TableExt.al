tableextension 50250 "ProdOrderExt_POC-Log_Shp" extends "Production Order"
{
    fields
    {
        field(50000; "Calloff ID"; Code[20])
        {
            DataClassification = ToBeClassified;
            Caption = 'Calloff ID';
            Editable = false;

            trigger OnValidate()
            var
                CallOff: Record "SalesCall-offHdr_POC-Log_Shp";
            begin
                CallOff.Reset();
                CallOff.SetRange("Call-off ID", Rec."Calloff ID");
                if CallOff.FindFirst() then begin
                    Rec."Blanket Sales Order No" := CallOff."Contract/Blanket Order No.";
                    Rec."Sales Order No" := CallOff."Sales Order No.";
                    rec.Validate("Spec ID", CallOff."Specification ID");
                    Rec.Modify();
                end;


            end;
        }
        field(50001; "Packing Description"; Text[50])
        {
            Caption = 'Packing Description';
            // Editable = false;
        }
        field(50002; "Batch No."; Code[20])
        {
            Caption = 'Batch No.';
        }
        // field(50003; "Sales Order No."; Code[20])
        // {
        //     Caption = 'Sales Order No.';
        //     Editable = false;
        // }
        field(50003; "Labor Downtime Hour"; Text[20])
        {
            Caption = 'Labor Downtime Hour';
        }
        field(50004; "Machine Downtime Hour"; Text[20])
        {
            Caption = 'Machine Downtime Hour';
        }

        //TMY / AYAN / / Structure code
        modify("Source No.")
        {
            trigger OnAfterValidate()
            var
                costSheetStructure: Record "Cost Sheet Structure";
                family: Record Family;
            begin
                family.Reset();
                family.SetRange("No.", rec."Source No.");
                if family.FindFirst then begin
                    costSheetStructure.Reset();
                    costSheetStructure.SetRange("Structure Code", family."Structure Code");
                    if costSheetStructure.FindFirst then begin
                        rec."Structure Code" := costSheetStructure."Structure Code";
                        Rec."POC Prod. Journal" := family."POC Prod. Journal";
                        rec.Modify();
                    end;
                end;

            end;
        }
        field(50005; "Structure Code"; Code[20])
        {
            Caption = 'Structure Code';
            Editable = false;
        }

        //TMY / AYAN / 290425 / To store quantity after update report
        field(50006; "Updated Qty"; Decimal)
        {
            Caption = 'Structure Code';
            Editable = false;
        }

        field(50008; "Blanket Sales Order No"; Code[20])
        {
            DataClassification = ToBeClassified;
            Editable = false;

        }
        field(50009; "Sales Order No"; Code[20])
        {
            DataClassification = ToBeClassified;
            Editable = false;

        }
        field(50010; "Spec ID"; Code[20])
        {
            DataClassification = ToBeClassified;
            Editable = false;

            trigger OnValidate()
            var
                ProdOrderLine: Record "Prod. Order Line";
            begin
                ProdOrderLine.Reset();
                ProdOrderLine.SetRange(Status, ProdOrderLine.Status::Released);
                ProdOrderLine.SetRange("Prod. Order No.", Rec."No.");
                if ProdOrderLine.FindSet() then begin
                    repeat
                        ProdOrderLine.Validate("WIP Spec ID", Rec."Spec ID");
                        ProdOrderLine.Modify();
                    until ProdOrderLine.Next() = 0;
                end;

            end;

        }

        //adding poc prof jnl boolean from famaly
        field(50011; "POC Prod. Journal"; Boolean)
        {
            DataClassification = ToBeClassified;
            Caption = 'Normal Prod. Journal';
        }

    }
    trigger OnDelete()
    var
        CallOff: Record "SalesCall-offHdr_POC-Log_Shp";
    begin
        CallOff.SetRange("Firm Planned Order No.", rec."No.");
        if CallOff.FindFirst() then begin
            Clear(CallOff."Firm Planned Order No.");
            CallOff.Modify();
        end;
    end;
}
