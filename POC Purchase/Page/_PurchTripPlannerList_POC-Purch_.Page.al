page 50709 "PurchTripPlannerList_POC-Purch"
{
    // ApplicationArea = All;
    Caption = 'Purchase Trip Planner List';
    PageType = List;
    SourceTable = "PurchaseTripPlanner_POC-Purch";
    UsageCategory = Administration;
    // Editable = false;
    Editable = true;
    
    //SourceTableView = sorting("Call Off No", "Entry No") where(Release = filter(true));

    layout
    {
        area(content)
        {
            repeater(General)
            {
                field("No. of Trips/ Equipment"; Rec."No. of Trips/ Equipment")
                {
                    ToolTip = 'Specifies the value of the No. of Trips/ Equipment field.';
                    ApplicationArea = All;
                }
                field("Receive From"; Rec."Receive From")
                {
                    ToolTip = 'Specifies the value of the Receive From field.';
                    ApplicationArea = All;
                }
                field("Contract No"; Rec."Contract No")
                {
                    ToolTip = 'Specifies the value of the Contract No field.';
                    ApplicationArea = All;
                }
                field("Call Off No"; Rec."Call Off No")
                {
                    ToolTip = 'Specifies the value of the Call Off No field.';
                    ApplicationArea = All;
                }
                field("Purchase Order No."; Rec."Purchase Order No.")
                {
                    ToolTip = 'Specifies the value of the Purchase Order No. field.';
                    ApplicationArea = All;
                }
                field("Purchase Order Line No."; Rec."Purchase Order Line No.")
                {
                    ToolTip = 'Specifies the value of the Purchase Order Line No. field.';
                    ApplicationArea = All;
                }
                field("Blanket Purchase Line No."; Rec."Blanket Purchase Line No.")
                {
                    ToolTip = 'Specifies the value of the Blanket Purchase Order Line No. field.';
                    ApplicationArea = All;
                }
                field("Entry No"; Rec."Entry No")
                {
                    ToolTip = 'Specifies the value of the Entry No field.';
                    ApplicationArea = All;
                }
                field("Vendor PO No."; Rec."Vendor PO No.")
                {
                    ToolTip = 'Specifies the value of the Vendor PO No. field.';
                    ApplicationArea = All;
                }
                field("HS Code"; Rec."HS Code")
                {
                    ToolTip = 'Specifies the value of the HS Code field.';
                    ApplicationArea = All;
                }
                field(Description; Rec.Description)
                {
                    ToolTip = 'Specifies the value of the Description field.';
                    ApplicationArea = All;
                }
                field("Description 2"; Rec."Description 2")
                {
                    ToolTip = 'Specifies the value of the Description 2 field.';
                    ApplicationArea = All;
                }
                field("Product Type"; Rec."Product Type")
                {
                    ToolTip = 'Specifies the value of the Product Type field.';
                    ApplicationArea = All;
                }
                field("Packaging Description"; Rec."Packaging Description")
                {
                    ToolTip = 'Specifies the value of the Packaging Description field.';
                    ApplicationArea = All;
                }
                field("Quantity to Un-load"; Rec."Quantity to Un-load")
                {
                    ToolTip = 'Specifies the value of the Quantity to Un-load field.';
                    ApplicationArea = All;
                }
                field("Units of Packages"; Rec."Units of Packages")
                {
                    ToolTip = 'Specifies the value of the Units of Packages field.';
                    ApplicationArea = All;
                }
                field("Contract/  Requested Quantity"; Rec."Contract/  Requested Quantity")
                {
                    ToolTip = 'Specifies the value of the Contract/  Requested Quantity field.';
                    ApplicationArea = All;
                }
                field("Delivered Quantity"; Rec."Delivered Quantity")
                {
                    ToolTip = 'Specifies the value of the Delivered Quantity field.';
                    ApplicationArea = All;
                }
                field("Undelivered Quantity"; Rec."Undelivered Quantity")
                {
                    ToolTip = 'Specifies the value of the Undelivered Quantity field.';
                    ApplicationArea = All;
                }
                field("Unloading Location"; Rec."Unloading Location")
                {
                    ToolTip = 'Specifies the value of the Unlooading Location field.';
                    ApplicationArea = All;
                }
                field(Bulkers; Rec.Bulkers)
                {
                    ToolTip = 'Specifies the value of the Bulkers field.';
                    ApplicationArea = All;
                }
                field("FJB Tank No"; Rec."FJB Tank No")
                {
                    ToolTip = 'Specifies the value of the FJB Tank No field.';
                    ApplicationArea = All;
                }
                field("MPOB Status"; Rec."MPOB Status")
                {
                    ToolTip = 'Specifies the value of the MPOB Status field.';
                    ApplicationArea = All;
                }
                field(Transporter; Rec.Transporter)
                {
                    ToolTip = 'Specifies the value of the Transporter field.';
                    ApplicationArea = All;
                }
                field("Vehicle/ Equipment No"; Rec."Vehicle/ Equipment No")
                {
                    ToolTip = 'Specifies the value of the Vehicle/ Equipment No field.';
                    ApplicationArea = All;
                }
                field("Seal No"; Rec."Seal No")
                {
                    ToolTip = 'Specifies the value of the Seal No field.';
                    ApplicationArea = All;
                }
                field("Trips Arrangement"; Rec."Trips Arrangement")
                {
                    ToolTip = 'Specifies the value of the Trips Arrangement field.';
                    ApplicationArea = All;
                }
                field("Forwarding Agent"; Rec."Forwarding Agent")
                {
                    ToolTip = 'Specifies the value of the Forwarding Agent field.';
                    ApplicationArea = All;
                }
                field("PI Status"; Rec."PI Status")
                {
                    ToolTip = 'Specifies the value of the PI Status field.';
                    ApplicationArea = All;
                }
                field("K2 No"; Rec."K2 No")
                {
                    ToolTip = 'Specifies the value of the K2 No field.';
                    ApplicationArea = All;
                }
                field("Date Receipt Original K2"; Rec."Date Receipt Original K2")
                {
                    ToolTip = 'Specifies the value of the Date Receipt Original K2 field.';
                    ApplicationArea = All;
                }
                field("CCP Agent"; Rec."CCP Agent")
                {
                    ToolTip = 'Specifies the value of the CCP Agent field.';
                    ApplicationArea = All;
                }
                field("CCP No Status"; Rec."CCP No Status")
                {
                    ToolTip = 'Specifies the value of the CCP No Status field.';
                    ApplicationArea = All;
                }
                field("Finance Approval Status"; Rec."Finance Approval Status")
                {
                    ToolTip = 'Specifies the value of the Finance Approval Status field.';
                    ApplicationArea = All;
                }
                field("PurchCosting(Trnsprt&Service)"; Rec."PurchCosting(Trnsprt&Service)")
                {
                    ToolTip = 'Specifies the value of the Purchase Costing (Transport & Service) field.';
                    ApplicationArea = All;
                }
                field("EstimatedCosting(Trnsprt&Srvc)"; Rec."EstimatedCosting(Trnsprt&Srvc)")
                {
                    ToolTip = 'Specifies the value of the Estimated Costing (Transport & Service) field.';
                    ApplicationArea = All;
                }
                field("Actual Costing "; Rec."Actual Costing ")
                {
                    ToolTip = 'Specifies the value of the Actual Costing  field.';
                    ApplicationArea = All;
                }
                field("WB Ticket No"; Rec."WB Ticket No")
                {
                    ToolTip = 'Specifies the value of the WB Ticket No field.';
                    ApplicationArea = All;
                }
                field("Actual Date Truck in"; Rec."Actual Date Truck in")
                {
                    ToolTip = 'Specifies the value of the Actual Date Truck in field.';
                    ApplicationArea = All;
                }
                field("Date Loaded"; Rec."Date Loaded")
                {
                    ToolTip = 'Specifies the value of the Date Loaded field.';
                    ApplicationArea = All;
                }
                field("Actual Date Truck Out"; Rec."Actual Date Truck Out")
                {
                    ToolTip = 'Specifies the value of the Actual Date Truck Out field.';
                    ApplicationArea = All;
                }
                field("Planned Date Truck In"; Rec."Planned Date Truck In")
                {
                    ToolTip = 'Specifies the value of the Planned Date Truck In field.';
                    ApplicationArea = All;
                }
                field("Planned Date Truck Out"; Rec."Planned Date Truck Out")
                {
                    ToolTip = 'Specifies the value of the Planned Date Truck Out field.';
                    ApplicationArea = All;
                }
                field("Quantity Loaded"; Rec."Quantity Loaded")
                {
                    ToolTip = 'Specifies the value of the Quantity Loaded field.';
                    ApplicationArea = All;
                }
                field("Pre-AdviseStatustoForwardAgent"; Rec."Pre-AdviseStatustoForwardAgent")
                {
                    ToolTip = 'Specifies the value of the Pre-Advise Status to Forwarding Agent field.';
                    ApplicationArea = All;
                }
                field("VGM Cut Off Time"; Rec."VGM Cut Off Time")
                {
                    ToolTip = 'Specifies the value of the VGM Cut Off Time field.';
                    ApplicationArea = All;
                }
                field("VGMStatustoPort/ForwardAgent"; Rec."VGMStatustoPort/ForwardAgent")
                {
                    ToolTip = 'Specifies the value of the VGM Status to Port or Forwarding Agent field.';
                    ApplicationArea = All;
                }
                field("VGMStatustoCarrier/FreightAgnt"; Rec."VGMStatustoCarrier/FreightAgnt")
                {
                    ToolTip = 'Specifies the value of the VGM Status to Carrier or Freight Agent field.';
                    ApplicationArea = All;
                }
                field("Flexibag Tare Weight"; Rec."Flexibag Tare Weight")
                {
                    ToolTip = 'Specifies the value of the Flexibag Tare Weight field.';
                    ApplicationArea = All;
                }
                field("Gross Weight"; Rec."Gross Weight")
                {
                    ToolTip = 'Specifies the value of the Gross Weight field.';
                    ApplicationArea = All;
                }
                field("Net Weight"; Rec."Net Weight")
                {
                    ToolTip = 'Specifies the value of the Net Weight field.';
                    ApplicationArea = All;
                }
                field("Tare Weight"; Rec."Tare Weight")
                {
                    ToolTip = 'Specifies the value of the Tare Weight field.';
                    ApplicationArea = All;
                }
                field("No. of Pallets"; Rec."No. of Pallets")
                {
                    ToolTip = 'Specifies the value of the No. of Pallets field.';
                    ApplicationArea = All;
                }
                field("No. of Packages"; Rec."No. of Packages")
                {
                    ToolTip = 'Specifies the value of the No. of Packages field.';
                    ApplicationArea = All;
                }
                field("Equipment Type"; Rec."Equipment Type")
                {
                    ToolTip = 'Specifies the value of the Equipment Type field.';
                    ApplicationArea = All;
                }
                field(SystemCreatedAt; Rec.SystemCreatedAt)
                {
                    ToolTip = 'Specifies the value of the SystemCreatedAt field.';
                    ApplicationArea = All;
                }
                field(SystemCreatedBy; Rec.SystemCreatedBy)
                {
                    ToolTip = 'Specifies the value of the SystemCreatedBy field.';
                    ApplicationArea = All;
                }
                field(SystemId; Rec.SystemId)
                {
                    ToolTip = 'Specifies the value of the SystemId field.';
                    ApplicationArea = All;
                }
                field(SystemModifiedAt; Rec.SystemModifiedAt)
                {
                    ToolTip = 'Specifies the value of the SystemModifiedAt field.';
                    ApplicationArea = All;
                }
                field(SystemModifiedBy; Rec.SystemModifiedBy)
                {
                    ToolTip = 'Specifies the value of the SystemModifiedBy field.';
                    ApplicationArea = All;
                }
            }
        }
    }
    actions
    {

        area(Processing)
        {
            action("Show Document")
            {
                ApplicationArea = All;
                Caption = 'Show Call-Off Document';
                Image = Document;
                Promoted = true;
                PromotedCategory = Process;
                PromotedIsBig = true;

                trigger OnAction()
                var
                    CallOff: Record "PurchaseCall-offHdr_POC-Purch";
                    CallOffCard: Page "PurchaseCall-offCard_POC-Purch";
                begin
                    CallOff.SetRange("Call-off No.", Rec."Call Off No");
                    if CallOff.FindFirst() then begin
                        CallOffCard.SetRecord(CallOff);
                        CallOffCard.Run;
                    end;
                end;
            }
        }
    }
}
