page 50015 "Purchase Trip Planner API"
{
    APIGroup = 'poc';
    APIPublisher = 'tecsa';
    APIVersion = 'v1.0';
    Caption = 'purchaseTripPlannerAPI';
    DelayedInsert = true;
    EntityName = 'purchaseTripPlanner';
    EntitySetName = 'purchaseTripPlanners';
    PageType = API;
    SourceTable = "PurchaseTripPlanner_POC-Purch";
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
                field(noOfTripsEquipment; Rec."No. of Trips/ Equipment")
                {
                    Caption = 'No. of Trips/ Equipment';
                }
                field(receiveFrom; Rec."Receive From")
                {
                    Caption = 'Receive From(Address 1)';
                }
                field(contractNo; Rec."Contract No")
                {
                    Caption = 'Contract/Blanket PO No.';
                }
                field(callOffNo; Rec."Call Off No")
                {
                    Caption = 'Call Off No';
                }
                field(purchaseOrderNo; Rec."Purchase Order No.")
                {
                    Caption = 'Purchase Order No.';
                }
                field(purchaseOrderLineNo; Rec."Purchase Order Line No.")
                {
                    Caption = 'Purchase Order Line No.';
                }
                field(blanketPurchaseLineNo; Rec."Blanket Purchase Line No.")
                {
                    Caption = 'Blanket Purchase Order Line No.';
                }
                field(entryNo; Rec."Entry No")
                {
                    Caption = 'Entry No';
                }
                field(vendorPONo; Rec."Vendor PO No.")
                {
                    Caption = 'Vendor PO No.';
                }
                field(hsCode; Rec."HS Code")
                {
                    Caption = 'HS Code';
                }
                field(description; Rec.Description)
                {
                    Caption = 'Description';
                }
                field(description2; Rec."Description 2")
                {
                    Caption = 'Description 2';
                }
                field(productType; Rec."Product Type")
                {
                    Caption = 'Product Type';
                }
                field(packagingDescription; Rec."Packaging Description")
                {
                    Caption = 'Packaging Description';
                }
                field(quantityToUnLoad; Rec."Quantity to Un-load")
                {
                    Caption = 'Quantity to Un-load';
                }
                field(unitsOfPackages; Rec."Units of Packages")
                {
                    Caption = 'Units of Packages';
                }
                field(contractRequestedQuantity; Rec."Contract/  Requested Quantity")
                {
                    Caption = 'Contract/  Requested Quantity';
                }
                field(deliveredQuantity; Rec."Delivered Quantity")
                {
                    Caption = 'Delivered Quantity';
                }
                field(undeliveredQuantity; Rec."Undelivered Quantity")
                {
                    Caption = 'Undelivered Quantity';
                }
                field(unloadingLocation; Rec."Unloading Location")
                {
                    Caption = 'Unloading Location';
                }
                field(bulkers; Rec.Bulkers)
                {
                    Caption = 'Bulkers';
                }
                field(fjbTankNo; Rec."FJB Tank No")
                {
                    Caption = 'FJB Tank No';
                }
                field(mpobStatus; Rec."MPOB Status")
                {
                    Caption = 'MPOB Status';
                }
                field(transporter; Rec.Transporter)
                {
                    Caption = 'Transporter';
                }
                field(vehicleEquipmentNo; Rec."Vehicle/ Equipment No")
                {
                    Caption = 'Vehicle/ Equipment No';
                }
                field(sealNo; Rec."Seal No")
                {
                    Caption = 'Seal No';
                }
                field(tripsArrangement; Rec."Trips Arrangement")
                {
                    Caption = 'Trips Arrangement';
                }
                field(forwardingAgent; Rec."Forwarding Agent")
                {
                    Caption = 'Forwarding Agent';
                }
                field(piStatus; Rec."PI Status")
                {
                    Caption = 'PI Status';
                }
                field(k2No; Rec."K2 No")
                {
                    Caption = 'K2 No';
                }
                field(dateReceiptOriginalK2; Rec."Date Receipt Original K2")
                {
                    Caption = 'Date Receipt Original K2';
                }
                field(ccpAgent; Rec."CCP Agent")
                {
                    Caption = 'CCP Agent';
                }
                field(ccpNoStatus; Rec."CCP No Status")
                {
                    Caption = 'CCP No Status';
                }
                field(financeApprovalStatus; Rec."Finance Approval Status")
                {
                    Caption = 'Finance Approval Status';
                }
                field(purchCostingTrnsprtService; Rec."PurchCosting(Trnsprt&Service)")
                {
                    Caption = 'Purchase Costing (Transport & Service)';
                }
                field(estimatedCostingTrnsprtSrvc; Rec."EstimatedCosting(Trnsprt&Srvc)")
                {
                    Caption = 'Estimated Costing (Transport & Service)';
                }
                field(actualCosting; Rec."Actual Costing ")
                {
                    Caption = 'Actual Costing ';
                }
                field(wbTicketNo; Rec."WB Ticket No")
                {
                    Caption = 'WB Ticket No';
                }
                field(actualDateTruckIn; Rec."Actual Date Truck in")
                {
                    Caption = 'Actual Date Truck in';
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
                field(preAdviseStatustoForwardAgent; Rec."Pre-AdviseStatustoForwardAgent")
                {
                    Caption = 'Pre-Advise Status to Forwarding Agent';
                }
                field(vgmCutOffTime; Rec."VGM Cut Off Time")
                {
                    Caption = 'VGM Cut Off Time';
                }
                field(vgmStatustoPortForwardAgent; Rec."VGMStatustoPort/ForwardAgent")
                {
                    Caption = 'VGM Status to Port or Forwarding Agent';
                }
                field(vgmStatustoCarrierFreightAgnt; Rec."VGMStatustoCarrier/FreightAgnt")
                {
                    Caption = 'VGM Status to Carrier or Freight Agent';
                }
                field(flexibagTareWeight; Rec."Flexibag Tare Weight")
                {
                    Caption = 'Flexibag Tare Weight';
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
                field(noOfPackages; Rec."No. of Packages")
                {
                    Caption = 'No. of Packages';
                }
                field(equipmentType; Rec."Equipment Type")
                {
                    Caption = 'Equipment Type';
                }
                field(address2; Rec."Address 2")
                {
                    Caption = 'Address 2';
                }
                field(city; Rec.City)
                {
                    Caption = 'City';
                }
                field(state; Rec.State)
                {
                    Caption = 'State';
                }
                field(postcode; Rec.Postcode)
                {
                    Caption = 'Postcode';
                }
                field(binCode; Rec."Bin Code")
                {
                    Caption = 'Bin Code';
                }
                field(release; Rec.Release)
                {
                    Caption = 'Release';
                }
                field(status; Rec.Status)
                {
                    Caption = 'Status';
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
}
