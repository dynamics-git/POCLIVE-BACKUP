pageextension 50009 "Posted Sales Shipment Page Ext" extends "Posted Sales Shipment"
{
    layout
    {
        modify("Requested Delivery Date")
        {
            Visible = false;
        }
        // Add changes to page layout here
        addafter("Document Date")
        {
            field("Requested Delivery Date Custom"; "Requested Delivery Date Custom")
            {
                ApplicationArea = all;
                Editable = false;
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
