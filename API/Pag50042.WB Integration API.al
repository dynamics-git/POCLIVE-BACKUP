page 50042 "Wb Integration API Page"
{
    APIGroup = 'poc';
    APIPublisher = 'tecsa';
    APIVersion = 'v1.0';
    Caption = 'WBIntegrationAPI';
    DelayedInsert = true;
    EntityName = 'WBIntegration';
    EntitySetName = 'WBIntegrations';
    PageType = API;
    SourceTable = "WB Integration API Table";
    ODataKeyFields = SystemId;
    InsertAllowed = true;

    layout
    {
        area(content)
        {
            repeater(General)
            {
                field(systemId; Rec.SystemId)
                {
                    Caption = 'SystemId';
                }
                field(documentNo; Rec."DocumentNo.")
                {
                    Caption = 'DocumentNo.';
                }
                field(lineNo; Rec."Line No.")
                {
                    Caption = 'Line No.';
                }
                field(qtyFromWB; Rec."Qty From WB")
                {
                    Caption = 'Qty From WB';
                }
                // field("OriginalQuantity"; "Original Quantity")
                // {

                // }
                field(deliveryNo; Rec."Delivery No.")
                {
                    Caption = 'Delivery No.';
                }
                field(vehicleEquipmentNo; Rec."Vehicle/Equipment No.")
                {
                    Caption = 'Vehicle/Equipment No.';
                }
                field(wbTicketNo; Rec."WB Ticket No.")
                {
                    Caption = 'WB Ticket No.';
                }
                field("type"; Rec."Type")
                {
                    Caption = 'Type';
                }
                field("Bin_Code"; rec."Bin Code")
                {
                    Caption = 'Bin Code';
                }

                field("Bin_Code_to"; "Bin Code to")
                {

                }
                field(inspectionNo; Rec."Inspection No.")
                {
                    Caption = 'Inspection No.';
                }
                field("IsotankNo"; rec."Isotank No.") { ApplicationArea = all; }
                field("TankerNo"; rec."Tanker No.") { ApplicationArea = all; }
                field(Mill; Mill) { }

                field(Closed; Closed) { }



            }
        }
    }
}
