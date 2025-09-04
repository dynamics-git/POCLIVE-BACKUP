pageextension 50066 "posted transfer Shp page Ext" extends "Posted Transfer Shipment"
{
    layout
    {
        addafter("Posting Date")
        {
            field("Blanket Order No."; "Blanket Order No.")
            {
                ApplicationArea = all;
                Editable = false;


            }
            field("Customer No."; "Customer No.")
            {
                ApplicationArea = all;
                Editable = false;

            }
            field("Customer Name"; "Customer Name")
            {
                ApplicationArea = all;
                Editable = false;


            }
        }
    }
}
