page 50706 "PurchaseCall-offList_POC-Purch"
{
    // ApplicationArea = All;
    Caption = 'Purchase Call-off List';
    PageType = List;
    SourceTable = "PurchaseCall-offHdr_POC-Purch";
    UsageCategory = Administration;
    CardPageID = "PurchaseCall-offCard_POC-Purch";
    Editable = false;

    layout
    {
        area(content)
        {
            repeater(General)
            {
                field("Call-off No."; Rec."Call-off No.")
                {
                    ToolTip = 'Specifies the value of the Purchase Call-off Header field.';
                    ApplicationArea = All;
                }
                field("Call-off Date"; Rec."Call-off Date")
                {
                    ToolTip = 'Specifies the value of the Call-off Date field.';
                    ApplicationArea = All;
                }
                field("Purchase PIC"; Rec."Purchase PIC")
                {
                    ToolTip = 'Specifies the value of the Purchase PIC field.';
                    ApplicationArea = All;
                }
                field("Receive From"; Rec."Receive From")
                {
                    ToolTip = 'Specifies the value of the Receive From field.';
                    ApplicationArea = All;
                }
                field("Pay To"; Rec."Pay To")
                {
                    ToolTip = 'Specifies the value of the Pay To field.';
                    ApplicationArea = All;
                }
                field("Lot No"; Rec."Lot No")
                {
                    ToolTip = 'Specifies the value of the Lot No field.';
                    ApplicationArea = All;
                }
                field("Contract No."; Rec."Contract No.")
                {
                    ToolTip = 'Specifies the value of the Contract No. field.';
                    ApplicationArea = All;
                }
                field("Vendor Name"; Rec."Vendor Name")
                {
                    ToolTip = 'Specifies the value of the Vendor Name field.';
                    ApplicationArea = All;
                }
                // field("Combined Quantity per Shipment"; Rec."Combined Quantity per Shipment")
                // {
                //     ToolTip = 'Specifies the value of the Combined Quantity per Shipment field.';
                // }
                field("Vendor PO"; Rec."Vendor PO")
                {
                    ToolTip = 'Specifies the value of the Vendor PO field.';
                    ApplicationArea = All;
                }
                field("Vendor PO Date"; Rec."Vendor PO Date")
                {
                    ToolTip = 'Specifies the value of the Vendor PO Date field.';
                    ApplicationArea = All;
                }
                field("Item No"; Rec."Item No")
                {
                    ToolTip = 'Specifies the value of the Item No field.';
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
                field(Quantity; Rec.Quantity)
                {
                    ToolTip = 'Specifies the value of the Quantity field.';
                    ApplicationArea = All;
                }
                field("Shipping Method"; Rec."Shipping Method")
                {
                    ToolTip = 'Specifies the value of the Shipping Method field.';
                    ApplicationArea = All;
                }
                field("Equipment type"; Rec."Equipment type")
                {
                    ToolTip = 'Specifies the value of the Equipment type field.';
                    ApplicationArea = All;
                }
                field("Number of Equipment"; Rec."Number of Equipment")
                {
                    ToolTip = 'Specifies the value of the Number of Equipment field.';
                    ApplicationArea = All;
                }
                // field("Freight Costing(per Equipment)"; Rec."Freight Costing(per Equipment)")
                // {
                //     ToolTip = 'Specifies the value of the Freight Costing (per Equipment) field.';
                // }
                field(Destination; Rec.Destination)
                {
                    ToolTip = 'Specifies the value of the Destination field.';
                    ApplicationArea = All;
                }
                field("Requested Delivery Date"; Rec."Requested Delivery Date")
                {
                    ToolTip = 'Specifies the value of the Requested Delivery Date field.';
                    ApplicationArea = All;
                }
                field("Requested Arrival Date"; Rec."Requested Arrival Date")
                {
                    ToolTip = 'Specifies the value of the Requested Arrival Date field.';
                    ApplicationArea = All;
                }
                field("Payment Terms"; Rec."Payment Terms")
                {
                    ToolTip = 'Specifies the value of the Payment Terms field.';
                    ApplicationArea = All;
                }
                field("Payment Status"; Rec."Payment Status")
                {
                    ToolTip = 'Specifies the value of the Payment Status field.';
                    ApplicationArea = All;
                }
                // field("Cargo Readiness (LTO)"; Rec."Cargo Readiness (LTO)")
                // {
                //     ToolTip = 'Specifies the value of the Cargo Readiness (LTO) field.';
                // }
                field(Remarks; Rec.Remarks)
                {
                    ToolTip = 'Specifies the value of the Remarks field.';
                    ApplicationArea = All;
                }
                field("Purchase Order No."; Rec."Purchase Order No.")
                {
                    ToolTip = 'Specifies the value of the Purchase Order No. field.';
                    ApplicationArea = All;
                }
                field("Purchase Line No."; Rec."Purchase Line No.")
                {
                    ToolTip = 'Specifies the value of the Purchase Line No. field.';
                    ApplicationArea = All;
                }
                // field("Booking No"; Rec."Booking No")
                // {
                //     ToolTip = 'Specifies the value of the Booking No field.';
                // }
                // field("Booking Line No"; Rec."Booking Line No")
                // {
                //     ToolTip = 'Specifies the value of the Booking Line No field.';
                // }
                field("Responsible Department"; Rec."Responsible Department")
                {
                    ToolTip = 'Specifies the value of the Responsible Department field.';
                    ApplicationArea = All;
                }
                field("Marking No"; Rec."Marking No")
                {
                    ToolTip = 'Specifies the value of the Marking No field.';
                    ApplicationArea = All;
                }
                field("Other Comments No"; Rec."Other Comments No")
                {
                    ToolTip = 'Specifies the value of the Other Comments No field.';
                    ApplicationArea = All;
                }
                field("Packing Description"; Rec."Packing Description")
                {
                    ToolTip = 'Specifies the value of the Packing Description field.';
                    ApplicationArea = All;
                }
                field("Specification ID"; Rec."Specification ID")
                {
                    ToolTip = 'Specifies the value of the Specification ID field.';
                    ApplicationArea = All;
                }
                // field("Incoterm Destination"; Rec."Incoterm Destination")
                // {
                //     ToolTip = 'Specifies the value of the Incoterm Destination field.';
                // }
                // field("HS Code"; Rec."HS Code")
                // {
                //     ToolTip = 'Specifies the value of the HS Code field.';
                // }
                field("Type"; Rec."Type")
                {
                    ToolTip = 'Specifies the value of the Type field.';
                    ApplicationArea = All;
                }
                // field("Final Destination"; Rec."Final Destination")
                // {
                //     ToolTip = 'Specifies the value of the Final Destination field.';
                // }
                // field("Port of Loading"; Rec."Port of Loading")
                // {
                //     ToolTip = 'Specifies the value of the Port of Loading field.';
                // }
                // field("Port of discharge"; Rec."Port of discharge")
                // {
                //     ToolTip = 'Specifies the value of the Port of discharge field.';
                // }
                field(Acknowledge; Rec.Acknowledge)
                {
                    ToolTip = 'Specifies the value of the Acknowledge field.';
                    ApplicationArea = All;
                }
                field(Department; Rec.Department)
                {
                    ToolTip = 'Specifies the value of the Department field.';
                    ApplicationArea = All;
                }
                field(Updated; Rec.Updated)
                {
                    ToolTip = 'Specifies the value of the Updated field.';
                    ApplicationArea = All;
                }
                field("Last Updated"; Rec."Last Updated")
                {
                    ToolTip = 'Specifies the value of the Last Updated field.';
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
