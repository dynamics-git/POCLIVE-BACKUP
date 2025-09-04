codeunit 60303 "Adjust Cost - Scheduled"
{
    Subtype = Normal;

    trigger OnRun()
    var
        Item: Record Item;
        InventoryAdjustment: Codeunit "Inventory Adjustment";
        InventorySetup: Record "Inventory Setup";
        CurrentTime: Time;
    begin
        // Exit if after 6 AM
        CurrentTime := TIME;
        if CurrentTime >= 060000T then
            exit;

        // Exit if cost posting is not enabled
        if not InventorySetup.Get() then
            exit;

        if not InventorySetup."Automatic Cost Posting" then
            exit;

        // Only active inventory items
        Item.SetRange("Inventory Value Zero", false);
        if Item.FindSet() then
            repeat
                if not Item.Blocked then begin
                    InventoryAdjustment.SetProperties(false, true); // OnlineAdjmt=false, PostToGL=true
                    InventoryAdjustment.SetFilterItem(Item);
                    InventoryAdjustment.MakeMultiLevelAdjmt(); // ✅ No parameters
                    Commit(); // Commit per item
                end;
            until Item.Next() = 0;
    end;
}