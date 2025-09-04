page 50200 "Temp Lot Select"
{
    ApplicationArea = All;
    Caption = 'Lot Select';
    PageType = Worksheet;
    SourceTable = "Warehouse Entry";
    UsageCategory = Administration;
    SourceTableTemporary = true;
    InsertAllowed = false;
    DeleteAllowed = false;
    ModifyAllowed = false;

    layout
    {
        area(Content)
        {
            repeater(General)
            {
                field("Lot No."; Rec."Lot No.")
                {
                    Editable = false;
                }
                field("Bin Code"; Rec."Bin Code")
                {
                    Editable = false;
                }
                field("Available Qty"; availableQty)
                {
                    Editable = false;
                }
            }
        }
    }

    var
        availableQty: Decimal;
        currentBin: code[20];



    trigger OnAfterGetRecord()
    var
        WarehouseEntry: Record "Warehouse Entry";
        Location: Record Location;
    begin
        IF Rec."Lot No." <> '' then begin
            availableQty := 0;
            currentBin := rec."Bin Code";
            WarehouseEntry.Reset();
            WarehouseEntry.SetRange("Item No.", rec."Item No.");
            WarehouseEntry.SetRange("Location Code", rec."Location Code");
            WarehouseEntry.SetRange("Lot No.", rec."Lot No.");
            Location.get(Rec."Location Code");
            If Location."Bin Mandatory" then
                WarehouseEntry.SetRange("Bin Code", rec."Bin Code");
            if WarehouseEntry.FindSet() then
                repeat
                    availableQty := availableQty + WarehouseEntry.Quantity;

                until WarehouseEntry.Next() = 0;

        end;
    end;


}
