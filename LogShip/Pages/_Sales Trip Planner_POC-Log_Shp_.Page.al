page 50257 "Sales Trip Planner_POC-Log_Shp"
{
    // ApplicationArea = All;
    Caption = 'Sales Trip Planner Line';
    PageType = ListPart;
    //PageType = List;
    // DelayedInsert = true;
    SourceTable = "Sales_Trip_Planner_POC-Log_Shp";
    AutoSplitKey = true;
    InsertAllowed = true;
    // UsageCategory = Administration;
    layout
    {
        area(content)
        {
            repeater(General)
            {
                field("Line No."; rec."Line No.")
                {
                    Visible = false;
                }
                field("No. of Trips/Equipment"; Rec."No. of Trips/Equipment")
                {
                    ToolTip = 'Specifies the value of the No. of Trips/Equipment field.';
                    ApplicationArea = All;
                }

                field("Contract No."; Rec."Contract No.")
                {
                    ToolTip = 'Specifies the value of the Contract No. field.';
                    ApplicationArea = All;
                    // Editable = false;
                }
                field("Booking No."; Rec."Booking No.")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Booking No. field.';
                    Editable = false;
                }

                field("Delivery Number"; rec."Delivery Number")
                {
                    ApplicationArea = all;
                    Editable = true;
                }
                field("Call-Off No."; Rec."Call-Off No.")
                {
                    ToolTip = 'Specifies the value of the Call-Off No. field.';
                    ApplicationArea = All;
                    Editable = true;
                    trigger OnLookup(var Text: Text): Boolean
                    var
                        BooKingLine: Record "SalesCall-offHdr_POC-Log_Shp";
                        BooKingLine2: Record "Booking Header_POC-Log_Shp";
                        calloff: Record "SalesCall-offHdr_POC-Log_Shp";
                    begin
                        BooKingLine.Reset();
                        BooKingLine.SetRange("Booking No.", Rec."Booking No.");
                        if Page.RunModal(Page::"Sales CallOff List", BooKingLine) = Action::LookupOK then
                            Rec."Call-Off No." := BooKingLine."Call-off ID";

                        // if (Rec."Call-Off No." <> '') and (Rec."Entry No." = 0) then begin
                        if (Rec."Call-Off No." <> '') OR (Rec."Entry No." = 0) or (Rec."Entry No." > 0) then begin // TMY ADARSH// 3-9-24// Removed this condition because the sales trip plan automatically making entry no 1 if user clicks on any other filed 
                            Rec.InsertSalesTripPlan(Rec."Call-Off No."); //MR 18022024
                            //  Rec.CreateEntry();   
                        end;
                    end;

                    //  CurrPage.Update();
                }
                field("Spec ID"; Rec."Spec ID")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Spec ID field.';
                }

                field("Sales Order No."; Rec."Sales Order No.")
                {
                    ToolTip = 'Specifies the value of the Sales Order No. field.';
                    ApplicationArea = All;
                    Editable = false;
                }
                field("Order Type"; rec."Order Type")
                {
                    ApplicationArea = all;
                }
                field("Sales Order Line No."; Rec."Sales Order Line No.")
                {
                    ToolTip = 'Specifies the value of the Sales Order Line No. field.';
                    ApplicationArea = All;
                    Editable = false;
                }
                field("Blanket Order Line No."; Rec."Blanket Order Line No.")
                {
                    ToolTip = 'Specifies the value of the Blanket Order Line No. field.';
                    ApplicationArea = All;
                    Editable = false;

                }
                field("Entry No."; Rec."Entry No.")
                {
                    ToolTip = 'Specifies the value of the Entry No. field.';
                    ApplicationArea = All;
                }
                field("Customer PO No."; Rec."Customer PO No.")
                {
                    ToolTip = 'Specifies the value of the Customer PO No. field.';
                    ApplicationArea = All;
                    Editable = false;
                }

                //TMY /AYAN / 131124 / BUG380 - showing this two fields value. 
                // field("Final Destination"; rec."Final Destination")
                // {
                //     ApplicationArea = all;
                //     Editable = false;

                // }
                field("Final Destination Description"; Rec."Final Destination Description")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Final Destination Description field.', Comment = '%';
                }
                field("Final Destination Country"; Rec."Final Destination Country")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Final Destination Country field.', Comment = '%';
                }
                field(Type; Type)
                {
                    ApplicationArea = all;
                }

                field("HS Code"; Rec."HS Code")
                {
                    ToolTip = 'Specifies the value of the HS Code field.';
                    ApplicationArea = All;
                    Editable = false;

                }
                field(Description; Rec.Description)
                {
                    ToolTip = 'Specifies the value of the Description field.';
                    ApplicationArea = All;
                    Editable = false;

                }
                field("Description 2 "; Rec."Description 2 ")
                {
                    ToolTip = 'Specifies the value of the Description 2  field.';
                    ApplicationArea = All;
                    Editable = false;

                }
                field("Carrier Ref. Booking No."; rec."Carrier Ref. Booking No.")
                {
                    ApplicationArea = all;
                    Editable = false;

                }
                // TMY / ADARSH / 12-04-24
                field("Port Of Loading"; "Port Of Loading")
                {
                    ApplicationArea = all;
                    Editable = false;

                }
                field("Vessel Closing Rmks (ETD date)"; "Vessel Closing Rmks (ETD date)")
                {
                    ApplicationArea = all;
                    Editable = false;

                }
                field("PACKED ITEM"; rec."PACKED ITEM")
                {
                    ApplicationArea = all;
                    Editable = false;

                }
                field("Base unit of Measure"; "Base unit of Measure")
                {
                    ApplicationArea = all;
                    // Visible = false;
                    Editable = false;

                }
                field("POC UOM"; "POC UOM")
                {
                    ApplicationArea = all;
                    Editable = false;
                }

                field("Shipment Method Code"; rec."Shipment Method Code")
                {
                    ApplicationArea = all;
                    Editable = false;
                    Caption = 'Incoterm Term';
                }
                field("Incoterm Destination"; "Incoterm Destination")
                {
                    ApplicationArea = all;
                    Editable = false;
                }
                field("Sell-to Customer No."; "Sell-to Customer No.")
                {
                    ApplicationArea = all;
                    Editable = false;

                }
                field("Ship to Party"; Rec."Ship to Party")
                {
                    ToolTip = 'Specifies the value of the Ship to Party field.';
                    ApplicationArea = All;
                    Editable = false;

                }
                field("Bill-to Address"; "Bill-to Address")
                {
                    ApplicationArea = all;
                    Editable = false;

                }
                field("Bill-to Address 2"; "Bill-to Address 2")
                {
                    ApplicationArea = all;
                    Editable = false;


                }
                field(City; City)
                {
                    ApplicationArea = all;
                    Editable = false;

                }
                field("Country Name"; "Country Name")
                {
                    ApplicationArea = all;
                    Editable = false;

                }
                field("Bill-to Post Code"; "Bill-to Post Code")
                {
                    ApplicationArea = all;
                    Editable = false;

                }
                field("Sell-to Country/Region Code"; "Sell-to Country/Region Code")
                {
                    ApplicationArea = all;
                    Editable = false;

                }
                // TMY / ADARSH / 12-04-24
                field("Item no."; rec."Item no.")
                {
                    ApplicationArea = all;
                    Editable = false;

                }
                field("Product Type"; Rec."Product Type")
                {
                    ToolTip = 'Specifies the value of the Product Type field.';
                    ApplicationArea = All;

                }
                field("Packaging Description "; Rec."Packaging Description ")
                {
                    ToolTip = 'Specifies the value of the Packaging Description  field.';
                    ApplicationArea = All;
                    Editable = false;

                }
                field("Cargo Readiness Date"; "Cargo Readiness Date")
                {
                    Editable = false;
                    ApplicationArea = all;
                }
                field("RSPO Certification No."; rec."RSPO Certification No.")
                {
                    ApplicationArea = all;
                    Editable = false;

                }
                field("RSPO Expiry Date"; rec."RSPO Expiry Date")
                {
                    ApplicationArea = all;
                    Editable = false;

                }
                field("Marking No."; "Marking No.")
                {
                    ApplicationArea = all;
                    Editable = false;

                }

                //PMS 47
                //TMY/Samia//030123
                field("Original Quantity"; Rec."Original Quantity")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Original Quantity field.';
                    // Editable = true;
                    // Editable = false;

                }
                field("Quantity (Base)"; "Quantity (Base)")
                {
                    ApplicationArea = all;
                    Editable = false;

                }
                //
                field("Currency Code"; "Currency Code")
                {
                    ApplicationArea = all;
                }
                field("Unit Cost"; Rec."Unit Cost")
                {
                    ApplicationArea = all;
                }
                field("Quantity to Load"; Rec."Quantity to Load")
                {
                    ToolTip = 'Specifies the value of the Quantity to Load field.';
                    ApplicationArea = All;
                    Editable = true;


                    trigger OnValidate()
                    var
                        SalesTripLine: Record "Sales_Trip_Planner_POC-Log_Shp";

                    begin
                        rec.Modify();
                        SalesTripLine.Reset();
                        SalesTripLine.SetRange("Document No.", rec."Document No.");
                        SalesTripLine.SetRange("Booking No.", rec."Booking No.");
                        SalesTripLine.SetRange("Call-Off No.", rec."Call-Off No.");
                        if SalesTripLine.FindFirst() then begin
                            Rem := 0;
                            OrGQty := rec."Original Quantity";
                            repeat
                                rem += SalesTripLine."Quantity to Load";
                            until SalesTripLine.Next() = 0;
                            if rem > OrGQty then Error('Quantity to load cannot exceed Original Quantity which is %1', OrGQty);
                            if rem = OrGQty then begin

                            end;

                        end;
                    end;


                }
                field("Unit of Measure Code"; "Unit of Measure Code")
                {
                    ApplicationArea = all;
                    Editable = false;
                }
                // field("Units of Packages"; Rec."Units of Packages")
                // {
                //     ToolTip = 'Specifies the value of the Units of Packages field.';
                // }
                field("Contract/Requested Quantity"; Rec."Contract/Requested Quantity")
                {
                    ToolTip = 'Specifies the value of the Contract/Requested Quantity field.';
                    ApplicationArea = All;
                }
                field("Delivered Quantity"; Rec."Delivered Quantity")
                {
                    ToolTip = 'Specifies the value of the Delivered Quantity field.';
                    ApplicationArea = All;
                    Editable = false;


                }
                field("Undelivered Quantity"; Rec."Undelivered Quantity")
                {
                    ToolTip = 'Specifies the value of the Undelivered Quantity field.';
                    ApplicationArea = All;
                    Editable = false;

                }
                field("Loading Location"; Rec."Loading Location")
                {
                    ToolTip = 'Specifies the value of the Loading Location field.';
                    ApplicationArea = All;
                    Editable = false;

                }
                field("Bin Code"; rec."Bin Code")
                {
                    ApplicationArea = all;
                    trigger OnLookup(var Text: Text): Boolean
                    var
                        BIN: Record Bin;
                    begin
                        // BIN.Reset();
                        BIN.SetRange("Location Code", rec."Loading Location");
                        if BIN.FindFirst() then begin
                            if Page.RunModal(Page::"Bin List", BIN) = Action::LookupOK then Rec."Bin Code" := BIN."Code"
                        end;
                    end;

                    trigger OnValidate()
                    var
                        BIN2: Record Bin;
                    begin
                        BIN2.reset();
                        BIN2.SetRange("Location Code", rec."Loading Location");
                        BIN2.SetRange(Code, rec."Bin Code");
                        if not bin2.FindFirst() then
                            Error('This BIN Code %1 does not belongs to Location %2', rec."Bin Code", rec."Loading Location");
                    end;
                }
                field(Bulkers; Rec.Bulkers)
                {
                    ToolTip = 'Specifies the value of the Bulkers field.';
                    ApplicationArea = All;
                }
                field("FJB Tank No."; Rec."FJB Tank No.")
                {
                    ToolTip = 'Specifies the value of the FJB Tank No. field.';
                    ApplicationArea = All;
                }
                field("MPOB Status "; Rec."MPOB Status ")
                {
                    ToolTip = 'Specifies the value of the MPOB Status  field.';
                    ApplicationArea = All;
                }
                field(Transporter; Rec.Transporter)
                {
                    ToolTip = 'Specifies the value of the Transporter field.';
                    ApplicationArea = All;
                }
                field("Feeder Vessel"; "Feeder Vessel")
                {
                    ApplicationArea = all;
                }
                field("Vehicle/Equipment No."; Rec."Vehicle/Equipment No.")
                {
                    ToolTip = 'Specifies the value of the Vehicle/Equipment No. field.';
                    ApplicationArea = All;
                }
                field("Seal No."; Rec."Seal No.")
                {
                    ToolTip = 'Specifies the value of the Seal No. field.';
                    ApplicationArea = All;
                }
                field("Trips Arrangement "; Rec."Trips Arrangement ")
                {
                    ToolTip = 'Specifies the value of the Trips Arrangement  field.';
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
                field("K2 No."; Rec."K2 No.")
                {
                    ToolTip = 'Specifies the value of the K2 No. field.';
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
                field("CCP No. Status"; Rec."CCP No. Status")
                {
                    ToolTip = 'Specifies the value of the CCP No. Status field.';
                    ApplicationArea = All;
                }
                field("Finance Approval Status"; Rec."Finance Approval Status")
                {
                    ToolTip = 'Specifies the value of the Finance Approval Status field.';
                    ApplicationArea = All;
                }
                field("Sales Costing (Trans&Serv)"; Rec."Sales Costing (Trans&Serv)")
                {
                    ToolTip = 'Specifies the value of the Sales Costing (Transport & Service) field.';
                    ApplicationArea = All;
                }
                field("Estimated Costing (Trans&Serv)"; Rec."Estimated Costing (Trans&Serv)")
                {
                    ToolTip = 'Specifies the value of the Estimated Costing (Transport & Service) field.';
                    ApplicationArea = All;
                }
                field("Actual Costing "; Rec."Actual Costing ")
                {
                    ToolTip = 'Specifies the value of the Actual Costing  field.';
                    ApplicationArea = All;
                }
                field("WB Ticket No."; Rec."WB Ticket No.")
                {
                    ToolTip = 'Specifies the value of the WB Ticket No. field.';
                    ApplicationArea = All;
                    Editable = false;
                }

                field("Actual Date Truck In"; Rec."Actual Date Truck In")
                {
                    ToolTip = 'Specifies the value of the Actual Date Truck In field.';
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
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Quantity Loaded field.';
                    Editable = false;
                    // Editable = QtyEditable;
                }
                // TMY adarsh/24-2-25 // Bulk Shipment Needed for report Shipment Advice
                field("Bulk Shipment"; "Bulkship Qty Loaded")
                {
                    ApplicationArea = all;
                    Editable = true;
                    Caption = 'Bulkship Qty Loaded';
                    trigger OnValidate()
                    begin
                        if rec."Equipment Type" <> rec."Equipment Type"::"Bulk Shipment" then
                            Error('This Field requires Vehicle/Equiplemt Type as "Bulk Shipment" in order to Insert,')
                        else
                            rec."Quantity Loaded" := rec."Bulkship Qty Loaded";
                    end;
                }
                // TMY adarsh/24-2-25 // Bulk Shipment Needed for report Shipment Advice
                field("Pre-Advise Status to Frwd Agt"; Rec."Pre-Advise Status to Frwd Agt")
                {
                    ToolTip = 'Specifies the value of the Pre-Advise Status to Forwarding Agent field.';
                    ApplicationArea = All;
                }
                field("VGM Cut Off Time"; Rec."VGM Cut Off Time")
                {
                    ToolTip = 'Specifies the value of the VGM Cut Off Time field.';
                    ApplicationArea = All;
                }
                field("VGM Status to Port or Frwd Agt"; Rec."VGM Status to Port or Frwd Agt")
                {
                    ToolTip = 'Specifies the value of the VGM Status to Port or Forwarding Agent field.';
                    ApplicationArea = All;
                }
                field("VGM Status to Carr or Frht Agt"; Rec."VGM Status to Carr or Frht Agt")
                {
                    ToolTip = 'Specifies the value of the VGM Status to Carrier or Freight Agent field.';
                    ApplicationArea = All;
                }
                field("Flexibag Tare Weight"; Rec."Flexibag Tare Weight")
                {
                    ToolTip = 'Specifies the value of the Flexibag Tare Weight field.';
                    ApplicationArea = All;
                    Editable = false;

                }
                field("Equipment Tare Weight(kg)"; "Equipment Tare Weight(kg)")
                {
                    ApplicationArea = all;
                    Editable = false;
                }
                field("Product Net Weight"; "Product Net Weight")
                {
                    ApplicationArea = all;
                    Editable = false;

                }
                field("Product Gross Weight"; "Product Gross Weight")
                {
                    ApplicationArea = all;
                    Editable = false;

                }
                field("Gross Weight"; Rec."Gross Weight")
                {
                    ToolTip = 'Specifies the value of the Gross Weight field.';
                    ApplicationArea = All;
                    Editable = false;

                }
                field("Net Weight"; Rec."Net Weight")
                {
                    ToolTip = 'Specifies the value of the Net Weight field.';
                    ApplicationArea = All;
                    Editable = false;

                }
                field("Tare Weight"; Rec."Tare Weight")
                {
                    ToolTip = 'Specifies the value of the Tare Weight field.';
                    ApplicationArea = All;
                    Editable = false;

                }
                field("No. of Pallets"; Rec."No. of Pallets")
                {
                    ToolTip = 'Specifies the value of the No. of Pallets field.';
                    ApplicationArea = All;
                    Editable = false;

                }
                field(Palatalized; Palatalized)
                {
                    ApplicationArea = all;
                    Editable = false;
                }
                field("No. of Packages"; Rec."No. of Packages")
                {
                    ToolTip = 'Specifies the value of the No. of Packages field.';
                    ApplicationArea = All;
                    Editable = false;

                }
                field("Equipment Type"; Rec."Equipment Type")
                {
                    ToolTip = 'Specifies the value of the Equipment Type field.';
                    ApplicationArea = All;
                    Editable = false;

                }
                field("PPD Est Gross Weight"; rec."PPD Est Gross Weight")
                {
                    ApplicationArea = all;
                    Editable = false;

                }
                field("No. of Inspection"; Rec."No. of Inspection")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the No. of Inspection field.';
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
                field("Inspection Created"; "Inspection Created")
                {
                    ApplicationArea = all;
                    // Editable = false;
                }
                field("Completely Shipped"; Rec."Completely Shipped")
                {
                    ToolTip = 'Specifies the value of the Completely Shipped field.';
                    ApplicationArea = All;
                }
                field("WB Status"; "WB Status")
                {
                    ApplicationArea = all;
                    Editable = false;
                }


            }
        }
    }
    //MR
    actions
    {
        area(Processing)
        {
            action("Show Call-Off Document")
            {
                ApplicationArea = All;
                Caption = 'Show Call-Off Document';
                Image = Document;

                trigger OnAction()
                var
                    CallOff: Record "SalesCall-offHdr_POC-Log_Shp";
                    CallOffCard: Page "SalesCall-offCard_POC-Log_Shp";
                begin

                    if CallOff.Get(Rec."Call-Off No.") then begin
                        CallOffCard.SetRecord(CallOff);
                        CallOffCard.Run;
                    end;
                end;
            }
            action("Insert From API")
            {
                ApplicationArea = all;
                Caption = 'Insert from API';
                trigger OnAction()
                begin
                    rec.InsertFromAPI();

                end;
            }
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
                    // if InspectionHdr.Get(Rec."Spec ID") then begin
                    //     InspectionDataSheet.SetRecord(InspectionHdr);
                    //     InspectionDataSheet.Run;
                    // end;
                    InspectionHdr.Reset();
                    InspectionHdr.SetRange("Spec ID", Rec."Spec ID");
                    InspectionHdr.SetRange("Sales Call-Off ID ", Rec."Call-Off No.");
                    InspectionHdr.SetRange("Sales Trip Line no", rec."Line No.");
                    if InspectionHdr.FindFirst() then begin
                        InspectionHdr."WB Ticket No" := rec."WB Ticket No.";
                        // InspectionHdr."Vehicle No" := rec."Vehicle/Equipment No.";
                        InspectionDataSheet.SetRecord(InspectionHdr);
                        InspectionDataSheet.Run;
                    end;
                end;
            }

            action("Show Booking Document")
            {
                ApplicationArea = All;
                Caption = 'Show Booking Document';
                Image = Document;

                trigger OnAction()
                var
                    Booking: Record "Booking Header_POC-Log_Shp";
                    BookingCard: Page "Booking Card_POC-Log_Shp";
                begin
                    if Booking.Get(Rec."Booking No.") then begin
                        BookingCard.SetRecord(Booking);
                        BookingCard.Run;
                    end;
                end;
            }
            action("CreateInspection")
            {
                ApplicationArea = All;
                Caption = 'Create Inspection';
                Image = CreateDocument;
                trigger OnAction()
                begin
                    rec.CreateSalesTripInspection();
                end;
                // end;
            }

            //tmy adarsh // 3-2-25
            action("Remove Wb ticket")
            {
                ApplicationArea = All;
                Caption = 'Remove Wb ticket';
                Image = Delete;
                trigger OnAction()
                var
                    salestrip: Record "Sales_Trip_Planner_POC-Log_Shp";
                begin
                    salestrip.Reset();
                    salestrip.SetRange("Document No.", rec."Document No.");
                    if salestrip.FindFirst() then begin
                        if Dialog.Confirm('Do you want to delete the WB Ticket no %1 and Quantity loaded %2?', false, rec."WB Ticket No.", rec."Quantity Loaded") then begin
                            rec."WB Ticket No." := '';
                            rec."Quantity Loaded" := 0;
                            rec.Modify();
                        end;
                    end;
                end;
                //tmy adarsh // 3-2-25

            }

            action("Other Comments")
            {
                ApplicationArea = All;
                Caption = 'Other Comments';
                // Promoted = true;
                // PromotedCategory = Process;
                Image = ViewComments;

                trigger OnAction()
                var
                    SalesCommentLine: Record "Sales Comment Line";
                begin
                    //TMY/Samia//041023
                    SalesCommentLine.Reset();
                    SalesCommentLine.SetRange("No.", Rec."Sales Order No.");
                    SalesCommentLine.SetRange("Document Line No.", Rec."Sales Order Line No.");
                    Page.RunModal(Page::"Sales Comment Sheet", SalesCommentLine);
                end;
            }


        }
    }
    trigger OnAfterGetRecord()
    var
        CallOff: Record "SalesCall-offHdr_POC-Log_Shp";
    begin
        CallOff.SetRange("Call-off ID", rec."Call-Off No.");
        if CallOff.FindSet() then begin
            Rec."Contract No." := CallOff."Contract/Blanket Order No.";
        end;
    end;

    trigger OnModifyRecord(): Boolean
    var
        SalesTripLine: Record "Sales_Trip_Planner_POC-Log_Shp";

    begin
        // SalesTripLine.Reset();
        // SalesTripLine.SetRange("Document No.", rec."Document No.");
        // SalesTripLine.SetRange("Booking No.", rec."Booking No.");
        // SalesTripLine.SetRange("Call-Off No.", rec."Call-Off No.");
        // if SalesTripLine.FindFirst() then begin
        //     if SalesTripLine."Call-Off No." = xRec."Call-Off No." then
        //         rec."Original Quantity" := xRec."Original Quantity";
        // end;
    end;

    trigger OnAfterGetCurrRecord()
    var
        CallOff: Record "SalesCall-offHdr_POC-Log_Shp";
        SalesTripPlanner: Record "Sales_Trip_Planner_POC-Log_Shp";
        SalesLine: Record "Sales Line";
        RecItem: record Item;
    begin
        // if rec."Equipment Type" = rec."Equipment Type"::"Bulk Shipment" then begin
        //     QtyEditable := true;
        // end;
        CallOff.SetRange("Call-off ID", rec."Call-Off No.");
        if CallOff.FindSet() then begin
            Rec."Ship to Party" := CallOff."Customer Name";
            Rec."Contract No." := CallOff."Contract/Blanket Order No.";
            Rec."Call-Off No." := CallOff."Call-off ID";
            Rec."Sales Order No." := CallOff."Sales Order No.";
            Rec."Sales Order Line No." := CallOff."Sales Line No.";
            Rec."Customer PO No." := CallOff."Customer PO";
            Rec.Description := CallOff.Description;
            Rec."Description 2 " := CallOff."Description 2";
            Rec."Packaging Description " := CallOff."Packing Description";
            Rec."Loading Location" := CallOff."Warehouse Location";
            // Rec."Equipment Type" := CallOff."Equipment Type";
            SalesLine.Reset();
            SalesLine.SetRange("Document No.", CallOff."Sales Order No.");
            SalesLine.SetRange("Line No.", CallOff."Sales Line No.");
            if SalesLine.FindFirst() then Rec."Blanket Order Line No." := SalesLine."Blanket Order Line No.";
        end;

    end;

    var
        QtyEditable: Boolean;
        OrGQty: Decimal;
        Rem: Decimal;
        QC: Record "Sales Trip Planner QC";
}
