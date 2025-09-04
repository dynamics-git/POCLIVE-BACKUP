pageextension 50401 "Purchase Order Subform" extends "Purchase Order Subform"
{
    layout
    {
        addafter("Unit of Measure")
        {
            field("Base unit of Measure"; "Base unit of Measure")
            {
                ApplicationArea = all;
                Visible = false;
            }
            field("Product Net Weight"; "Product Net Weight")
            {
                ApplicationArea = all;
                Visible = true;
            }
            field("Product Gross Weight"; "Product Gross Weight")
            {
                ApplicationArea = all;
                Visible = true;
            }
            field("Flexibag Tare Weight"; "Flexibag Tare Weight")
            {
                ApplicationArea = all;
                Visible = true;
            }
            field("POC UOM"; rec."POC UOM")
            {
                ApplicationArea = all;
                Visible = true;
            }
        }

        // Tmy / ADARSH / 09-01-25
        // modify("Requested Receipt Date")
        // {
        //     Caption = 'Delivery Date From';
        // }
        // Tmy / ADARSH / 09-01-25


        modify("No.")
        {
            trigger OnAfterValidate()
            var
                Item: Record Item;
                ItemUOM: Record "Item Unit of Measure";
            begin
                Item.Reset();
                Item.SetRange("No.", rec."No.");
                if Item.FindFirst() then begin
                    rec."Product Net Weight" := item."Net Weight";
                    rec."Product Gross Weight" := item."Gross Weight";
                    rec."Flexibag Tare Weight" := Item."Flexibag Tare Weight";
                    rec."POC UOM" := Item."POC Unit of Measure"; // TMY / ADARSH / 14-10-24
                    rec."Detailed Description" := Item."Detailed Description";

                end;
                ItemUOM.Reset();
                ItemUOM.SetRange("Item No.", rec."No.");
                if ItemUOM.FindFirst() then
                    rec."Base unit of Measure" := ItemUOM.Code;
                rec.Modify();
            end;
        }
        modify("Planned Receipt Date")
        {
            Caption = 'Delivery Date From';
        }
        modify("Line Discount %")
        {
            Visible = true;
        }
        addafter("Location Code")
        {
            field("Call-off Created"; Rec."Call-off Created")
            {
                ApplicationArea = all;
            }
            field("Call-off No"; Rec."Call-off No")
            {
                ApplicationArea = all;
            }
            field("Specification ID"; Rec."Specification ID")
            {
                ApplicationArea = all;
                Visible = false;
            }
            field("PR No."; rec."PR No.")
            {
                ApplicationArea = all;
                Editable = false;
            }


        }
        addafter("Planned Receipt Date")
        {
            field("Delivery Date To"; "Delivery Date To")
            {
                ApplicationArea = all;
                trigger OnValidate()
                begin
                    if rec."Planned Receipt Date" > rec."Delivery Date To" then
                        Error('"Delivery Date To" cannot be Less than "Delivery Date From"');
                end;
            }
        }
        addafter("Expected Receipt Date")
        {
            field("Spec ID"; rec."Spec ID")
            {
                ApplicationArea = all;

                trigger OnValidate()
                var
                    PurchHeader: Record "Purchase Header";
                begin
                    PurchHeader.Reset();
                    PurchHeader.SetRange("Document Type", rec."Document Type"::Order);
                    PurchHeader.SetRange("No.", rec."Document No.");
                    if PurchHeader.FindFirst() then begin
                        PurchHeader."Specification ID" := rec."Spec ID";
                        PurchHeader.Modify();
                    end;
                end;

            }

            field("Quantity Accepted"; "Quantity Accepted") { ApplicationArea = all; Visible = false; }
            field("Quantity Rework"; "Quantity Rework") { ApplicationArea = all; Visible = false; }
            field("QC Enabled"; "QC Enabled") { ApplicationArea = all; Visible = false; }
            field("Quantity Rejected"; "Quantity Rejected") { ApplicationArea = all; Visible = false; }
            field("Quality Before Receipt"; "Quality Before Receipt") { ApplicationArea = all; Visible = false; }
            field("Qty. Sending to Quality"; "Qty. Sending to Quality") { ApplicationArea = all; Visible = false; }
            field("Qty. Sent to Quality"; "Qty. Sent to Quality") { ApplicationArea = all; Visible = false; }
            field("Qty. Sending to Quality(R)"; "Qty. Sending to Quality(R)") { ApplicationArea = all; Visible = false; }
            field("Spec Version"; "Spec Version") { ApplicationArea = all; Visible = false; }
        }

        //TMY/Samia//241123//POC Bug Tracking-v1.0
        addafter(Description)
        {
            field("Detailed Description"; "Detailed Description")
            {
                ApplicationArea = all;
                // MultiLine = true;
                Visible = true;
            }
            field("Spec Visible?"; rec."Spec Visible?")
            {
                Visible = false;
            }
            field("Spec Info"; Rec."Spec Info")
            {
                ApplicationArea = all;
                // Editable = rec."Spec Visible?";

            }

            field(Comment; Rec.Comment)
            {
                ApplicationArea = all;
                Editable = true;
            }
            field("Reference 1"; Rec."Reference 1")
            {
                ApplicationArea = all;
                Editable = true;
                Caption = 'CUS/SUPP';
            }
            field("Reference 2"; Rec."Reference 2")
            {
                ApplicationArea = all;
                Editable = true;
                Caption = 'SKU/ITEM';
            }
            field("Reference 3"; rec."Reference 3")
            {
                ApplicationArea = all;
                Caption = 'EVC';

            }
            field("PACKED ITEM"; Rec."PACKED ITEM")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the value of the PACKED ITEM field.';
                trigger OnLookup(var Text: Text): Boolean
                var
                    PackedItem: Record "Packed Item";
                begin
                    if Page.RunModal(Page::"Packed Item", PackedItem) = Action::LookupOK then
                        Rec."PACKED ITEM" := PackedItem."Code";
                end;
            }

            // TMY Adarsh / 3-05-24

            field("Delivery No."; rec."Delivery No.")
            {
                ApplicationArea = all;
            }
            field("Vehicle/Equipment No."; rec."Vehicle/Equipment No.")
            {
                ApplicationArea = all;
            }
            field("WB Ticket No."; rec."WB Ticket No.")
            {
                ApplicationArea = all;
            }

            // tmy adarsh // 23-1-25

            field(Closed; rec.Closed)
            {
                ApplicationArea = all;
            }
            field("Order Type"; "Order Type")
            {
                ApplicationArea = all;
                Editable = false;
            }

            // tmy adarsh // 23-1-25



            // TMY Adarsh / 3-05-24


        }

    }

    actions
    {
        addafter(SelectMultiItems)
        {
            action("CreateCall-Off")
            {
                Caption = 'Create Call-Off';
                ApplicationArea = all;
                Image = NewDocument;
                Visible = false;

                trigger OnAction()
                var
                    CallOff: Record "PurchaseCall-offHdr_POC-Purch";
                    PurchHdr: Record "Purchase Header";
                    // PurchTripPlannerLine: Record "PurchaseTripPlanner_POC-Purch";
                    PurchLine: Record "Purchase Line";
                    PPS: Record "Purchases & Payables Setup";
                    NoSeriesMgt: Codeunit NoSeriesManagement;
                    NoSeries: Record "No. Series";
                //ReservationEntry: Record "Reservation Entry";
                begin
                    CurrPage.SetSelectionFilter(PurchLine);
                    if PurchLine.FindSet() then begin
                        PurchHdr.Reset();
                        PurchHdr.SetRange("No.", rec."Document No.");
                        if PurchHdr.FindFirst() then begin
                            repeat
                                CallOff.Reset();
                                CallOff.SetRange("Purchase Order No.", PurchLine."Document No.");
                                CallOff.SetRange("Purchase Line No.", PurchLine."Line No.");
                                if CallOff.FindFirst() then
                                    Error('Call-off already created before for item no %1.', PurchLine."No.")
                                else begin
                                    PPS.Get();
                                    PPS.Testfield("Purchase Call-Off Nos.");
                                    CallOff.Init();
                                    if NoSeries.Get(PPS."Purchase Call-Off Nos.") then begin
                                        CallOff."Call-off No." := NoSeriesMgt.GetNextNo(PPS."Purchase Call-Off Nos.", WORKDATE, true);
                                    end;
                                    CallOff.Insert();
                                    PurchLine."Call-Off Created" := true;
                                    PurchLine."Call-off No" := CallOff."Call-off No.";
                                    PurchLine."Specification ID" := PurchHdr."Specification ID";
                                    CallOff."Call-off Date" := WorkDate();
                                    CallOff."Purchase PIC" := PurchHdr."Purchaser Code";
                                    //CallOff."Lot No" := PurchLine."Lot No";
                                    // ReservationEntry.Reset();
                                    // ReservationEntry.SetRange("Source Type", 37);
                                    // ReservationEntry.SetRange("Source ID", SalesLine."Document No.");
                                    // ReservationEntry.SetRange("Source Ref. No.", SalesLine."Line No.");
                                    // if ReservationEntry.FindFirst() then
                                    //     CallOff."Lot No." := ReservationEntry."Lot No.";
                                    CallOff."Receive From" := PurchHdr."Pay-to Address";
                                    CallOff."Address 2" := PurchHdr."Pay-to Address 2";
                                    CallOff.City := PurchHdr."Pay-to City";
                                    CallOff.State := PurchHdr."Pay-to County";
                                    CallOff.Postcode := PurchHdr."Pay-to Post Code";
                                    CallOff."Pay To" := PurchHdr."Buy-from Vendor Name";
                                    CallOff."Contract No." := PurchLine."Blanket Order No.";
                                    CallOff."Vendor No." := PurchHdr."Buy-from Vendor No.";
                                    CallOff."Vendor Name" := PurchHdr."Buy-from Vendor Name";
                                    // CallOff."Combined Quantity per Shipment" :=
                                    CallOff."Vendor PO" := PurchHdr."Your Reference";
                                    CallOff."Vendor PO Date" := PurchHdr."Vendor PO Date";
                                    CallOff."Item No" := PurchLine."No.";
                                    CallOff.Description := PurchLine.Description;
                                    CallOff."Description 2" := PurchLine."Description 2";
                                    CallOff.Quantity := PurchLine.Quantity;
                                    CallOff."Shipping Method" := PurchHdr."Shipment Method Code";
                                    CallOff."Equipment type" := PurchHdr."Equipment Type";
                                    CallOff."Requested Delivery Date" := PurchLine."Expected Receipt Date";
                                    CallOff."Requested Arrival Date" := PurchLine."Requested Receipt Date";
                                    CallOff."Payment Terms" := PurchHdr."Payment Terms Code";
                                    CallOff."Packing Description" := PurchHdr."Packing Types";
                                    CallOff."Warehouse Location" := PurchLine."Location Code";
                                    CallOff."Specification ID" := PurchHdr."Specification ID";
                                    CallOff."Purchase Order No." := PurchLine."Document No.";
                                    CallOff."Purchase Line No." := PurchLine."Line No.";
                                    CallOff."Other Comments No" := PurchHdr."Other Comments No";
                                    CallOff."Marking No" := PurchHdr."Marking No.";
                                    // PurchTripPlannerLine.Init();
                                    // PurchTripPlannerLine."Call Off No" := CallOff."Call-off No.";
                                    // PurchTripPlannerLine."Entry No" := 10000;
                                    // PurchTripPlannerLine."No. of Trips/ Equipment" := 1;
                                    CallOff."Number of Equipment" := 0;
                                    // PurchTripPlannerLine."Receive From" := CallOff."Receive From";
                                    // PurchTripPlannerLine."Contract No" := CallOff."Contract No.";
                                    // PurchTripPlannerLine."Vendor PO No." := CallOff."Vendor PO";
                                    // PurchTripPlannerLine.Description := CallOff.Description;
                                    // PurchTripPlannerLine."Packaging Description" := CallOff."Packing Description";
                                    // PurchTripPlannerLine.Insert();
                                    CallOff.Modify();
                                    PurchLine.Modify()
                                end;
                            until PurchLine.Next() = 0;
                            Message('Call-Offs has been successfully created.');
                        end
                    end;
                end;
            }
            action("UpdateCall-Off")
            {
                Caption = 'Update Call-Off';
                ApplicationArea = all;
                Image = UpdateDescription;
                Visible = false;

                trigger OnAction()
                var
                    CallOff: Record "PurchaseCall-offHdr_POC-Purch";
                begin
                    if Confirm('Update the selected sales line?', true) then begin
                        CallOff.Reset();
                        CallOff.SetRange("Purchase Order No.", Rec."Document No.");
                        CallOff.SetRange("Purchase Line No.", Rec."Line No.");
                        if CallOff.FindFirst() then begin
                            CallOff."Item No" := Rec."No.";
                            CallOff.Description := Rec.Description;
                            CallOff."Description 2" := Rec."Description 2";
                            CallOff.Quantity := Rec.Quantity;
                            CallOff."Purchase Order No." := Rec."Document No.";
                            CallOff."Purchase Line No." := Rec."Line No.";
                            CallOff."Requested Delivery Date" := Rec."Expected Receipt Date";
                            CallOff."Requested Arrival Date" := Rec."Requested Receipt Date";
                            CallOff.Updated := true;
                            CallOff."Last Updated" := CurrentDateTime;
                            CallOff."Specification ID" := Rec."Specification ID";
                            Message('spec %1', Rec."Specification ID");
                            CallOff.Modify();
                            Message('The call-off updated.');
                        end;
                    end;
                end;
            }

            //TMY/Samia//260923
            action("Call-Off Document")
            {
                Caption = 'Call-Off Document';
                ApplicationArea = all;
                Image = Document;
                Visible = false;

                trigger OnAction()
                var
                    CallOffHeader: Record "PurchaseCall-offHdr_POC-Purch";
                begin
                    if CallOffHeader.Get(Rec."Call-Off No") then
                        Page.RunModal(50707, CallOffHeader);
                end;
            }

        }

    }

    procedure UpdatePage()
    begin
        CurrPage.update;
    end;



    procedure CreateInspectionDataSheets()
    var
        InspectDataSheets: Codeunit "Inspection Data Sheets";
        PurchHeader: Record "Purchase Header";
        WhseRcptLine: Record "Warehouse Receipt Line";
        QualityControlSetup: Record "Quality Control Setup";
    begin
        //PurchHeader.GET(PurchHeader."Document Type"::Order, "Document No.");
        PurchHeader.GET(PurchHeader."Document Type"::Order, "Document No.");
        PurchHeader.TESTFIELD(Status, PurchHeader.Status::Released);
        TESTFIELD("Quality Before Receipt", TRUE);
        TESTFIELD("Qty. Sending to Quality");

        WhseRcptLine.SETRANGE("Source Type", 39);
        WhseRcptLine.SETRANGE("Source Subtype", 1);
        WhseRcptLine.SETRANGE("Source Document", WhseRcptLine."Source Document"::"Purchase Order");
        WhseRcptLine.SETRANGE("Source No.", "Document No.");
        WhseRcptLine.SETRANGE("Source Line No.", "Line No.");
        QualityControlSetup.GET;
        IF NOT QualityControlSetup."Quality Before Receipt" then begin
            IF WhseRcptLine.FIND('-') THEN
                ERROR(Text33000251);
        end;



        InspectDataSheets.CreatePurLineInspectDataSheet(PurchHeader, Rec);
    end;



    var
        SpecInoVisible: Boolean;
        Text33000251: Label 'You can not create Inspection Data Sheets when Warehouse Receipt line exists.';
}