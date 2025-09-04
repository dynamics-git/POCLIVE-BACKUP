page 50047 "WareHouse Receipt Line API "
{
    APIGroup = 'poc';
    APIPublisher = 'tecsa';
    APIVersion = 'v1.0';
    Caption = 'wareHouseReceiptLineAPI';
    DelayedInsert = true;
    EntityName = 'WareHouseReceipt';
    EntitySetName = 'WareHouseReceipts';
    PageType = API;
    SourceTable = "Warehouse Receipt Line";
    ODataKeyFields = SystemId;

    layout
    {
        area(Content)
        {
            repeater(General)
            {
                field(ID; Rec.SystemId)
                {
                    Caption = 'SystemId';
                }
                field(sourceDocument; Rec."Source Document")
                {
                    Caption = 'Source Document';
                }
                field("SourceLineNo";"Source Line No.")
                {
                    
                }
                field(sourceNo; Rec."Source No.")
                {
                    Caption = 'Source No.';
                }
                
                
                field(binCode; Rec."Bin Code")
                {
                    Caption = 'Bin Code';
                }
                field(quantity; Rec.Quantity)
                {
                    Caption = 'Quantity';
                }
                // field(qtyToReceive; Rec."Qty. to Receive")
                // {
                //     Caption = 'Qty. to Receive';
                // }
                field(qtyReceived; Rec."Qty. Received")
                {
                    Caption = 'Qty. Received';
                }
                field(qtyOutstanding; Rec."Qty. Outstanding")
                {
                    Caption = 'Qty. Outstanding';
                }
                
            }
        }
    }
}
