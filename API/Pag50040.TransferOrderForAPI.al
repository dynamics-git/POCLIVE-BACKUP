page 50040 TransferOrderForAPI
{
    Caption = 'Transfer Order API List';
    PageType = ListPart;
    SourceTable = "Transfer Line";
    UsageCategory = Administration;
    MultipleNewLines = true;
    Editable = false;
    ApplicationArea = all;
    InsertAllowed = true;

    layout
    {
        area(content)
        {
            repeater(General)
            {
                field("DocumentNo"; "Document No.")
                {
                    Caption = 'No.';
                }
                field(transferToCode; Rec."Transfer-to Code")
                {
                    Caption = 'Transfer-to Code';
                }
                field(transferFromCode; Rec."Transfer-from Code")
                {
                    Caption = 'Transfer-from Code';
                }

                field("ItemNo"; rec."Item No.")
                {

                }
                field(Product_Description; Description)
                {

                }
                field("QtytoShip"; rec."Qty. to Ship")
                {

                }
                field("QuantityBase"; rec."Quantity (Base)")
                {

                }
                // field("Quantity (Base)";"Quantity (Base)"){

                // }
                field("Product Net Weight"; "Product Net Weight")
                {

                }
                field("Product Gross Weight"; "Product Gross Weight")
                {

                }
                field("Flexibag Tare Weight"; "Flexibag Tare Weight")
                {

                }
                field("Unit_of_Measure"; "Unit of Measure Code")
                {
                    Caption = 'Unit of Measure';
                }
                field("Base unit of Measure"; "Base unit of Measure")
                {

                }
                field("POC UOM"; "POC UOM")
                {

                }
                field("PACKED_ITEM"; "PACKED ITEM")
                {

                }
                field("TransferOrderNo"; rec."Document No.")
                {

                }
                field("Transferorderlineno"; rec."Line No.")
                {

                }
                field("DeliveryNo"; rec."Delivery No.")
                {

                }
                field("WBTicketNo"; rec."WB Ticket No.")
                {

                }
                field("VehicleEquipmentNo"; rec."Vehicle/Equipment No.")
                {

                }
                field("TransType"; rec."Trans Type")
                {

                }
                // field("Unit of Measure"; "Unit of Measure")
                // {

                // }



            }
        }
    }
}
