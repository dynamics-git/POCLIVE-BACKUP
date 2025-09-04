page 50252 "Booking List_POC-Log_Shp"
{
    ApplicationArea = All;
    Caption = 'Booking List';
    PageType = List;
    SourceTable = "Booking Header_POC-Log_Shp";
    UsageCategory = Administration;
    CardPageId = "Booking Card_POC-Log_Shp";
    Editable = false;
    InsertAllowed = false;


    layout
    {
        area(content)
        {
            repeater(General)
            {
                field("Booking No."; Rec."Booking No.")
                {
                    ToolTip = 'Specifies the value of the Booking No. field.';
                    ApplicationArea = All;
                }
                field("Blanket Sales Order No."; rec."Blanket Sales Order No.")
                {
                    Caption = 'Blanket Order No.';
                }
                field("Booking Date"; Rec."Booking Date")
                {
                    ToolTip = 'Specifies the value of the Booking Date field.';
                    ApplicationArea = All;
                }
                field("Total Quantity"; Rec."Total Quantity")
                {
                    ToolTip = 'Specifies the value of the Total Quantity field.';
                    ApplicationArea = All;
                }
                field("Freight Costing (per Eqpmnt)"; Rec."Freight Costing (per Eqpmnt)")
                {
                    ToolTip = 'Specifies the value of the Freight Costing (per Eqpmnt) field.';
                    ApplicationArea = All;
                }
                field("Carrier Booking No."; Rec."Carrier Booking No.")
                {
                    ToolTip = 'Specifies the value of the Carrier Booking No. field.';
                    ApplicationArea = All;
                }
                field("Agent Booking No."; Rec."Agent Booking No.")
                {
                    ToolTip = 'Specifies the value of the Agent Booking No. field.';
                    ApplicationArea = All;
                }
                field("Carrier "; Rec."Carrier ")
                {
                    ToolTip = 'Specifies the value of the Carrier  field.';
                    ApplicationArea = All;
                }
                field("Agent "; Rec."Agent ")
                {
                    ToolTip = 'Specifies the value of the Agent  field.';
                    ApplicationArea = All;
                }
                field("Port of Loading"; Rec."Port of Loading")
                {
                    ToolTip = 'Specifies the value of the Port of Loading field.';
                    ApplicationArea = All;
                }
                field("Port of Discharge"; Rec."Port of Discharge")
                {
                    ToolTip = 'Specifies the value of the Port of Discharge field.';
                    ApplicationArea = All;
                }
                field("Final Destination"; Rec."Final Destination")
                {
                    ToolTip = 'Specifies the value of the Final Destination field.';
                    ApplicationArea = All;
                }
                field("Vessel Closing"; Rec."Vessel Closing")
                {
                    ToolTip = 'Specifies the value of the Vessel Closing field.';
                    ApplicationArea = All;
                }
                field("Vessel Closing Rmks (ETD date)"; Rec."Vessel Closing Rmks (ETD date)")
                {
                    ToolTip = 'Specifies the value of the Vessel Closing Remarks (ETD date) field.';
                    ApplicationArea = All;
                }
                field("Vessel ETA"; Rec."Vessel ETA")
                {
                    ToolTip = 'Specifies the value of the Vessel ETA field.';
                    ApplicationArea = All;
                }
                field("Vessel Closing (Port System)"; Rec."Vessel Closing (Port System)")
                {
                    ToolTip = 'Specifies the value of the Vessel Closing (Port System) field.';
                    ApplicationArea = All;
                }
                field("Vessel ETA (Port System)"; Rec."Vessel ETA (Port System)")
                {
                    ToolTip = 'Specifies the value of the Vessel ETA (Port System) field.';
                    ApplicationArea = All;
                }
                field("ETA Port of Loading"; Rec."ETA Port of Loading")
                {
                    ToolTip = 'Specifies the value of the ETA Port of Loading field.';
                    ApplicationArea = All;
                }
                field("SI Cut-off"; Rec."SI Cut-off")
                {
                    ToolTip = 'Specifies the value of the SI Cut-off field.';
                    ApplicationArea = All;
                }
                field("BL/AMS/ENS Cut-off"; Rec."BL/AMS/ENS Cut-off")
                {
                    ToolTip = 'Specifies the value of the BL/AMS/ENS Cut-off field.';
                    ApplicationArea = All;
                }
                field("VGM Cut-off"; Rec."VGM Cut-off")
                {
                    ToolTip = 'Specifies the value of the VGM Cut-off field.';
                    ApplicationArea = All;
                }
                field("Transshipment Date"; Rec."Transshipment Date")
                {
                    ToolTip = 'Specifies the value of the Transshipment Date field.';
                    ApplicationArea = All;
                }
                field("ETA Port of Dis/Final Des"; Rec."ETA Port of Dis/Final Des")
                {
                    ToolTip = 'Specifies the value of the ETA Port of Discharge/Final Destination field.';
                    ApplicationArea = All;
                }
                field("Reason of Delay"; Rec."Reason of Delay")
                {
                    ToolTip = 'Specifies the value of the Reason of Delay field.';
                    ApplicationArea = All;
                }
                field("Booking Status"; Rec."Booking Status")
                {
                    ToolTip = 'Specifies the value of the Booking Status field.';
                    ApplicationArea = All;
                }
                field("Call-Off ID"; Rec."Call-Off ID")
                {
                    ToolTip = 'Specifies the value of the Call-Off ID field.';
                    ApplicationArea = All;
                }

                field("Sales Order No."; Rec."Sales Order No.")
                {
                    ToolTip = 'Specifies the value of the Sales Order No. field.';
                    ApplicationArea = All;
                }
                field("Sales Line No."; Rec."Sales Line No.")
                {
                    ToolTip = 'Specifies the value of the Sales Line No. field.';
                    ApplicationArea = All;
                }

                field("Date Received File"; Rec."Date Received File")
                {
                    ToolTip = 'Specifies the value of the Date Received File field.';
                    ApplicationArea = All;
                }
                field(Orderline; Rec.Orderline)
                {
                    ToolTip = 'Specifies the value of the Orderline field.';
                    ApplicationArea = All;
                }
                field("Orderline Status"; Rec."Orderline Status")
                {
                    ToolTip = 'Specifies the value of the Orderline Status field.';
                    ApplicationArea = All;
                }
                field("Plan Truck In Date"; Rec."Plan Truck In Date")
                {
                    ToolTip = 'Specifies the value of the Plan Truck In Date field.';
                    ApplicationArea = All;
                }
                field("Plan Truck Out Date"; Rec."Plan Truck Out Date")
                {
                    ToolTip = 'Specifies the value of the Plan Truck Out Date field.';
                    ApplicationArea = All;
                }
                field("Cargo Readiness Status"; Rec."Cargo Readiness Status")
                {
                    ToolTip = 'Specifies the value of the Cargo Readiness Status field.';
                    ApplicationArea = All;
                }
                field("Cargo Readiness Date"; Rec."Cargo Readiness Date")
                {
                    ToolTip = 'Specifies the value of the Cargo Readiness Date field.';
                    ApplicationArea = All;
                }
                field("Cargo Location"; Rec."Cargo Location")
                {
                    ToolTip = 'Specifies the value of the Cargo Location field.';
                    ApplicationArea = All;
                }
                field("Balance Vehicle To Truck In"; Rec."Balance Vehicle To Truck In")
                {
                    ToolTip = 'Specifies the value of the Balance Vehicle To Truck In field.';
                    ApplicationArea = All;
                }
                field("Balance Vehicle To Truck Out"; Rec."Balance Vehicle To Truck Out")
                {
                    ToolTip = 'Specifies the value of the Balance Vehicle To Truck Out field.';
                    ApplicationArea = All;
                }
                field("Haulage Company"; Rec."Haulage Company")
                {
                    ToolTip = 'Specifies the value of the Haulage Company field.';
                    ApplicationArea = All;
                }
                field("Haulage Booking Status"; Rec."Haulage Booking Status")
                {
                    ToolTip = 'Specifies the value of the Haulage Booking Status field.';
                    ApplicationArea = All;
                }
                field("Feeder Vessel"; Rec."Feeder Vessel")
                {
                    ToolTip = 'Specifies the value of the Feeder Vessel field.';
                    ApplicationArea = All;
                }
                field("Mother Vessel"; Rec."Mother Vessel")
                {
                    ToolTip = 'Specifies the value of the Mother Vessel field.';
                    ApplicationArea = All;
                }
                field(Surveyor; Rec.Surveyor)
                {
                    ToolTip = 'Specifies the value of the Surveyor field.';
                    ApplicationArea = All;
                }
                field("Ocean Freight"; Rec."Ocean Freight")
                {
                    ToolTip = 'Specifies the value of the Ocean Freight field.';
                    ApplicationArea = All;
                }
                field(Insurance; Rec.Insurance)
                {
                    ToolTip = 'Specifies the value of the Insurance field.';
                    ApplicationArea = All;
                }
                field("PI Date"; Rec."PI Date")
                {
                    ToolTip = 'Specifies the value of the PI Date field.';
                    ApplicationArea = All;
                }
                field("Shipping Method"; Rec."Shipping Method")
                {
                    ToolTip = 'Specifies the value of the Shipping Method field.';
                    ApplicationArea = All;
                }
                field("Incoterm Destination"; Rec."Incoterm Destination")
                {
                    ToolTip = 'Specifies the value of the Incoterm Destination field.';
                    ApplicationArea = All;
                }
                field("Free Text"; Rec."Free Text")
                {
                    ToolTip = 'Specifies the value of the Free Text field.';
                    ApplicationArea = All;
                }
                field(Transporter; Rec.Transporter)
                {
                    ToolTip = 'Specifies the value of the Transporter field.';
                    ApplicationArea = All;
                }
                field("Equipment Free Day"; Rec."Equipment Free Day")
                {
                    ToolTip = 'Specifies the value of the Equipment Free Day field.';
                    ApplicationArea = All;
                }
                field("Total No. of Equipments/Trips"; Rec."Total No. of Equipments/Trips")
                {
                    ToolTip = 'Specifies the value of the Total No. of Equipments/Trips field.';
                    ApplicationArea = All;
                }
                field("Balance Vehicle to Load"; Rec."Balance Vehicle to Load")
                {
                    ToolTip = 'Specifies the value of the Balance Vehicle to Load field.';
                    ApplicationArea = All;
                }
                field("Proforma Invoice Status"; Rec."Proforma Invoice Status")
                {
                    ToolTip = 'Specifies the value of the Balance Vehicle to Load field.';
                    ApplicationArea = All;
                }
                field("MPOB Status"; Rec."MPOB Status")
                {
                    ToolTip = 'Specifies the value of the MPOB Status field.';
                    ApplicationArea = All;
                }
                field("K2 No."; Rec."K2 No.")
                {
                    ToolTip = 'Specifies the value of the K2 No. field.';
                    ApplicationArea = All;
                }
                field("Forward to WB Status"; Rec."Forward to WB Status")
                {
                    ToolTip = 'Specifies the value of the Forward to WB Status field.';
                    ApplicationArea = All;
                }
                field("Remarks for Logistics"; Rec."Remarks for Logistics")
                {
                    ToolTip = 'Specifies the value of the Remarks for Logistics field.';
                    ApplicationArea = All;
                }
                field("Remarks for Shipping"; Rec."Remarks for Shipping")
                {
                    ToolTip = 'Specifies the value of the Remarks for Shipping field.';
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
}

