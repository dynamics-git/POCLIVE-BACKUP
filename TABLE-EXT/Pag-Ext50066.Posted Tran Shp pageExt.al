pageextension 50067 "Posted sales shipment List Ext" extends "Posted Sales Shipments"
{
    layout
    {
        // Add changes to page layout here
        addafter("No.")
        {
            field("Order No."; "Order No.")
            {
                ApplicationArea = all;
            }
        }
    }

    actions
    {
        // Add changes to page actions here
    }

    var
        myInt: Integer;
}