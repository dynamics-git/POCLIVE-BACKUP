page 50027 "Sales Trip Planner Line List"
{
    ApplicationArea = All;
    Caption = 'Sales Trip Planner Line List';
    PageType = List;
    SourceTable = "Sales_Trip_Planner_POC-Log_Shp";
    UsageCategory = Administration;
    Editable = false;
    layout
    {
        area(content)
        {
            repeater(General)
            {
                field("Document No."; Rec."Document No.")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Document No. field.';
                }

                field("Ship to Party"; Rec."Ship to Party")
                {
                    ToolTip = 'Specifies the value of the Ship to Party field.';
                    ApplicationArea = All;
                }
                field("Contract No."; Rec."Contract No.")
                {
                    ToolTip = 'Specifies the value of the Contract No. field.';
                    ApplicationArea = All;
                }
                field("Booking No."; Rec."Booking No.")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Booking No. field.';
                    Editable = false;
                }
                field("Call-Off No."; Rec."Call-Off No.")
                {
                    ToolTip = 'Specifies the value of the Call-Off No. field.';
                    ApplicationArea = All;
                    trigger OnLookup(var Text: Text): Boolean
                    var
                        BooKingLine: Record "SalesCall-offHdr_POC-Log_Shp";
                        BooKingLine2: Record "Booking Header_POC-Log_Shp";
                    begin
                        BooKingLine.Reset();
                        BooKingLine.SetRange("Booking No.", Rec."Booking No.");
                        if Page.RunModal(Page::"Sales CallOff List", BooKingLine) = Action::LookupOK then
                            Rec."Call-Off No." := BooKingLine."Call-off ID";
                        if Rec."Call-Off No." <> '' then begin
                            Rec.InsertSalesTripPlan(Rec."Call-Off No.");
                            //  Rec.CreateEntry();
                        end;
                        //  CurrPage.Update();
                    end;
                }
                field("Spec ID"; Rec."Spec ID")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Spec ID field.';
                }

                field("Item no."; rec."Item no.")
                {
                    ApplicationArea = all;
                }

                field("Sales Order No."; Rec."Sales Order No.")
                {
                    ToolTip = 'Specifies the value of the Sales Order No. field.';
                    ApplicationArea = All;
                    Editable = false;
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
                field("Description 2 "; Rec."Description 2 ")
                {
                    ToolTip = 'Specifies the value of the Description 2  field.';
                    ApplicationArea = All;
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
                }

                // TMY / ADARSH / 12-04-2024
                field("Shipment Method Code"; "Shipment Method Code")
                {
                    ApplicationArea = all;
                }
                field("Bill-to Address"; "Bill-to Address")
                {
                    ApplicationArea = all;
                }
                field("Bill-to Address 2"; "Bill-to Address 2")
                {
                    ApplicationArea = all;

                }
                field("Bill-to Post Code"; "Bill-to Post Code")
                {
                    ApplicationArea = all;
                }
                field("Sell-to Country/Region Code"; "Sell-to Country/Region Code")
                {
                    ApplicationArea = all;
                }
                // TMY / ADARSH / 12-04-2024

                field("Quantity to Load"; Rec."Quantity to Load")
                {
                    ToolTip = 'Specifies the value of the Quantity to Load field.';
                    ApplicationArea = All;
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
                }
                field("Undelivered Quantity"; Rec."Undelivered Quantity")
                {
                    ToolTip = 'Specifies the value of the Undelivered Quantity field.';
                    ApplicationArea = All;
                }
                field("Loading Location"; Rec."Loading Location")
                {
                    ToolTip = 'Specifies the value of the Loading Location field.';
                    ApplicationArea = All;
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
                    ToolTip = 'Specifies the value of the Quantity Loaded field.';
                    ApplicationArea = All;
                }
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
                    InspectionHdr.SetRange("Purch Call-Off Id", Rec."Call-Off No.");
                    if InspectionHdr.FindFirst() then begin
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
                Visible = false;
                trigger OnAction()
                var
                    NoSeriesMgt: Codeunit NoSeriesManagement;
                    QualitySetup: Record "Quality Control Setup";
                    NoSeries: Record "No. Series";
                    InspectionHdr: Record "Inspection Datasheet Header";
                    CallOff: Record "SalesCall-offHdr_POC-Log_Shp";
                    SalesTripPlanner: Record "Sales_Trip_Planner_POC-Log_Shp";
                    Customer: Record Customer;
                    InspectionDataSheet: Page "Inspection Data Sheet";
                    InspData: Codeunit "Inspection Data Sheets";
                begin
                    InspectionHdr.Reset();
                    InspectionHdr.SetRange("Purch Call-Off Id", Rec."Call-Off No.");
                    InspectionHdr.SetRange("Purch Trip Planner Entry No", Rec."Entry No.");
                    if not InspectionHdr.FindFirst() then begin
                        SalesTripPlanner.Reset();
                        SalesTripPlanner.SetRange(SalesTripPlanner."Call-Off No.", Rec."Call-Off No.");
                        SalesTripPlanner.SetRange(SalesTripPlanner."Entry No.", Rec."Entry No.");
                        if SalesTripPlanner.FindFirst() then begin
                            CallOff.Reset();
                            CallOff.SetRange(CallOff."Call-off ID", SalesTripPlanner."Call-Off No.");
                            if CallOff.FindFirst() then begin
                                InspectionHdr.Init();
                                QualitySetup.Get();
                                NoSeriesMgt.TestManual(QualitySetup."Inspection Datasheet Nos.");
                                if NoSeries.Get(QualitySetup."Inspection Datasheet Nos.") then begin
                                    InspectionHdr."No." := NoSeriesMgt.GetNextNo(QualitySetup."Inspection Datasheet Nos.", WORKDATE, true);
                                end;
                                Rec."No. of Inspection" := Rec."No. of Inspection" + 1;
                                Rec.Modify();
                                InspectionHdr.Validate("Item No.", CallOff."Item No. ");
                                InspectionHdr."Spec ID" := CallOff."Specification ID";
                                InspectionHdr."Item Description" := SalesTripPlanner.Description;
                                InspectionHdr."Description 2" := SalesTripPlanner."Description 2 ";
                                InspectionHdr."Customer No." := CallOff."Customer No.";
                                InspectionHdr."Sales Order No." := CallOff."Sales Order No.";
                                InspectionHdr."Sales Line No" := CallOff."Sales Line No.";
                                InspectionHdr.Location := CallOff."Warehouse Location";
                                InspectionHdr."Document Type" := InspectionHdr."Document Type"::Shipment;
                                if Customer.Get(InspectionHdr."Customer No.") then begin
                                    InspectionHdr."Customer Name" := Customer.Name;
                                    InspectionHdr."Customer Name 2" := Customer."Name 2";
                                    InspectionHdr."Customer Address" := Customer.Address;
                                    InspectionHdr."Customer Address2" := Customer."Address 2";
                                    InspectionHdr."Contact Person" := Customer.Contact;
                                end;
                                InspectionHdr."Customer PO No." := CallOff."Customer PO";
                                InspectionHdr."Purch Call-Off Id" := Rec."Call-Off No.";
                                InspectionHdr."Purch Trip Planner Entry No" := Rec."Entry No.";
                                InspectionHdr.Insert();
                                InspData.InsertInspectionDataHeaderFromCallOff(InspectionHdr."No.", Rec."Spec ID");
                                //  SalesTripPlanner.Modify();
                                Message('Inspection Data Sheet for selected trip planner created. \You will be directed to the document.');
                                if InspectionHdr.Get(InspectionHdr."No.") then begin
                                    InspectionDataSheet.SetRecord(InspectionHdr);
                                    InspectionDataSheet.Run();
                                end;
                            end;
                        end;
                    end
                    else begin
                        Message('Inspection data sheet already created for selected trip plan. \You will be directed to the document.');
                        if InspectionHdr.Get(InspectionHdr."No.") then begin
                            InspectionDataSheet.SetRecord(InspectionHdr);
                            InspectionDataSheet.Run();
                        end;
                    end;
                end;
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
    trigger OnAfterGetCurrRecord()
    var
        CallOff: Record "SalesCall-offHdr_POC-Log_Shp";
        SalesTripPlanner: Record "Sales_Trip_Planner_POC-Log_Shp";
        SalesLine: Record "Sales Line";
    begin
        CallOff.SetRange("Call-off ID", rec."Call-Off No.");
        if CallOff.FindFirst() then begin
            Rec."Ship to Party" := CallOff."Customer Name";
            Rec."Contract No." := CallOff."Contract No.";
            Rec."Call-Off No." := CallOff."Call-off ID";
            Rec."Sales Order No." := CallOff."Sales Order No.";
            Rec."Sales Order Line No." := CallOff."Sales Line No.";
            Rec."Customer PO No." := CallOff."Customer PO";
            Rec.Description := CallOff.Description;
            Rec."Description 2 " := CallOff."Description 2";
            Rec."Packaging Description " := CallOff."Packing Description";
            Rec."Loading Location" := CallOff."Warehouse Location";
            Rec."Equipment Type" := CallOff."Equipment Type";
            // TMY / ADARSh / 14-4-24
            rec."Shipment Method Code" := CallOff."Shipment Method Code";
            rec."Sell-to Customer No." := CallOff."Sell-to Customer No.";
            rec."Bill-to Address" := CallOff."Bill-to Address";
            rec."Bill-to Address 2" := CallOff."Bill-to Address 2";
            rec."Bill-to Post Code" := CallOff."Bill-to Post Code";
            rec."Sell-to Country/Region Code" := CallOff."Sell-to Country/Region Code";
            // TMY / ADARSh / 14-4-24

            SalesLine.Reset();
            SalesLine.SetRange("Document No.", CallOff."Sales Order No.");
            SalesLine.SetRange("Line No.", CallOff."Sales Line No.");
            if SalesLine.FindFirst() then
                Rec."Blanket Order Line No." := SalesLine."Blanket Order Line No.";
        end;
    end;

    var
    
        QC: Record "Sales Trip Planner QC";
}
