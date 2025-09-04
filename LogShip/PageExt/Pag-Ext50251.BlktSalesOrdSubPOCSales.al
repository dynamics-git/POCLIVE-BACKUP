pageextension 50251 "BlktSalesOrdSub_POC-Sales" extends "Blanket Sales Order Subform"
{
    //TMY/Samia//151023
    layout
    {
        addafter("Description 2")
        {
            field("Tariff No./HS Code"; Rec."Tariff No./HS Code")
            {
                ApplicationArea = all;
            }
        }
        modify("Unit Price")
        {
            trigger OnAfterValidate()
            var
                Salesheader: Record "Sales Header";
            begin
                Salesheader.Reset();
                Salesheader.SetRange("No.", rec."Document No.");
                Salesheader.SetRange("Document Type", rec."Document Type");
                if Salesheader.FindFirst() then begin
                    Salesheader."Sum Line" += REC."Line Amount";
                    Salesheader.Modify();
                    if rec."Line Amount" <> 0 then
                        CurrPage.Update();
                    Salesheader.Modify();

                end;
            end;
        }
        modify("No.")
        {
            trigger OnAfterValidate()
            var
                Item: Record Item;
            begin
                if Item.get(Rec."No.") then
                    Rec."Tariff No./HS Code" := Item."Tariff No.";
                // Rec.Modify();
            end;
        }
        addafter("Location Code")
        {
            field("Spec ID"; Rec."Spec ID")
            {
                ApplicationArea = all;
                trigger OnLookup(var Text: Text): Boolean
                var
                    SH: Record "Specification Header";
                begin
                    SH.Reset();
                    if SH.FindFirst() then begin
                        if Page.RunModal(Page::"Specification List", SH) = Action::LookupOK then Rec."Spec ID" := SH."Spec ID"
                    end;
                end;
            }

        }
        addafter("Spec ID")
        {
            field(Equipment; Equipment)
            {
                ApplicationArea = all;
                trigger OnLookup(var Text: Text): Boolean
                var
                    EquipTab: Record "Equipment Type_POC-Log_Shp";
                    RecSaleHeader: record "Sales Header";
                    recEquip: Record "Equipment Type_POC-Log_Shp";
                begin
                    EquipTab.Reset();
                    if EquipTab.FindFirst() then begin
                        if Page.RunModal(Page::"Equipment Type_POC-Log_Shp", EquipTab) = Action::LookupOK then begin
                            Rec.Equipment := EquipTab.Code;


                        end;
                    end;
                end;

                // trigger OnValidate()
                // var
                //     RecSaleHeader: record "Sales Header";
                //     recEquip: Record "Equipment Type_POC-Log_Shp";
                // begin
                //     RecSaleHeader.Reset();
                //     RecSaleHeader.SetRange("No.", rec."Document No.");
                //     if RecSaleHeader.FindFirst() then begin
                //         RecSaleHeader.Equipment := rec.Equipment;
                //         // recEquip.Reset();
                //         // recEquip.SetRange(Code, rec.Equipment);
                //         // if recEquip.FindFirst() then begin
                //         //     RecSaleHeader."Equipment Type" := recEquip.Type;
                //         // end;
                //     end;
                // end;

            }
            // tmy adarsh 23-1-25
            field(Closed; Rec.Closed)
            {
                ApplicationArea = all;
            }
            // tmy adarsh 23-1-25
        }
    }
    var
        RecCOde: code[20];

    //
}
