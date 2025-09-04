page 50016 "Sales Trip Planner API"
{
    APIGroup = 'poc';
    APIPublisher = 'tecsa';
    APIVersion = 'v1.0';
    Caption = 'salesTripPlannerAPI';
    DelayedInsert = true;
    EntityName = 'salesTripPlanner';
    EntitySetName = 'salesTripPlanners';
    PageType = API;
    SourceTable = "Sales_Trip_Planner_POC-Log_Shp";
    ODataKeyFields = "SystemId";
    ModifyAllowed = true;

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
                field(noOfTripsEquipment; Rec."No. of Trips/Equipment")
                {
                    Caption = 'No. of Trips/Equipment';
                }
                field(shipToParty; Rec."Ship to Party")
                {
                    Caption = 'Ship to Party';
                }
                field(contractNo; Rec."Contract No.")
                {
                    Caption = 'Contract No.';
                }
                field(callOffNo; Rec."Call-Off No.")
                {
                    Caption = 'Call-Off No.';
                }
                field("OrderType"; "Order Type")
                {
                    Caption = 'Order Type';
                }
                field(salesOrderNo; Rec."Sales Order No.")
                {
                    Caption = 'Sales Order No.';
                }
                field(salesOrderLineNo; Rec."Sales Order Line No.")
                {
                    Caption = 'Sales Order Line No.';
                }
                field(blanketOrderLineNo; Rec."Blanket Order Line No.")
                {
                    Caption = 'Blanket Order Line No.';
                }
                field(entryNo; Rec."Entry No.")
                {
                    Caption = 'Entry No.';
                }
                field(customerPONo; Rec."Customer PO No.")
                {
                    Caption = 'Customer PO No.';
                }
                field(hsCode; Rec."HS Code")
                {
                    Caption = 'HS Code';
                }
                field(description; Rec.Description)
                {
                    Caption = 'Description';
                }
                field(description2; Rec."Description 2 ")
                {
                    Caption = 'Description 2 ';
                }
                field(productType; Rec."Product Type")
                {
                    Caption = 'Product Type';
                }
                field(packagingDescription; Rec."Packaging Description ")
                {
                    Caption = 'Packaging Description ';
                }
                field(quantityToLoad; Rec."Quantity to Load")
                {
                    Caption = 'Quantity to Load';
                }
                // New filed // TMY // ADARSH // 04-03-25
                field("BulkshipQtyLoaded"; "Bulkship Qty Loaded") { }
                // New filed // TMY // ADARSH // 04-03-25

                field(contractRequestedQuantity; Rec."Contract/Requested Quantity")
                {
                    Caption = 'Contract/Requested Quantity';
                }
                field(deliveredQuantity; Rec."Delivered Quantity")
                {
                    Caption = 'Delivered Quantity';
                }
                field(undeliveredQuantity; Rec."Undelivered Quantity")
                {
                    Caption = 'Undelivered Quantity';
                }
                field(loadingLocation; Rec."Loading Location")
                {
                    Caption = 'Loading Location';
                }

                field("Bin_Code"; rec."Bin Code")
                {
                    Caption = 'BIN Code';
                }
                field(bulkers; Rec.Bulkers)
                {
                    Caption = 'Bulkers';
                }
                field(fjbTankNo; Rec."FJB Tank No.")
                {
                    Caption = 'FJB Tank No.';
                }
                field(mpobStatus; Rec."MPOB Status ")
                {
                    Caption = 'MPOB Status ';
                }
                field(transporter; Rec.Transporter)
                {
                    Caption = 'Transporter';
                }
                field("Feeder_Vessel"; "Feeder Vessel")
                {

                }
                field(vehicleEquipmentNo; Rec."Vehicle/Equipment No.")
                {
                    Caption = 'Vehicle/Equipment No.';
                }
                field(sealNo; Rec."Seal No.")
                {
                    Caption = 'Seal No.';
                }
                field(tripsArrangement; Rec."Trips Arrangement ")
                {
                    Caption = 'Trips Arrangement ';
                }
                field(forwardingAgent; Rec."Forwarding Agent")
                {
                    Caption = 'Forwarding Agent';
                }
                field(piStatus; Rec."PI Status")
                {
                    Caption = 'PI Status';
                }
                field(k2No; Rec."K2 No.")
                {
                    Caption = 'K2 No.';
                }
                field(dateReceiptOriginalK2; Rec."Date Receipt Original K2")
                {
                    Caption = 'Date Receipt Original K2';
                }
                field(ccpAgent; Rec."CCP Agent")
                {
                    Caption = 'CCP Agent';
                }
                field(ccpNoStatus; Rec."CCP No. Status")
                {
                    Caption = 'CCP No. Status';
                }
                field(financeApprovalStatus; Rec."Finance Approval Status")
                {
                    Caption = 'Finance Approval Status';
                }
                field(salesCostingTransServ; Rec."Sales Costing (Trans&Serv)")
                {
                    Caption = 'Sales Costing (Transport & Service)';
                }
                field(estimatedCostingTransServ; Rec."Estimated Costing (Trans&Serv)")
                {
                    Caption = 'Estimated Costing (Transport & Service)';
                }
                field(actualCosting; Rec."Actual Costing ")
                {
                    Caption = 'Actual Costing ';
                }
                field(wbTicketNo; Rec."WB Ticket No.")
                {
                    Caption = 'WB Ticket No.';
                }
                field(actualDateTruckIn; Rec."Actual Date Truck In")
                {
                    Caption = 'Actual Date Truck In';
                }
                field(dateLoaded; Rec."Date Loaded")
                {
                    Caption = 'Date Loaded';
                }
                field(actualDateTruckOut; Rec."Actual Date Truck Out")
                {
                    Caption = 'Actual Date Truck Out';
                }
                field(plannedDateTruckIn; Rec."Planned Date Truck In")
                {
                    Caption = 'Planned Date Truck In';
                }
                field(plannedDateTruckOut; Rec."Planned Date Truck Out")
                {
                    Caption = 'Planned Date Truck Out';
                }
                field(quantityLoaded; Rec."Quantity Loaded")
                {
                    Caption = 'Quantity Loaded';
                }
                field("QuantityBase"; "Quantity (Base)")
                {

                }
                field(preAdviseStatusToFrwdAgt; Rec."Pre-Advise Status to Frwd Agt")
                {
                    Caption = 'Pre-Advise Status to Forwarding Agent';
                }
                field(vgmCutOffTime; Rec."VGM Cut Off Time")
                {
                    Caption = 'VGM Cut Off Time';
                }
                field(vgmStatusToPortOrFrwdAgt; Rec."VGM Status to Port or Frwd Agt")
                {
                    Caption = 'VGM Status to Port or Forwarding Agent';
                }
                field(vgmStatusToCarrOrFrhtAgt; Rec."VGM Status to Carr or Frht Agt")
                {
                    Caption = 'VGM Status to Carrier or Freight Agent';
                }
                field(flexibagTareWeight; Rec."Flexibag Tare Weight")
                {
                    Caption = 'Flexibag Tare Weight';
                }
                field("EquipmentTareWeightKg";"Equipment Tare Weight(kg)"){
                    
                }
                field("ProductNetWeight"; "Product Net Weight")
                {

                }
                field("ProductGrossWeight"; "Product Gross Weight")
                {

                }
                field(grossWeight; Rec."Gross Weight")
                {
                    Caption = 'Gross Weight';
                }
                field(netWeight; Rec."Net Weight")
                {
                    Caption = 'Net Weight';
                }
                field(tareWeight; Rec."Tare Weight")
                {
                    Caption = 'Tare Weight';
                }
                field(noOfPallets; Rec."No. of Pallets")
                {
                    Caption = 'No. of Pallets';
                }
                field(Palatalized;Palatalized){}
                field(noOfPackages; Rec."No. of Packages")
                {
                    Caption = 'No. of Packages';
                }
                field(equipmentType; Rec."Equipment Type")
                {
                    Caption = 'Equipment Type';
                }
                field(bookingNo; Rec."Booking No.")
                {
                    Caption = 'Booking No.';
                }
                field(bookingLineNo; Rec."Booking Line No.")
                {
                    Caption = 'Booking Line No.';
                }
                // TMY /ADARSH / 17-4-24
                field("PACKEDITEM"; "PACKED ITEM")
                {
                    Caption = 'Packed Item';
                }
                field("Itemno"; rec."Item no.")
                {
                    Caption = 'Item No.';
                }

                field("UnitofMeasureCode"; rec."Unit of Measure Code")
                {
                    Caption = 'Unit of Measure Code';
                }
                field("BaseunitofMeasure"; "Base unit of Measure")
                {

                }
                field("POC_UOM"; "POC UOM")
                {

                }
                field("ShipmentMethodCode"; rec."Shipment Method Code")
                {
                    Caption = 'Shipment Method Code';
                }

                field("SelltoCustomerNo"; rec."Sell-to Customer No.")
                {
                    Caption = 'Sell-to Customer No.';

                }
                field("BilltoAddress"; rec."Bill-to Address")
                {
                    Caption = 'Bill-to Address';
                }
                field("BilltoAddress2"; rec."Bill-to Address 2")
                {
                    Caption = 'Bill-to Address 2)';
                }
                field(City; City)
                {

                }
                field("Country"; "Country Name")
                {

                }
                field("BilltoPostCode"; rec."Bill-to Post Code")
                {
                    Caption = 'Bill-to Post Code';
                }

                field("SelltoCountryRegionCode"; rec."Sell-to Country/Region Code")
                {
                    Caption = 'Sell-to Country/Region Code';
                }
                field("DocumentNo"; rec."Document No.")
                {
                    Caption = 'Document No.';
                }
                field("LineNo"; rec."Line No.")
                {
                    Caption = 'Sales Trip Line No.';
                }
                field(Type; rec.Type)
                {
                    Caption = 'Type';
                }
                field("CarrierRefBookingNo"; rec."Carrier Ref. Booking No.")
                {
                    Caption = 'Carrier Ref. Booking No.';
                }
                field("FinalDestination"; rec."Final Destination")
                {
                    Caption = 'Final Destination';
                }
                //TMY /AYAN / 131124 / BUG380 - adding this two new field in api. 
                field(finalDestinationDescription; Rec."Final Destination Description")
                {
                    Caption = 'Final Destination Description';
                }
                field(finalDestinationCountry; Rec."Final Destination Country")
                {
                    Caption = 'Final Destination Country';
                }
                field("PortOfLoading"; rec."Port Of Loading")
                {
                    Caption = 'Port of Loading';
                }
                field("RSPOCertificationNo"; rec."RSPO Certification No.")
                {

                }
                field("RSPOExpiryDate"; rec."RSPO Expiry Date")
                {

                }
                field("VesselClosingRmksETDdate"; rec."Vessel Closing Rmks (ETD date)")
                {
                    Caption = 'Vessel Closing Rmks (ETD date)';
                }
                field("CargoReadinessDate"; rec."Cargo Readiness Date")
                {
                    Caption = 'Cargo Readiness Date';
                }
                field("PPDEstGrossWeight"; rec."PPD Est Gross Weight")
                {
                    Caption = 'PPD Est Gross Weight';
                }
                field("DeliveryNumber"; rec."Delivery Number")
                {
                    Caption = 'Delivery Number';
                }
                field("CompletelyShipped"; rec."Completely Shipped")
                {

                }
                field("WBStatus"; rec."WB Status")
                {

                }


                field(systemCreatedAt; Rec.SystemCreatedAt)
                {
                    Caption = 'SystemCreatedAt';
                }
                field(systemCreatedBy; Rec.SystemCreatedBy)
                {
                    Caption = 'SystemCreatedBy';
                }
                field(systemId; Rec.SystemId)
                {
                    Caption = 'SystemId';
                }
                field(systemModifiedAt; Rec.SystemModifiedAt)
                {
                    Caption = 'SystemModifiedAt';
                }
                field(systemModifiedBy; Rec.SystemModifiedBy)
                {
                    Caption = 'SystemModifiedBy';
                }
            }
        }

    }
    var
        MarkingDetail1: Text[100];
        MarkingDetail2: Text[100];
        MarkingDetail3: Text[100];
        MarkingDetail4: Text[100];

        MarkingValue1: text[100];
        MarkingValue2: text[100];
        MarkingValue3: text[100];
        MarkingValue4: text[100];

        MarkingLineNo1: integer;
        MarkingLineNo2: Integer;
        MarkingLineNo3: Integer;
        MarkingLineNo4: Integer;

    // [ServiceEnabled]
    // [Scope('Cloud')]
    // procedure insertFromAPItoWH()
    // begin
    //     rec.InsertFromAPI();
    // end;
}


