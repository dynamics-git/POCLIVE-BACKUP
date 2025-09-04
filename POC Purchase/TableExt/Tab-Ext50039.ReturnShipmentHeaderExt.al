tableextension 50040 "Return Shipment Header Ext" extends "Return Shipment Header"
{
    fields
    {
        field(50711; "Order Type"; Option)
        {
            Caption = 'Order Type';
            DataClassification = CustomerContent;
            OptionMembers = "General","Oil","TOLL";
            // NotBlank = true;
            
        }
    }
}
