page 50045 "Ware House Shipment"
{
    APIGroup = 'poc';
    APIPublisher = 'tecsa';
    APIVersion = 'v1.0';
    Caption = 'Ware House Shipment API Page';
    DelayedInsert = true;
    EntityName = 'WareHouseShipment';
    EntitySetName = 'WareHouseShipments';
    PageType = API;
    SourceTable = "Warehouse Shipment Line";
    // SourceTableView = where("Source Document" = filter('Sales Order'));
    ODataKeyFields = "SystemId";

    layout
    {
        area(content)
        {
            repeater(General)
            {
                field(Id; REC."SystemId")
                {
                    ApplicationArea = All;
                    Caption = 'Id', Locked = true;
                    Editable = false;
                }
                field("SourceDocument"; rec."Source Document")
                {

                }

                field("SourceLineNo"; "Source Line No.")
                {

                }
                field("SourceNo"; "Source No.")
                {

                }

                field("BinCode"; "Bin Code")
                {

                }
                field(Quantity; Quantity)
                {

                }
                // field("QtytoShip"; "Qty. to Ship")
                // {

                // }
                field("QtyShipped"; "Qty. Shipped")
                {

                }
                field("QtyOutstanding"; "Qty. Outstanding")
                {

                }

            }
        }
    }
}
