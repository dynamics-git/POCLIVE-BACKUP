page 50707 "PurchaseCall-offCard_POC-Purch"
{
    //ApplicationArea = All;
    Caption = 'Purchase Call-off Card';
    PageType = Document;
    SourceTable = "PurchaseCall-offHdr_POC-Purch";

    layout
    {
        area(content)
        {
            group(General)
            {
                Caption = 'General';
                field("Call-off No."; Rec."Call-off No.")
                {
                    ToolTip = 'Specifies the value of the Purchase Call-off No field.';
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
                field("Address 2"; Rec."Address 2")
                {
                    ToolTip = 'Specifies the value of the Address 2 field.';
                    ApplicationArea = All;
                }
                field(City; Rec.City)
                {
                    ToolTip = 'Specifies the value of the City field.';
                    ApplicationArea = All;
                }
                field(State; Rec.State)
                {
                    ToolTip = 'Specifies the value of the State field.';
                    ApplicationArea = All;
                }
                field(Postcode; Rec.Postcode)
                {
                    ToolTip = 'Specifies the value of the Postcode field.';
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
                field("Vendor No."; Rec."Vendor No.")
                {
                    ToolTip = 'Specifies the value of the Vendor No. field.';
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
                    Editable = false;
                }
                field("Balance Quantity"; Rec."Balance Quantity")
                {
                    ToolTip = 'Specifies the value of the Balance Quantity field.';
                    ApplicationArea = All;
                    Editable = false;
                }
                field("Warehouse Location"; Rec."Warehouse Location")
                {
                    ToolTip = 'Specifies the value of the Warehouse Location field.';
                    ApplicationArea = All;
                    Editable = false;

                    trigger OnLookup(var Text: Text): Boolean
                    var
                        Location: Record Location;
                    begin
                        Location.Reset();
                        if Location.FindFirst() then begin
                            if Page.RunModal(Page::"Location List", Location) = Action::LookupOK then Rec."Warehouse Location" := Location.Code;
                        end;
                    end;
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

                    trigger OnLookup(var Text: Text): Boolean
                    var
                        PaymentStatus: Record "Payment Status_POC-Purchase";
                    begin
                        if Page.RunModal(Page::"Payment Status_POC-Purchase", PaymentStatus) = Action::LookupOK then Rec."Payment Status" := PaymentStatus.Code;
                    end;
                }
                // field("Cargo Readiness (LTO)"; Rec."Cargo Readiness (LTO)")
                // {
                //     ToolTip = 'Specifies the value of the Cargo Readiness (LTO) field.';
                // }                
                field("Purchase Order No."; Rec."Purchase Order No.")
                {
                    ToolTip = 'Specifies the value of the Purchase Order No. field.';
                    ApplicationArea = All;
                    Editable = false;
                }
                field("Purchase Line No."; Rec."Purchase Line No.")
                {
                    ToolTip = 'Specifies the value of the Purchase Line No. field.';
                    ApplicationArea = All;
                    Editable = false;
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
                    Editable = false;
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
                field("Ready for Trip"; Rec."Ready for Trip")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Ready for Trip field.';
                    Visible = false;
                }
                field("Purch. Trip Planner No."; Rec."Purch. Trip Planner No.")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Purch. Trip Planner No. field.';
                }
                field("Trip Plan Status"; Rec."Trip Plan Status")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Trip Plan Status field.';
                }
                field("Last Updated"; Rec."Last Updated")
                {
                    ToolTip = 'Specifies the value of the Last Updated field.';
                    ApplicationArea = All;
                }
                field(Remarks; Rec.Remarks)
                {
                    ToolTip = 'Specifies the value of the Remarks field.';
                    MultiLine = true;
                    ApplicationArea = All;
                }
            }
            part(PurchaseTripPLanner; "PurchaseTripPlanner_POC-Purch")
            {
                ApplicationArea = Basic, Suite;
                SubPageLink = "Call Off No" = FIELD("Call-off No.");
                UpdatePropagation = Both;
            }
        }
    }
    actions
    {
        //TMY/Samia//111023//Navigation
        area(Navigation)
        {
            action("Show Inspection Document")
            {
                ApplicationArea = All;
                Caption = 'Show Inspection Document';
                Image = Document;

                trigger OnAction()
                var
                    InspectionHdr: Record "Inspection Datasheet Header";
                    InspectionDataSheet: Page "Inspection Data Sheet";
                begin
                    InspectionHdr.Reset();
                    InspectionHdr.SetRange("Spec ID", Rec."Specification ID");
                    InspectionHdr.SetRange("Purch Call-Off Id", Rec."Call-off No.");
                    if InspectionHdr.FindFirst() then begin
                        InspectionDataSheet.SetRecord(InspectionHdr);
                        InspectionDataSheet.Run;
                    end;
                end;
            }
        }
        area(Processing)
        {
            action(OtherComments)
            {
                Caption = 'Other Comments';
                ApplicationArea = all;
                Promoted = true;
                PromotedCategory = Process;
                PromotedIsBig = true;
                Image = ViewComments;

                trigger OnAction()
                var
                    OtherCommentDocument: Page "Other Comments_POC-Purch";
                    OtherCommentRecord: Record "Other Comment Header_POC-Purch";
                begin
                    if OtherCommentRecord.Get(Rec."Other Comments No") then begin
                        OtherCommentDocument.SetRecord(OtherCommentRecord);
                        OtherCommentDocument.Run;
                    end
                    else
                        Message('No other comment for this purchase order.');
                end;
            }
            action(Marking)
            {
                Caption = 'Marking';
                ApplicationArea = all;
                Promoted = true;
                PromotedCategory = Process;
                PromotedIsBig = true;
                Image = Document;

                trigger OnAction()
                var
                    MarkingDocument: Page "Markings_POC-Purchase";
                    MarkingRecord: Record "Marking Header_POC-Purchase";
                begin
                    if MarkingRecord.Get(Rec."Marking No") then begin
                        MarkingDocument.SetRecord(MarkingRecord);
                        MarkingDocument.Run;
                    end
                    else
                        Message('No marking for this purchase order.');
                end;
            }
            action(ReadyForTrip)
            {
                Caption = 'Ready For Trip';
                ApplicationArea = all;
                Promoted = true;
                PromotedCategory = Process;
                PromotedIsBig = true;
                Image = Document;
                Visible = false;
                trigger OnAction()
                var
                    PurchTripPlanner: Page "PurchaseTripPlanner_POC-Purch";
                    PurchaseTripPlanner: Record "PurchaseTripPlanner_POC-Purch";
                    PurchSetup: Record "Purchases & Payables Setup";
                    NoSeries: Codeunit NoSeriesManagement;
                begin
                    Rec.TestField("Ready for Trip", false);
                    PurchaseTripPlanner.Reset();
                    PurchaseTripPlanner.SetRange("Call Off No", Rec."Call-off No.");
                    if PurchaseTripPlanner.FindFirst() then begin
                        PurchSetup.Get();
                        PurchSetup.Testfield("Purch. Trip Planner Nos.");
                        Rec."Ready for Trip" := true;
                        Rec."Purch. Trip Planner No." := NoSeries.GetNextNo(PurchSetup."Purch. Trip Planner Nos.", WorkDate(), true);
                        Rec.Modify();
                        PurchTripPlanner.SetRecord(PurchaseTripPlanner);
                        PurchTripPlanner.Run;
                    end
                    else
                        Message('Nothing updated');
                end;
            }
        }
    }
}
