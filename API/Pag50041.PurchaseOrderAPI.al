page 50041 "Purchase Order API"
{
    APIGroup = 'poc';
    APIPublisher = 'Tecsa';
    APIVersion = 'v1.0';
    Caption = 'purchaseOrder';
    DelayedInsert = true;
    EntityName = 'purchaseOrder';
    EntitySetName = 'purchaseOrders';
    PageType = API;
    SourceTable = "Purchase Header";
    ODataKeyFields = SystemId;
    ModifyAllowed = true;

    layout
    {
        area(content)
        {
            repeater(General)
            {
                field(SystemId; rec.SystemId)
                {
                    Caption = 'SystemID';
                }
                field(no; Rec."No.")
                {
                    Caption = 'No.';
                }
                field(vendorAuthorizationNo; Rec."Vendor Authorization No.")
                {
                    Caption = 'Vendor Authorization No.';
                }
                field(buyFromVendorName; Rec."Buy-from Vendor Name")
                {
                    Caption = 'Buy-from Vendor Name';
                }
                field(buyFromAddress; Rec."Buy-from Address")
                {
                    Caption = 'Buy-from Address';
                }
                field(buyFromAddress2; Rec."Buy-from Address 2")
                {
                    Caption = 'Buy-from Address 2';
                }
                field(buyFromCity; Rec."Buy-from City")
                {
                    Caption = 'Buy-from City';
                }
                field("Country";"Country Name"){

                }
                field(buyFromCountryRegionCode; Rec."Buy-from Country/Region Code")
                {
                    Caption = 'Buy-from Country/Region Code';
                }
                field(buyFromVendorNo; Rec."Buy-from Vendor No.")
                {
                    Caption = 'Buy-from Vendor No.';
                }
                field(vendorOrderNo; Rec."Vendor Order No.")
                {
                    Caption = 'Vendor Order No.';
                }
                field("Delivery_Term";rec."Shipment Method Code")
                {
                    Caption = 'Delivery Term';
                }
                
                field(locationCode; Rec."Location Code")
                {
                    Caption = 'Location Code';
                }
                field("PackingTypes"; rec."Packing Types")
                {
                    Caption = 'Oil type';
                }
                field("TransType"; rec."Trans Type")
                {
                    Caption = 'Transaction type';
                }

            }
            part("PurchaseLines"; "PurchaseLineAPI")
            {
                ApplicationArea = All;
                SubPageLink = "Document No." = field("No.");
                EntityName = 'purchaseLine';
                EntitySetName = 'purchaseLines';


            }
        }
    }
}