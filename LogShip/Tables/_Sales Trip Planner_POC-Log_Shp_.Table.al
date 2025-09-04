table 50255 "Sales_Trip_Planner_POC-Log_Shp"
{
    Caption = 'Sales Trip Planner';
    DataClassification = CustomerContent;

    fields
    {
        field(1; "No. of Trips/Equipment"; Integer)
        {
            Caption = 'No. of Trips/Equipment';
        }
        field(2; "Ship to Party"; Text[100])
        {
            Caption = 'Customer Name';
            //Editable = false;

        }
        field(3; "Contract No."; Code[20])
        {
            Caption = 'Contract No.';
            //Editable = false;
        }
        field(4; "Call-Off No."; Code[20])
        {
            Caption = 'Call-Off No.';
            TableRelation = "SalesCall-offHdr_POC-Log_Shp";
        }
        field(5; "Sales Order No."; Code[20])
        {
            Caption = 'Sales Order No.';
        }
        field(6; "Sales Order Line No."; Integer)
        {
            Caption = 'Sales Order Line No.';
        }
        field(7; "Blanket Order Line No."; Integer)
        {
            Caption = 'Blanket Order Line No.';
            //Editable = false;

        }
        field(8; "Entry No."; Integer)
        {
            Caption = 'Entry No.';
        }
        field(9; "Customer PO No."; Code[35])
        {
            Caption = 'Customer PO No.';
        }
        field(10; "HS Code"; Code[20])
        {
            Caption = 'HS Code';
            //Editable = false;

        }
        field(11; Description; Text[100])
        {
            Caption = 'Description';
            //Editable = false;

        }
        field(12; "Description 2 "; Text[50])
        {
            Caption = 'Description 2 ';
            //Editable = false;

        }
        field(13; "Product Type"; Option)
        {
            Caption = 'Product Type';
            OptionMembers = "Non-DG","DG";
        }
        field(60; "Packaging Types"; code[20])
        {
            Caption = 'Packaging Types';
        }
        field(14; "Packaging Description "; Text[50])
        {
            Caption = 'Packaging Description ';
            //Editable = false;
        }
        field(15; "Quantity to Load"; Decimal)
        {
            Caption = 'Quantity to Load';
            DecimalPlaces = 0 : 5;
            trigger OnValidate()
            var
                TripPlanner: Record "Sales_Trip_Planner_POC-Log_Shp";
            begin
                // if "Quantity to Load" <> 0 then begin
                //     TripPlanner.Reset();
                //     TripPlanner.SetRange("Call-Off No.", "Call-Off No.");
                //     if TripPlanner.FindLast() then begin
                //         "No. of Trips/Equipment" := "No. of Trips/Equipment" + 1;
                //     end else
                //         "No. of Trips/Equipment" := 1;
                // end;
            end;
        }
        // field(16; "Units of Packages"; Decimal)
        // {
        //     Caption = 'Units of Packages';
        //     DataClassification = ToBeClassified;
        // }
        field(17; "Contract/Requested Quantity"; Decimal)
        {
            Caption = 'Contract/Requested Quantity';
        }
        field(18; "Delivered Quantity"; Decimal)
        {
            Caption = 'Delivered Quantity';
            //Editable = false;

        }
        field(19; "Undelivered Quantity"; Decimal)
        {
            Caption = 'Undelivered Quantity';
            //Editable = false;

        }
        field(20; "Loading Location"; Code[20])
        {
            Caption = 'Loading Location';
            //Editable = false;

        }
        field(21; Bulkers; Text[50])
        {
            Caption = 'Bulkers';
        }
        field(22; "FJB Tank No."; Code[20])
        {
            Caption = 'FJB Tank No.';
        }
        field(23; "MPOB Status "; Text[20])
        {
            Caption = 'MPOB Status ';
        }
        field(24; Transporter; Code[20])
        {
            Caption = 'Transporter';
        }
        field(25; "Vehicle/Equipment No."; Code[20])
        {
            Caption = 'Vehicle/Equipment No.';
        }
        field(26; "Seal No."; Code[100])
        {
            Caption = 'Seal No.';
        }
        field(27; "Trips Arrangement "; Integer)
        {
            Caption = 'Trips Arrangement ';
        }
        field(28; "Forwarding Agent"; Code[20])
        {
            Caption = 'Forwarding Agent';
        }
        field(29; "PI Status"; Text[20])
        {
            Caption = 'PI Status';
        }
        field(30; "K2 No."; Code[20])
        {
            Caption = 'K2 No.';
        }
        field(31; "Date Receipt Original K2"; Date)
        {
            Caption = 'Date Receipt Original K2';
        }
        field(32; "CCP Agent"; Code[20])
        {
            Caption = 'CCP Agent';
        }
        field(33; "CCP No. Status"; Text[20])
        {
            Caption = 'CCP No. Status';
        }
        field(34; "Finance Approval Status"; Text[20])
        {
            Caption = 'Finance Approval Status';
        }
        field(35; "Sales Costing (Trans&Serv)"; Decimal)
        {
            Caption = 'Sales Costing (Transport & Service)';
        }
        field(36; "Estimated Costing (Trans&Serv)"; Decimal)
        {
            Caption = 'Estimated Costing (Transport & Service)';
        }
        field(37; "Actual Costing "; Decimal)
        {
            Caption = 'Actual Costing ';
        }
        field(38; "WB Ticket No."; Code[20])
        {
            Caption = 'WB Ticket No.';
            trigger OnValidate()
            begin

                SalesAndRecivableSetup.Get();
                IF NOT SalesAndRecivableSetup."Disable Auto Inspect" then begin
                    if ("WB Ticket No." <> '') then
                        CreateSalesTripInspection;
                end;
            end;
        }
        field(39; "Actual Date Truck In"; Date)
        {
            Caption = 'Actual Date Truck In';
        }
        field(40; "Date Loaded"; Date)
        {
            Caption = 'Date Loaded';
        }
        field(41; "Actual Date Truck Out"; Date)
        {
            Caption = 'Actual Date Truck Out';
        }
        field(42; "Planned Date Truck In"; Date)
        {
            Caption = 'Planned Date Truck In';
        }
        field(43; "Planned Date Truck Out"; Date)
        {
            Caption = 'Planned Date Truck Out';
        }
        field(44; "Quantity Loaded"; Decimal)
        {
            Caption = 'Quantity Loaded';
            DecimalPlaces = 0 : 5;
            trigger OnValidate()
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
                    InspectionHdr."Quantity Loaded" := rec."Quantity Loaded";
                    InspectionHdr.Modify();
                end;
            end;


        }
        field(45; "Pre-Advise Status to Frwd Agt"; Text[20])
        {
            Caption = 'Pre-Advise Status to Forwarding Agent';
        }
        field(46; "VGM Cut Off Time"; Time)
        {
            Caption = 'VGM Cut Off Time';
        }
        field(47; "VGM Status to Port or Frwd Agt"; Text[20])
        {
            Caption = 'VGM Status to Port or Forwarding Agent';
        }
        field(48; "VGM Status to Carr or Frht Agt"; Text[20])
        {
            Caption = 'VGM Status to Carrier or Freight Agent';
        }
        field(49; "Flexibag Tare Weight"; Decimal)
        {
            Caption = 'Flexibag Tare Weight';
            //Editable = false;

        }
        field(50; "Gross Weight"; Decimal)
        {
            Caption = 'Gross Weight';
            //Editable = false;

        }
        field(51; "Net Weight"; Decimal)
        {
            Caption = 'Net Weight';
            //Editable = false;

        }
        field(52; "Tare Weight"; Decimal)
        {
            Caption = 'Tare Weight';
            //Editable = false;

        }
        field(53; "No. of Pallets"; Integer)
        {
            Caption = 'No. of Pallets';
        }
        field(54; "No. of Packages"; Integer)
        {
            Caption = 'No. of Packages';
        }
        // field(55; "Equipment Type"; option)
        // {
        //     // Caption = 'Equipment Type';
        //     //TMY/Samia//021023//Sales call off equipment type is changed to option
        //     OptionMembers = " ","Isotank","Flexitank","Container","Chartered Lorry","Lorry","Tanker","Flexibags";

        //     Caption = 'Equipment Type';
        //     // OptionMembers = " ","Lorry","Tanker","Isotank","Container","Flexibags";
        // }
        field(55; "Equipment Type"; option)
        {
            DataClassification = ToBeClassified;
            // OptionMembers = " ","20ft GP","20ft Felxibag","20ft Isotank","20ft Isotank by road","40ft GP","40ft HC","LCL Lorry","LCL Shipment","Air Freight","Unknown","Road Tanker","Chartered Lorry","Bulk Shipment";
            OptionMembers = " ","20ft GP","20ft Flexibag","20ft Isotank","20ft Isotank by road","40ft GP","40ft HC","LCL Lorry","LCL Shipment","Air Freight","Unknown","Road Tanker","Chartered Lorry","Bulk Shipment";

            Caption = 'Vehicle/Equipment Type';
            // Editable = false;


        }
        field(66; "Booking No."; Code[20])
        {
            Caption = 'Booking No.';
            DataClassification = ToBeClassified;
        }
        field(67; "Booking Line No."; Integer)
        {
            Caption = 'Booking Line No.';
            DataClassification = ToBeClassified;
        }
        field(16; "No. of Inspection"; Integer)
        {
            Caption = 'No. of Inspection';
            //Editable = false;
        }
        field(56; "Document No."; Code[20])
        {
            DataClassification = ToBeClassified;
            //Editable = false;
            Caption = 'Trip Plan No.';
        }
        field(57; "Spec ID"; Code[20])
        {
            DataClassification = ToBeClassified;
            //Editable = false;
        }
        //PMS 47
        //TMY/Samia//030123
        field(58; "Original Quantity"; Decimal)
        {
            DataClassification = ToBeClassified;
            Caption = 'Original Quantity';
            DecimalPlaces = 0 : 5;
            //Editable = false;

        }
        field(59; "Completely Shipped"; Boolean)
        {
            DataClassification = ToBeClassified;
            Caption = 'Completely Shipped';
            //Editable = false;

        }
        field(61; "PACKED ITEM"; CODE[20])
        {
            DataClassification = ToBeClassified;
            //Editable = false;

        }
        field(62; "Item no."; Code[20])
        {
            DataClassification = ToBeClassified;
            //Editable = false;

        }

        // TMY / ADARSH / 12-4-24

        field(63; "Shipment Method Code"; code[10])
        {
            DataClassification = ToBeClassified;
        }

        field(64; "Sell-to Customer No."; code[20])
        {
            DataClassification = ToBeClassified;
            //Editable = false;

        }
        field(65; "Bill-to Address"; Text[100])
        {
            DataClassification = ToBeClassified;
            //Editable = false;

        }
        field(68; "Bill-to Address 2"; Text[50])
        {
            DataClassification = ToBeClassified;
            //Editable = false;

        }
        field(69; "City"; Text[30])
        {
            DataClassification = ToBeClassified;
        }
        field(70; "Bill-to Post Code"; code[20])
        {
            DataClassification = ToBeClassified;

        }
        field(71; "Sell-to Country/Region Code"; code[10])
        {
            DataClassification = ToBeClassified;
            //Editable = false;


        }
        field(72; "Carrier Ref. Booking No."; code[30])
        {
            DataClassification = ToBeClassified;
            //Editable = false;

        }
        field(73; "Final Destination"; Text[50])
        {
            DataClassification = ToBeClassified;
            //Editable = false;

        }
        field(74; "Port Of Loading"; text[50])
        {
            DataClassification = ToBeClassified;
            //Editable = false;

        }

        field(75; "Vessel Closing Rmks (ETD date)"; Date)
        {
            DataClassification = ToBeClassified;
            //Editable = false;

        }
        field(76; "Unit of Measure Code"; code[20])
        {
            DataClassification = ToBeClassified;
        }

        field(77; "Type"; Option)
        {
            //TMY/Samia//260923
            Caption = 'Type (Export/Local)';
            OptionMembers = " ","Export","Local";
            //Editable = false;
        }
        field(78; "Line No."; Integer)
        {
            DataClassification = ToBeClassified;
            Caption = 'Sales Trip Line No.';
            // AutoIncrement = true;
        }

        field(79; "Order Type"; Option)
        {
            Caption = 'Order Type';
            OptionMembers = " ","25- PO Receiving","31- Sales Contract Delivery","50- Warehouse Receive","51- Warehouse Issuing","92- Location Transfer";
        }
        field(80; "PPD Est Gross Weight"; Decimal)
        {
            DataClassification = ToBeClassified;
        }

        field(81; "Cargo Readiness Date"; Date)
        {
            DataClassification = ToBeClassified;
        }
        field(82; "Delivery Number"; code[20])
        {
            DataClassification = ToBeClassified;
        }
        // TMY / ADARSH / 12-4-24

        // TMY / ADARSH / 30-04-24
        field(83; "RSPO Certification No."; code[20])
        {
            DataClassification = ToBeClassified;
            //Editable = false;

        }
        field(84; "RSPO Expiry Date"; Date)
        {
            DataClassification = ToBeClassified;
            Caption = 'RSPO Expiry Date';
            //Editable = false;

        }
        field(85; "Marking No."; Code[20])
        {
            Caption = 'Marking No.';
            DataClassification = ToBeClassified;
            //Editable = false;

            // TableRelation = "Marking Header_POC-Sales"."Marking No.";
        }

        // TMY /ADARSH / 30-6-24
        field(86; "Bin Code"; Code[20])
        {
            DataClassification = ToBeClassified;
            // TableRelation = Bin;
        }
        // TMY /ADARSH / 30-6-24
        field(87; "Product Gross Weight"; Decimal)
        {
            DataClassification = ToBeClassified;
            //Editable = false;

        }
        field(88; "Product Net Weight"; Decimal)
        {
            DataClassification = ToBeClassified;
            //Editable = false;

        }
        field(89; "Country Name"; Text[50])
        {
            DataClassification = ToBeClassified;
            //Editable = false;
        }
        field(90; "Base unit of Measure"; code[10])
        {
            DataClassification = ToBeClassified;
            //Editable = false;

        }
        field(91; "Quantity (Base)"; Decimal)
        {
            DataClassification = ToBeClassified;
            DecimalPlaces = 0 : 5;

            //Editable = false;

        }

        field(92; "Unit Cost"; Decimal)
        {
            DataClassification = ToBeClassified;
        }
        field(93; "Currency Code"; Code[10])
        {
            TableRelation = Currency;
        }
        field(94; "WB Status"; Option)
        {
            DataClassification = ToBeClassified;
            OptionMembers = " ","Ready to Post";
        }
        field(95; "POC UOM"; code[10])
        {
            DataClassification = ToBeClassified;
        }
        field(96; "Feeder Vessel"; Text[100])
        {
            DataClassification = ToBeClassified;
        }
        field(97; "Incoterm Destination"; Code[20])
        {
            DataClassification = ToBeClassified;
        }
        //TMY /AYAN / 131124 / BUG380 - added two fields. 
        field(60100; "Final Destination Description"; text[50])
        {
            DataClassification = ToBeClassified;
        }
        field(60101; "Final Destination Country"; text[50])
        {
            DataClassification = ToBeClassified;
        }
        //TMY / AYAN / 050125 / adding a boolean to control multiple inspection
        field(60102; "Inspection Created"; Boolean)
        {
            DataClassification = ToBeClassified;
        }
        // Tmy // Adarsh // 23-02-25 // bulk shipment field required for report
        field(50113; "Bulkship Qty Loaded"; Decimal)
        {
            DataClassification = ToBeClassified;
            DecimalPlaces = 3;

        }
        field(50114; "Equipment Tare Weight(kg)"; Decimal)
        {
            DataClassification = ToBeClassified;
            DecimalPlaces = 3;
            // Editable = false;
        }
        // Tmy // Adarsh // 23-02-25 // bulk shipment field required for report
        // TMY / ADARSH / 23-6-25
        field(50115; Palatalized; Boolean)
        {
            DataClassification = ToBeClassified;
            Caption = 'Palletized';
        }
        // TMY / ADARSH / 23-6-25

    }
    keys
    {
        key(PK; "Document No.", "Booking No.", "Call-Off No.", "Entry No.", "Line No.")
        {
            Clustered = true;
        }
        key(PK2; "Document No.", "Booking Line No.")
        {

        }
    }

    trigger OnInsert()
    Var
        TripPlanner: Record "Sales_Trip_Planner_POC-Log_Shp";
        SalesTripPlanner: Record "Sales_Trip_Planner_POC-Log_Shp";
        SalesTripPlanner2: Record "Sales_Trip_Planner_POC-Log_Shp";
        SalesCallOff: Record "SalesCall-offHdr_POC-Log_Shp";
        SalesTripLine: Record "Sales_Trip_Planner_POC-Log_Shp";

    begin

        // if rec."Equipment Type" = rec."Equipment Type"::"Bulk Shipment" then begin
        //     QtyEditable := true;
        // end;
        if rec."Quantity to Load" > 0 then begin
            rec."WB Status" := rec."WB Status"::"Ready to Post";
        end;

        // SalesTripLine.Reset();
        // SalesTripLine.SetRange("Call-Off No.", rec."Call-Off No.");
        // if SalesTripLine.FindFirst() then begin
        //     if SalesTripLine."Call-Off No." = xRec."Call-Off No." then
        //         "Original Quantity" := xRec."Original Quantity";
        // end;
        // TripPlanner.Reset();
        // TripPlanner.SetRange("Call-Off No.", "Call-Off No.");
        // if TripPlanner.FindLast() then begin
        //     "Entry No." := "Entry No." + 1;
        // end;

        //TMY/Samia//041023
        SalesTripPlanner.Reset();
        SalesTripPlanner.SetRange("Call-Off No.", Rec."Call-Off No.");
        if SalesTripPlanner.FindLast() then begin
            Rec."Entry No." := SalesTripPlanner."Entry No." + 1;
            //TMY/Samia//041023//To ensure the booking no is inserted so the filter will work in booking page
            SalesCallOff.Reset();
            SalesCallOff.SetRange("Call-off ID", SalesTripPlanner."Call-Off No.");
            if SalesCallOff.FindFirst() then begin
                Rec."Booking No." := SalesCallOff."Booking No.";
                Rec."Booking Line No." := SalesCallOff."Booking Line No.";
            end;
        end
        else begin
            Rec."Entry No." := 1;
            SalesCallOff.Reset();
            SalesCallOff.SetRange("Call-off ID", Rec."Call-Off No.");
            if SalesCallOff.FindFirst() then begin
                Rec."Booking No." := SalesCallOff."Booking No.";
                Rec."Booking Line No." := SalesCallOff."Booking Line No.";
            end;
        end;

        SalesTripPlanner.Reset();
        SalesTripPlanner.SetRange("Booking No.", Rec."Booking No.");
        if SalesTripPlanner.FindLast() then
            Rec."No. of Trips/Equipment" := SalesTripPlanner."No. of Trips/Equipment" + 1
        else
            Rec."No. of Trips/Equipment" := 1;

    end;

    trigger OnModify()
    begin
        SalesAndRecivableSetup.Get();
        IF NOT SalesAndRecivableSetup."Disable Auto Inspect" then begin
            if xrec."WB Ticket No." <> "WB Ticket No." then begin
                CreateSalesTripInspection;
            end;
        end;
        // rec.Modify();
        // InsertFromAPI();
    end;

    trigger OnDelete()
    var
        SalesTripQC: Record "Sales Trip Planner QC";
    begin
        if rec."WB Ticket No." <> '' then error('Sales Trip Line cannot be deleted as WB Ticket No. %1 already exists in the line ', rec."WB Ticket No.");
        SalesTripQC.Reset();
        SalesTripQC.SetRange("Document No.", Rec."Document No.");
        SalesTripQC.SetRange("Booking No.", Rec."Booking No.");
        SalesTripQC.SetRange("Call-Off No.", Rec."Call-Off No.");
        SalesTripQC.SetRange("Entry No.", rec."Entry No.");
        //SalesTripQC.Delete(); //MR 18022024
    end;
    //
    Procedure InsertSalesTripPlan(CallOfID: Code[20])
    var
        SalesTripPlanner: Record "Sales_Trip_Planner_POC-Log_Shp";
        SalesTripPlanner2: Record "Sales_Trip_Planner_POC-Log_Shp";
        LineNo: Integer;
        CallOff: Record "SalesCall-offHdr_POC-Log_Shp";
        NoOfTrips: Integer;
        EntryNo: Integer;
        TripPlanHdr: Record "Sales Trip Plan Header";
        NewLineNo: Integer;
        items: Record Item;
        salesLine: Record "Sales Line";
        book: Record "Booking Header_POC-Log_Shp";

    Begin
        if TripPlanHdr.Get(Rec."Document No.") then;
        Clear(NoOfTrips);
        Clear(EntryNo);
        Clear(NewLineNo);
        CallOff.Reset();
        CallOff.SetRange("Call-off ID", CallOfID);
        if CallOff.FindFirst() then;
        SalesTripPlanner2.Reset();
        SalesTripPlanner2.SetRange("Booking No.", Rec."Booking No.");
        SalesTripPlanner2.SetRange("Document No.", Rec."Document No.");
        If SalesTripPlanner2.FindLast() then begin
            LineNo := SalesTripPlanner2."Booking Line No.";
            NoOfTrips := SalesTripPlanner2."No. of Trips/Equipment" + 1;
            EntryNo := SalesTripPlanner2."Entry No." + 1;
            NewLineNo := SalesTripPlanner2."Line No." + 10000;

        end
        else begin
            NoOfTrips := 1;
            EntryNo := 1;
            NewLineNo := 10000;
        end;

        /*
        SalesTripPlanner.Init();
        SalesTripPlanner."Booking No." := CallOff."Booking No.";
        SalesTripPlanner."Booking Line No." := CallOff."Booking Line No.";
        SalesTripPlanner."Ship to Party" := CallOff."Customer Name";
        SalesTripPlanner."Contract No." := CallOff."Contract No.";
        SalesTripPlanner."Call-Off No." := CallOff."Call-off ID";
        SalesTripPlanner."Sales Order No." := CallOff."Sales Order No.";
        SalesTripPlanner."Sales Order Line No." := CallOff."Sales Line No.";
        SalesTripPlanner."Customer PO No." := CallOff."Customer PO";
        SalesTripPlanner.Description := CallOff.Description;
        SalesTripPlanner."Description 2 " := CallOff."Description 2";
        SalesTripPlanner."Packaging Description " := CallOff."Packing Description";
        SalesTripPlanner."Loading Location" := CallOff."Warehouse Location";
        SalesTripPlanner."Equipment Type" := CallOff."Equipment Type";
        SalesTripPlanner."Equipment Type" := CallOff."Equipment Type";
        if not SalesTripPlanner.Insert() then
            SalesTripPlanner.Modify();
        */

        //TMY/Samia//040923//Ija's code had issues so fixed the entry no and no of trips here too 
        Rec.Init();
        rec."Line No." := NewLineNo;
        Rec."Entry No." := EntryNo;
        Rec."Booking No." := TripPlanHdr."Booking No";
        Rec."Spec ID" := CallOff."Specification ID";
        Rec."Booking Line No." := CallOff."Booking Line No.";
        Rec."Ship to Party" := CallOff."Customer Name";
        Rec."Contract No." := CallOff."Contract/Blanket Order No.";
        Rec."Sales Order No." := CallOff."Sales Order No.";
        Rec."Sales Order Line No." := CallOff."Sales Line No.";
        Rec."Customer PO No." := CallOff."Customer PO";
        Rec.Description := CallOff.Description;
        Rec."Description 2 " := CallOff."Description 2";
        Rec."Packaging Description " := CallOff."Packing Description";
        Rec."Loading Location" := CallOff."Warehouse Location";
        Rec."Equipment Type" := CallOff."Equipment Type";
        Rec."No. of Trips/Equipment" := NoOfTrips;
        // Rec."Quantity to Load" := CallOff.Quantity;
        rec."HS Code" := CallOff."HS Code";
        rec.City := CallOff.City;
        // rec."Base unit of Measure" := CallOff."Base unit of Measure";
        rec."Country Name" := CallOff."Country Name";
        rec."Quantity (Base)" := CallOff."Quantity (Base)";

        // TMY / ADARSH / 15-10-24
        rec."Feeder Vessel" := CallOff."Connecting Vessel";
        rec.Transporter := CallOff.Transporter;
        rec."Incoterm Destination" := CallOff."Incoterm Destination";
        // TMY / ADARSH / 15-10-24


        //PMS 47
        //TMY/Samia//030123
        // Rec."Original Quantity" := CallOff.Quantity;

        // TMY / ADARSH / 12-04-24

        rec."MPOB Status " := CallOff."MPOB Status";
        rec."Tare Weight" := CallOff."Tare Weight";
        rec.Type := CallOff.Type;
        rec."Carrier Ref. Booking No." := CallOff."Carrier Ref. Booking No.";
        rec."Unit of Measure Code" := CallOff."Unit of Measure Code";
        rec."Vessel Closing Rmks (ETD date)" := CallOff."Vessel Closing Rmks (ETD date)";
        rec."Port Of Loading" := CallOff."Port of Loading";
        rec."Final Destination" := CallOff."Final Destination";
        rec."Item no." := CallOff."Item No. ";
        rec."PACKED ITEM" := CallOff."PACKED ITEM";
        rec."Shipment Method Code" := CallOff."Shipment Method Code";
        rec."Sell-to Customer No." := CallOff."Sell-to Customer No.";
        rec."Bill-to Address" := CallOff."Bill-to Address";
        rec."Bill-to Address 2" := CallOff."Bill-to Address 2";
        rec."Bill-to Post Code" := CallOff."Bill-to Post Code";
        rec."Sell-to Country/Region Code" := CallOff."Sell-to Country/Region Code";
        rec."Order Type" := (CallOff."Order Type"); // Tmy / Adarsh 17-04-24
        rec."PPD Est Gross Weight" := CallOff."PPD Est Gross Weight";
        rec."Cargo Readiness Date" := CallOff."Cargo Readiness Date";
        rec."Delivery Number" := CallOff."Delivery Number";
        rec."RSPO Certification No." := CallOff."RSPO Certification No.";
        rec."RSPO Expiry Date" := CallOff."RSPO Expiry Date";
        rec."Marking No." := CallOff."Marking No.";
        rec."Blanket Order Line No." := CallOff."Cont/Blanket Order Line No.";
        rec."K2 No." := CallOff."K2 No.";
        rec."Original Quantity" := CallOff.Quantity;
        //TMY ADARSH 21-11-24 need sales order unit price in the STP unit cost filed 
        salesLine.Reset();
        salesLine.SetRange(salesLine."Line No.", "Sales Order Line No.");
        salesLine.SetRange("Document No.", "Sales Order No.");
        if salesLine.FindFirst() then begin
            rec."Unit Cost" := salesLine."Unit Price";
            rec."Currency Code" := salesLine."Currency Code";
        end;
        //TMY ADARSH 21-11-24 need sales order unit price in the STP unit cost filed 


        items.Reset();
        items.SetRange("No.", rec."Item no.");
        if items.FindFirst() then begin
            rec."Product Gross Weight" := items."Gross Weight";
            rec."Product Net Weight" := items."Net Weight";
            rec."Flexibag Tare Weight" := items."Flexibag Tare Weight";
            rec."Base unit of Measure" := items."Base Unit of Measure";
            rec."POC UOM" := items."POC Unit of Measure";
        end;
        //TMY /AYAN / 131124 / BUG380 - setting values of fields from call off table. 
        Rec."Final Destination Description" := CallOff."Final Destination Description";
        Rec."Final Destination Country" := CallOff."Final Destination Country";
        // tmy /ADARSH /12-04-24
        book.Reset();
        book.SetRange("Booking No.", rec."Booking No.");
        if book.FindFirst() then
            if book."Dangerous Goods" = true then
                rec."Product Type" := rec."Product Type"::DG;
        Rec.insert();
        //
        // if not SalesTripPlanner.Insert() then
        /*  if not Rec.insert() then begin
             Rec.Modify();
             CreateEntry();
         end; */ //MR 18022024
    End;

    procedure MakeQtyEditable()
    begin
        QtyEditable := true;
    end;

    procedure CreateEntry()
    var
        SalesTripQC: Record "Sales Trip Planner QC";
    begin
        SalesTripQC.Init();
        SalesTripQC."Document No." := Rec."Document No.";
        SalesTripQC."Booking No." := Rec."Booking No.";
        SalesTripQC."Call-Off No." := Rec."Call-Off No.";
        SalesTripQC."Entry No." := Rec."Entry No.";
        SalesTripQC.TransferFields(Rec);
        if not SalesTripQC.Insert() then
            SalesTripQC.Modify();
    end;

    procedure InsertFromAPI()
    var
        GetSourceDocOutbound: Codeunit "Get Source Doc. Outbound";
        SalesHeader: record "Sales Header";
        WarehouseShipLine: Record "Warehouse Shipment Line";
        TotalQty: Decimal;
    begin
        SalesHeader.Reset();
        SalesHeader.SetRange("No.", "Sales Order No.");
        if SalesHeader.FindFirst() then begin
            if (rec."WB Ticket No." <> '') AND (rec."Vehicle/Equipment No." <> '') then
                GetSourceDocOutbound.CreateFromSalesOrder(SalesHeader);
        end;
        // if WarehouseShipLine.Get("Sales Order No.") then
        // WarehouseShipLine.Reset();
        // WarehouseShipLine.SetRange("Source No.", "Sales Order No.");
        // if WarehouseShipLine.FindFirst() then begin
        //     begin
        //         repeat
        //             TotalQty += rec."Quantity to Load";
        //         until rec.Next() = 0;
        //         WarehouseShipLine.Quantity := TotalQty;
        //     end;
        // end;

        if not Find('=><') then
            Init();
    end;

    procedure CreateSalesTripInspection()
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
        DescGood: Record "Description of Goods";
    begin
        QtyLoaded := false;
        InspectionHdr.Reset();
        InspectionHdr.SetRange("Sales Call-Off ID ", Rec."Call-Off No.");
        // InspectionHdr.SetRange("Purch Trip Planner Entry No", Rec."Entry No.");
        if not InspectionHdr.FindFirst() then begin
            SalesTripPlanner.Reset();
            SalesTripPlanner.SetRange(SalesTripPlanner."Call-Off No.", Rec."Call-Off No.");
            SalesTripPlanner.SetRange(SalesTripPlanner."Entry No.", Rec."Entry No.");
            SalesTripPlanner.SetRange(SalesTripPlanner."Line No.", rec."Line No.");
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
                    InspectionHdr."Source Type" := InspectionHdr."Source Type"::"Out Bound";
                    InspectionHdr."Marking No." := CallOff."Marking No.";
                    InspectionHdr."Sales Call-Off ID " := CallOff."Call-off ID";
                    InspectionHdr."Blanket Sales Order No" := SalesTripPlanner."Contract No.";
                    // TMY / ADARSH / 14-10-24
                    InspectionHdr."Quantity Loaded" := rec."Quantity Loaded";

                    // tmy .// adarsh // 06-01-25
                    InspectionHdr."Unit of Measure Code" := rec."Unit of Measure Code";
                    // tmy .// adarsh // 06-01-25



                    // DescGood.Reset();
                    // DescGood.SetRange("Call off ID",rec."Call-Off No.");
                    // if DescGood.FindFirst() then begin

                    // end;
                    InspectionHdr."Sales Trip Line no" := "Line No.";
                    if Customer.Get(InspectionHdr."Customer No.") then begin
                        InspectionHdr."Customer Name" := Customer.Name;
                        InspectionHdr."Customer Name 2" := Customer."Name 2";
                        InspectionHdr."Customer Address" := Customer.Address;
                        InspectionHdr."Customer Address2" := Customer."Address 2";
                        InspectionHdr."Contact Person" := Customer.Contact;

                    end;
                    InspectionHdr.Quantity := Rec."Original Quantity";
                    InspectionHdr."Customer PO No." := CallOff."Customer PO";
                    // InspectionHdr."Purch Call-Off Id" := Rec."Call-Off No.";
                    // InspectionHdr."Vehicle No" := rec."Vehicle/Equipment No.";
                    // InspectionHdr."Isotank No." := rec."Vehicle/Equipment No.";

                    // TMY / ADARSH / 21-10-2024/ need to flow on different fileds in the Insp Header based on options in the STP
                    if (rec."Equipment Type" = rec."Equipment Type"::"20ft GP") or
                     (rec."Equipment Type" = rec."Equipment Type"::"20ft Flexibag") or
                      (rec."Equipment Type" = rec."Equipment Type"::"40ft GP") or
                      (rec."Equipment Type" = rec."Equipment Type"::"40ft HC") then
                        InspectionHdr."Container No" := rec."Vehicle/Equipment No.";

                    if (rec."Equipment Type" = rec."Equipment Type"::"20ft Isotank") or
                     (rec."Equipment Type" = rec."Equipment Type"::"20ft Isotank by road") then
                        InspectionHdr."Isotank No." := rec."Vehicle/Equipment No.";

                    if (rec."Equipment Type" = rec."Equipment Type"::"LCL Lorry") or
                     (rec."Equipment Type" = rec."Equipment Type"::"LCL Shipment") or
                      (rec."Equipment Type" = rec."Equipment Type"::"Air Freight") or
                      (rec."Equipment Type" = rec."Equipment Type"::"Road Tanker") or
                      (rec."Equipment Type" = rec."Equipment Type"::"Chartered Lorry") or
                      (rec."Equipment Type" = rec."Equipment Type"::"Bulk Shipment") then
                        InspectionHdr."Vehicle No" := rec."Vehicle/Equipment No.";
                    // tmy / ADARSH / 21-10-2024


                    InspectionHdr."WB Ticket No" := rec."WB Ticket No.";
                    InspectionHdr.Quantity := rec."Quantity to Load";
                    InspectionHdr."Quantity (Base)" := rec."Original Quantity";
                    InspectionHdr."Purch Trip Planner Entry No" := Rec."Entry No.";
                    InspectionHdr.Insert();
                    InspData.InsertInspectionDataHeaderFromCallOff(InspectionHdr."No.", Rec."Spec ID");
                    //  SalesTripPlanner.Modify();
                    Message('Inspection Data Sheet for selected trip planner created for line no. %1', "Line No.");
                    // if InspectionHdr.Get(InspectionHdr."No.") then begin
                    //     InspectionDataSheet.SetRecord(InspectionHdr);
                    //     InspectionDataSheet.Run();
                    // end;
                end;
            end;
        end
        else begin
            Message('Inspection data sheet already created for selected trip plan line no. %1', "Line No.");
            // if InspectionHdr.Get(InspectionHdr."No.") then begin
            //     InspectionDataSheet.SetRecord(InspectionHdr);
            //     InspectionDataSheet.Run();
        end;
    end;

    var
        QtyLoaded: Boolean;
        QtyEditable: Boolean;
        Rem: Decimal;
        SalesAndRecivableSetup: Record "Sales & Receivables Setup";

    // if not Find('=><') then
    //     Init();
}

