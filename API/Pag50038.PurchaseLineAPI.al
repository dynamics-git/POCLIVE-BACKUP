page 50038 PurchaseLineAPI
{
    Caption = 'Purchase Line API';
    PageType = ListPart;
    SourceTable = "Purchase line";
    UsageCategory = Lists;
    ApplicationArea = all;
    Editable = true;
    DeleteAllowed = true;
    DelayedInsert = true;

    layout
    {
        area(content)
        {
            repeater(list)
            {
                // TMY Adarsh / 6-5-24
                field("DocumentNo."; "Document No.")
                {
                    ApplicationArea = all;
                }
                field("LineNo"; "Line No.")
                {
                    ApplicationArea = all;
                }
                field("ItemNo"; "No.")
                {
                    ApplicationArea = all;
                }
                field("Unit_of_Measure"; "Unit of Measure Code")
                {
                    ApplicationArea = all;
                }
                field("Baseunitof Measure"; "Base unit of Measure")
                {

                }
                field("POC UOM"; "POC UOM")
                {

                }
                field("PACKED_ITEM"; "PACKED ITEM")
                {
                    ApplicationArea = all;
                }
                field(Description; Description)
                {
                    ApplicationArea = all;
                }
                field("Description 2"; "Description 2")
                {

                }
                field("Line No."; "Line No.")
                {
                    ApplicationArea = all;
                }
                field("Delivery No."; "Delivery No.")
                {
                    ApplicationArea = all;
                }
                field("Vehicle/Equipment No."; "Vehicle/Equipment No.")
                {
                    ApplicationArea = all;
                }
                field("WB Ticket No."; "WB Ticket No.")
                {
                    ApplicationArea = all;
                }
                field("Location Code"; "Location Code")
                {
                    ApplicationArea = all;
                }
                field("Net_Weight"; "Product Net Weight")
                {
                    ApplicationArea = all;
                }
                field("Gross_Weight"; "Product Gross Weight")
                {
                    ApplicationArea = all;
                }
                field("Flexibag Tare Weight"; "Flexibag Tare Weight")
                {
                    ApplicationArea = all;
                }

                field(Quantity; Quantity)
                {
                    ApplicationArea = all;
                }
                field("Quantity (Base)"; "Quantity (Base)")
                {

                }
                field("Qty. Received (Base)"; "Qty. Received (Base)")
                {
                    ApplicationArea = all;
                }
                field("Outstanding Quantity"; "Outstanding Quantity")
                {
                    ApplicationArea = all;
                }


                // TMY Adarsh / 6-5-24

            }
        }
    }
}
