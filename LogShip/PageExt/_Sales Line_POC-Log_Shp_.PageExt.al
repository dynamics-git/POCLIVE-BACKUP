pageextension 50250 "Sales Line_POC-Log_Shp" extends "Sales Order Subform"
{
    layout
    {
        modify("Blanket Order No.")
        {
            Visible = true;
        }
        modify("Requested Delivery Date")
        {
            Visible = true;
            ShowMandatory = true;//TMY-ashik-8-oct-2024 bug 368
        }
        modify("Planned Delivery Date")
        {
            Visible = true;
            ShowMandatory = true;//TMY-ashik-8-oct-2024 bug 368
        }
        addafter("Unit of Measure")
        {
            field("Base unit of Measure"; "Base unit of Measure")
            {
                ApplicationArea = all;
            }
        }
        // modify()


        addafter("Location Code")
        {
            field("Spec ID"; "Spec ID") { ApplicationArea = all; ShowMandatory = true; }//TMY-ashik-8-oct-2024 bug 368-ShowMandatory = true;
            field("Quantity Accepted"; "Quantity Accepted") { ApplicationArea = all; Visible = false; }
            field("Quantity Rework"; "Quantity Rework") { ApplicationArea = all; Visible = false; }
            field("QC Enabled"; "QC Enabled") { ApplicationArea = all; Visible = false; }
            field("Quantity Rejected"; "Quantity Rejected") { ApplicationArea = all; Visible = false; }
            field("Quality Before Receipt"; "Quality Before Receipt") { ApplicationArea = all; Visible = false; }
            field("Qty. Sending To Quality"; "Qty. Sending To Quality") { ApplicationArea = all; Visible = false; }
            field("Qty. Sent To Quality"; "Qty. Sent To Quality") { ApplicationArea = all; Visible = false; }
            field("Qty. Sending To Quality(R)"; "Qty. Sending To Quality(R)") { ApplicationArea = all; Visible = false; }
            field("Spec Version"; "Spec Version") { ApplicationArea = all; Visible = false; }
            // tmy adarsh // 23-1-24

            field(Closed; rec.Closed)
            {
                ApplicationArea = all;
            }
        }
        addafter(Description)
        {
            // field("Specification ID"; Rec."Specification ID")
            // {
            //     ApplicationArea = All;
            // }
            field("Lot No"; Rec."Lot No")
            {
                ApplicationArea = All;
                Visible = false;
            }
            field(Destination; Rec.Destination)
            {
                ApplicationArea = All;
            }
            field(Freight; Rec.Freight)
            {
                ApplicationArea = All;
                Visible = True;
            }
            field(Insurance; rec.Insurance)
            {
                ApplicationArea = all;
                Editable = true;
            }

            field("Call-Off Created"; Rec."Call-Off Created")
            {
                ApplicationArea = All;
            }
            field("Call-Off No"; Rec."Call-Off No")
            {
                ApplicationArea = All;
            }
            field("Other Comment"; Rec."Other Comment")
            {
                ApplicationArea = All;

                trigger OnLookup(var Text: Text): Boolean
                var
                    OtherComment: Record "Other Comment Header_POC-Sales";
                begin
                    OtherComment.Reset();
                    if OtherComment.FindFirst() then begin
                        if Page.RunModal(Page::"Other Comment List_POC-Sales ", OtherComment) = Action::LookupOK then Rec."Other Comment" := OtherComment."Other Comment No"
                    end;
                end;
            }
            //TMY/Samia//051023
            field("Tariff No./HS Code"; Rec."Tariff No./HS Code")
            {
                ApplicationArea = all;
                ShowMandatory = true;
            }
        }
        addafter("Spec ID")
        {
            field(Equipment; Rec.Equipment)
            {
                ApplicationArea = All;
            }
        }



        //TMY/Samia//051023
        modify("No.")
        {
            trigger OnAfterValidate()
            var
                Item: Record Item;
                ItemUOM: Record "Item Unit of Measure";
            begin
                if Item.get(Rec."No.") then
                    Rec."Tariff No./HS Code" := Item."Tariff No.";
                Rec.Modify();

                ItemUOM.Reset();
                ItemUOM.SetRange("Item No.", rec."No.");
                if ItemUOM.FindFirst() then
                    rec."Base unit of Measure" := ItemUOM.Code;
                rec.Modify();

            end;
        }
        addafter("Qty. to Ship")
        {

            field("Original Qty"; Rec."Original Qty")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the value of the Original Qty field.', Comment = '%';
                Visible = IsOverShipOn;
            }
            field(Overshiped; Rec.Overshiped)
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the value of the Overshiped field.', Comment = '%';
                Visible = IsOverShipOn;
            }
            field("Overship Qty"; Rec."Overship Qty")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the value of the Overship Qty field.', Comment = '%';
                Visible = IsOverShipOn;
            }
            field("POC WB Qty"; Rec."POC WB Qty")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the value of the POC WB Qty field.', Comment = '%';
                Visible = IsOverShipOn;
            }
            field("Cust WB Qty"; Rec."Cust WB Qty")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the value of the Cust WB Qty field.', Comment = '%';
                Visible = IsOverShipOn;
            }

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


                trigger OnAction()
                var
                    CallOff: Record "SalesCall-offHdr_POC-Log_Shp";
                    SalesHdr: Record "Sales Header";
                    SalesHdr1: Record "Sales Header";
                    SalesLine: Record "Sales Line";
                    SRP: Record "Sales & Receivables Setup";
                    NoSeriesMgt: Codeunit NoSeriesManagement;
                    NoSeries: Record "No. Series";
                    ReservationEntry: Record "Reservation Entry";
                    FormatEquip: Text[20];
                    recitem: Record Item;
                begin
                    if rec.Type = rec.Type::Item then begin
                        recitem.Reset();
                        recitem.SetRange("No.", rec."No.");
                        if recitem.FindFirst() then
                            rec."PACKED ITEM" := recitem."PACKED ITEM";
                        //Bug 130
                        if SalesHdr1.Get(Rec."Document Type", Rec."Document No.") then begin
                            if SalesHdr1.Status <> SalesHdr1.Status::Released then
                                Error('Sales Order needs to be Released in order to create Sales Call-Off.');
                        end;
                        //Bug 130

                        //PMS 37
                        //TMY/Samia//030123
                        CheckCallOffType();
                        checkcalloffShipment;
                        //
                        Rec.TestField("Spec ID");
                        Rec.TestField("Location Code");
                        Rec.TestField(Quantity);
                        Rec.TestField("Unit Price");
                        rec.TestField("Requested Delivery Date");
                        rec.TestField("Planned Delivery Date");
                        // rec.TestField("Shipment Method Code");
                        // rec.TestField(Freight);
                        CurrPage.SetSelectionFilter(SalesLine);
                        if SalesLine.FindSet() then begin
                            SalesHdr.Reset();
                            SalesHdr.SetRange("No.", rec."Document No.");
                            if SalesHdr.FindFirst() then begin
                                SalesHdr.TestField(Type);
                                // SalesHdr.TestField("Equipment Type");
                                if SalesHdr."Equipment Type" = SalesHdr."Equipment Type"::" " then Error('Equipment Type must have a Value in sales header %1', SalesHdr."No.");
                                // SalesHdr.TestField("No of Equipments");
                                SalesHdr.TestField("Incoterm Destination");
                                // SalesHdr.TestField("Requested Delivery Date");
                                SalesHdr.TestField("Payment Terms Code");
                                SalesHdr.TestField("Marking No.");
                                SalesHdr.TestField("Other Comments No");
                                SalesHdr.TestField("Shipment Method Code");
                                repeat
                                    CallOff.Reset();
                                    CallOff.SetRange("Sales Order No.", SalesLine."Document No.");
                                    CallOff.SetRange("Sales Line No.", SalesLine."Line No.");
                                    if CallOff.FindFirst() then
                                        Error('Call-off has been created before for line no %1 \which is item no %2.', SalesLine."Line No.", SalesLine."No.")
                                    else begin
                                        SRP.Get();
                                        CallOff.Init();
                                        if NoSeries.Get(SRP."Sales Call-Off Nos.") then begin
                                            CallOff."Call-off ID" := NoSeriesMgt.GetNextNo(SRP."Sales Call-Off Nos.", WORKDATE, true);


                                        end;
                                        CallOff.Insert();

                                        SalesLine."Call-Off Created" := true;
                                        SalesLine."Call-Off No" := CallOff."Call-off ID";
                                        CallOff."Call-off Date" := WorkDate();
                                        CallOff."Sales PIC" := SalesHdr."Salesperson Code";
                                        CallOff."Ship To" := SalesHdr."Ship-to Address";
                                        CallOff."Ship to Party" := SalesHdr."Ship-to Name";
                                        CallOff."Address 2" := SalesHdr."Ship-to Address 2";
                                        // CallOff."Incoterm Destination" := SalesHdr."Shipment Method Code"; // Blocked code
                                        CallOff."Incoterm Destination" := SalesHdr."Incoterm Destination"; // Blocked code
                                                                                                           // Flow Incoterm Year because in Posted Sales Inv report client wants this value // TMY // Adarsh / 13-08-24
                                        CallOff."Incoterm Year" := SalesHdr."Incoterm Year";

                                        CallOff."K2 No." := SalesHdr."K2 no.";
                                        // tmy / adarsh / 15-04-24
                                        CallOff."Sell-to Country/Region Code" := SalesHdr."Sell-to Country/Region Code";
                                        CallOff."Country Name" := SalesHdr."Country Name";
                                        CallOff."Bill-to Address" := SalesHdr."Bill-to Address";
                                        CallOff."Bill-to Address 2" := SalesHdr."Bill-to Address 2";
                                        CallOff."Bill-to Post Code" := SalesHdr."Bill-to Post Code";
                                        CallOff."Sell-to Customer No." := SalesHdr."Sell-to Customer No.";
                                        // CallOff."Shipment Method Code" := SalesHdr."Shipment Method Code";
                                        CallOff."Shipment Method Code" := SalesHdr."Shipment Method Code";
                                        CallOff.City := SalesHdr."Ship-to City";
                                        CallOff."Assigned User ID" := SalesHdr."Assigned User ID";
                                        // CallOff.State := SalesHdr."Ship-to County";
                                        CallOff.Postcode := SalesHdr."Ship-to Post Code";
                                        CallOff."Bill To" := SalesHdr."Bill-to Name";
                                        CallOff."Warehouse Location" := SalesLine."Location Code";
                                        CallOff."Customer No." := SalesHdr."Bill-to Customer No.";
                                        CallOff."Specification ID" := SalesLine."Spec ID";
                                        CallOff."Cont/Blanket Order Line No." := SalesLine."Blanket Order Line No.";
                                        CallOff."Base unit of Measure" := SalesLine."Base unit of Measure";
                                        CallOff."Quantity (Base)" := SalesLine."Quantity (Base)";
                                        // ConverttoTExt := SalesLine.Equipment;
                                        // tmy / adarsh / 15-04-24
                                        CallOff.Type := SalesHdr.Type;
                                        //Lot No.
                                        CallOff."Lot No." := SalesLine."Lot No";
                                        // ReservationEntry.Reset();
                                        // ReservationEntry.SetRange("Source Type", 37);
                                        // ReservationEntry.SetRange("Source ID", SalesLine."Document No.");
                                        // ReservationEntry.SetRange("Source Ref. No.", SalesLine."Line No.");
                                        // if ReservationEntry.FindFirst() then
                                        //     CallOff."Lot No." := ReservationEntry."Lot No.";
                                        CallOff."Contract/Blanket Order No." := SalesLine."Blanket Order No.";
                                        CallOff."Customer Name" := SalesHdr."Sell-to Customer Name";
                                        // tmy adarsh / need tp flow to the call off for the call off report 07-4-25
                                        CallOff."Address 2" := SalesHdr."Sell-to Address 2";
                                        // CallOff."Sell to Address 1" := SalesHdr."Sell-to Address";
                                        // CallOff.date
                                        // tmy adarsh / need tp flow to the call off for the call off report 07-4-25

                                        CallOff."Item No. " := SalesLine."No.";
                                        CallOff.Description := SalesLine.Description;
                                        CallOff."Description 2" := SalesLine."Description 2";
                                        CallOff.Quantity := SalesLine.Quantity;
                                        CallOff."Shipping Method" := SalesHdr."Shipment Method Code";
                                        CallOff."Cust Requested Delivery Date" := Rec."Requested Delivery Date";
                                        CallOff."Cust Requested Arrival Date" := SalesLine."Planned Delivery Date";
                                        CallOff."Payment Terms" := SalesHdr."Payment Terms Code";
                                        CallOff."Number of Equipment" := SalesHdr."No of Equipments";
                                        CallOff."Equipment Type" := SalesHdr."Equipment Type"; // adarsh 040424
                                        CallOff.Equipment := SalesHdr.Equipment;  // adarsh 040423
                                        CallOff."Combine Refer No." := SalesHdr."Combine Refer No."; // adarsh 10-04-24
                                        CallOff."Sales Order No." := SalesLine."Document No.";
                                        CallOff."Unit of Measure Code" := SalesLine."Unit of Measure Code";
                                        // CallOff."Freight (Budget)" := SalesLine.Freight;
                                        CallOff."Insurance (Budget)" := SalesLine.Insurance;
                                        //TMY /ADARSH / 30-4-24
                                        CallOff.RSPO := SalesHdr.RSPO;
                                        CallOff."RSPO Certification No." := SalesHdr."RSPO Certification No.";
                                        CallOff."RSPO Expiry Date" := SalesHdr."RSPO Expiry Date";
                                        CallOff."Marking No." := SalesHdr."Marking No.";
                                        // TMY ADARSH 4-7-24

                                        CallOff."Company Bank Account Code " := SalesHdr."Company Bank Account Code";

                                        CallOff."LC Details" := SalesHdr."LC Details";
                                        CallOff."RSPO MB" := SalesHdr."RSPO MB";
                                        CallOff."RSPO SG" := SalesHdr."RSPO SG";
                                        CallOff."Country Name" := SalesHdr."Country Name";
                                        CallOff.Palatalized := SalesHdr.Palatalized; // tmy adarsh /23-6-25 / flow Sales order --> call off --> sales trip line
                                        // TMY ADARSH 4-7-24



                                        //TMY /ADARSH / 30-4-24


                                        // tmy / Adarsh / 15-04-23
                                        recitem.Reset();
                                        recitem.SetRange("No.", rec."No.");
                                        if recitem.FindFirst() then
                                            rec."PACKED ITEM" := recitem."PACKED ITEM";
                                        CallOff."PACKED ITEM" := rec."PACKED ITEM";
                                        // tmy / Adarsh / 15-04-23

                                        CallOff."Sales Line No." := SalesLine."Line No.";
                                        CallOff."Marking No." := SalesHdr."Marking No.";
                                        CallOff."Other Comments No." := SalesHdr."Other Comments No";
                                        CallOff."Packing Types" := SalesHdr.Packing;
                                        // CallOff."PACKED ITEM" := SalesHdr.Packing;
                                        CallOff."Packing Description" := SalesHdr."Packing Description";
                                        CallOff."Freight Costing" := (Rec.Freight);
                                        CallOff."Customer PO Date" := SalesHdr."Customer PO Date";
                                        CallOff."Customer PO" := SalesHdr."Your Reference";
                                        // CallOff."Freight (Budget)" := SalesHdr.Freight;
                                        // CallOff."Insurance (Budget)" := SalesHdr.Insurance;
                                        CallOff.Type := SalesHdr.Type; //TMY/Samia//030923
                                        CallOff."HS Code" := SalesLine."Tariff No./HS Code"; //TMY/Samia//030923
                                        CallOff."Specification ID" := SalesLine."Spec ID"; //TMY/Samia//030923
                                        CallOff."Bill of Loading (BL)" := SalesHdr."Bill of Loading (BL)";
                                        CallOff."Invoice POC" := SalesHdr."Invoice POC";
                                        CallOff."Packing List" := SalesHdr."Packing List";
                                        CallOff."Certificate of Analysis (COA)" := SalesHdr."Certificate of Analysis (COA)";
                                        CallOff."MaterialSafetyDataSheet (MSDS)" := SalesHdr."MaterialSafetyDataSheet (MSDS)";
                                        CallOff."Surveyor Report" := SalesHdr."Surveyor Report";
                                        CallOff."Fumigation/Heat Treatment Cert" := SalesHdr."Fumigation/Heat Treatment Cert";
                                        CallOff."Certificate of Origin" := SalesHdr."Certificate of Origin";
                                        CallOff."Chamber of Commerce" := SalesHdr."Chamber of Commerce";
                                        CallOff.AANZFTA := SalesHdr.AANZFTA;
                                        CallOff."ACFTA (Form E)" := SalesHdr."ACFTA (Form E)";
                                        CallOff.AHKFTA := SalesHdr.AHKFTA;
                                        CallOff."AIFTA + Carotar" := SalesHdr."AIFTA + Carotar";
                                        CallOff.AJCEP := SalesHdr.AJCEP;
                                        CallOff.AKFTA := SalesHdr.AKFTA;
                                        CallOff."ATIGA (Form D)" := SalesHdr."ATIGA (Form D)";
                                        CallOff.CPTPP := SalesHdr.CPTPP;
                                        CallOff."MICECA + Carotar" := SalesHdr."MICECA + Carotar";
                                        CallOff.MJEPA := SalesHdr.MJEPA;
                                        CallOff.MPCEPA := SalesHdr.MPCEPA;
                                        CallOff.MTFTA := SalesHdr.MTFTA;
                                        CallOff.RCEP := SalesHdr.RCEP;
                                        CallOff.MCFTA := SalesHdr.MCFTA;
                                        CallOff."Veterinary Certificate" := SalesHdr."Veterinary Certificate";
                                        CallOff."Health Certificate" := SalesHdr."Health Certificate";
                                        CallOff."Radioactive Certificate" := SalesHdr."Radioactive Certificate";
                                        CallOff."Phytosanitary Certificate" := SalesHdr."Radioactive Certificate";
                                        CallOff."Certificate of Insurance" := SalesHdr."Certificate of Insurance";
                                        CallOff."Cargo X-Nafeza Invoice Excel" := SalesHdr."Cargo X-Nafeza Invoice Excel";
                                        CallOff."PackingDeclaration of Non-Wood" := SalesHdr."PackingDeclaration of Non-Wood";
                                        CallOff."Plastic Declaration" := SalesHdr."Plastic Declaration";
                                        CallOff."Product Specification" := SalesHdr."Product Specification";
                                        CallOff."Halal Certificate" := SalesHdr."Halal Certificate";
                                        CallOff."Shipping Certificate" := SalesHdr."Shipping Certificate";
                                        CallOff."Beneficiary Certificate" := SalesHdr."Beneficiary Certificate";
                                        CallOff."Kosher Certificate - Product" := SalesHdr."Kosher Certificate - Product";
                                        CallOff."Kosher Certificate - Tank" := SalesHdr."Kosher Certificate - Tank";
                                        CallOff."Kosher Quality" := SalesHdr."Kosher Quality";
                                        CallOff."Vessel Closing Rmks (ETD date)" := SalesHdr."Shipping Date";
                                        CallOff."Shipment Period" := SalesHdr."Shipment Period";
                                        CallOff."Port of Loading" := SalesHdr."Port of Loading";
                                        CallOff."Port of Discharge" := SalesHdr."Port of Discharge";
                                        CallOff."Port of Discharge 2" := SalesHdr."Port of Discharge 2";
                                        CallOff."Order Type" := (SalesHdr."Order Type");
                                        CallOff.Name := SalesHdr.Name;
                                        CallOff."Sample boolean" := SalesHdr."Sample Boolean";
                                        

                                        // CallOff."Packing Description" := SalesHdr.Packing;

                                        //TMY / AYAN / 200225 / adding boolean fields for report
                                        CallOff."GMP+" := SalesHdr."GMP+";
                                        CallOff.Modify();
                                        SalesLine.Modify()
                                    end;
                                until SalesLine.Next() = 0;
                                Message('Call-Offs has been successfully created.');
                            end
                        end;
                    end
                    else
                        Error('Type Must be Item to Create the Call off');
                end;
            }
            action("UpdateCall-Off")
            {
                Caption = 'Update Call-Off';
                ApplicationArea = all;
                Image = UpdateDescription;

                trigger OnAction()
                var
                    CallOff: Record "SalesCall-offHdr_POC-Log_Shp";
                    SalesHeader: Record "Sales Header";
                    SalesHeader1: Record "Sales Header";
                    SalesCallOff1: Record "SalesCall-offHdr_POC-Log_Shp";
                    SalesCommentLine: Record "Sales Comment Line";
                    salesCall: Record "SalesCall-offHdr_POC-Log_Shp";
                    SalesCallOff: Record "SalesCall-offHdr_POC-Log_Shp";
                begin
                    Rec.TestField("Spec ID");
                    Rec.TestField("Location Code");
                    Rec.TestField(Quantity);
                    Rec.TestField("Unit Price");
                    rec.TestField("Requested Delivery Date");
                    rec.TestField("Planned Delivery Date");
                    // rec.TestField(Freight);

                    //Bug 130
                    SalesCallOff.Reset();
                    SalesCallOff.SetRange("Call-off ID", rec."Call-Off No");
                    if SalesCallOff.FindFirst() then
                        // if SalesCallOff."Booking No." <> '' then
                        //     Error('Call off %1 Exists in the Booking ID %2 , Please remove the call off from the Booking in Order to Update', rec."Call-Off No", SalesCallOff."Booking No.")
                        // else
                            if rec.Type = rec.Type::Item then begin
                            if rec."Call-Off Created" = false then Error('Call-Off ID cannot be Blank for Line no %1', rec."Line No.");
                            // if rec."Call-Off No" = '' then Error('Call-Off ID cannot be Blank for Line no %1', rec."Line No.");
                            if SalesHeader1.Get(Rec."Document Type", Rec."Document No.") then begin
                                if SalesHeader1.Status <> SalesHeader1.Status::Released then
                                    Error('Sales Call-Off cannot be updated if status is not Released');
                            end;
                            if SalesCallOff1.Get(Rec."Call-Off No") then begin
                                if SalesCallOff1.Posted = true then
                                    Error('Sales Call-Off: %1 for the selected line has been posted. Please Undo Post it from Sales Call-Off card.', Rec."Call-Off No")

                            end;
                            //Bug 130

                            //TMY/Samia
                            // SalesHeader.Reset();
                            // SalesHeader.SetRange("No.", Rec."Document No.");
                            // if SalesHeader.FindFirst() then
                            //     Report.RunModal(50001, true, false, SalesHeader);
                            //

                            //TMY/Ija
                            //TMY/Samia//250823//Commented out the other comment part
                            if Confirm('Update the selected sales line?', true) then begin
                                // if Rec."Other Comment" = '' then begin
                                //     Error('State the comment for the changes made in other comment field.');
                                // end
                                // else begin

                                //TMY/Samia//051023
                                SalesCommentLine.Reset();
                                SalesCommentLine.SetRange("Document Type", Rec."Document Type");
                                SalesCommentLine.SetRange("No.", Rec."Document No.");
                                SalesCommentLine.SetRange("Document Line No.", Rec."Line No.");
                                Page.RunModal(Page::"Sales Comment Sheet", SalesCommentLine);

                                CallOff.Reset();
                                CallOff.SetRange("Sales Order No.", Rec."Document No.");
                                CallOff.SetRange("Sales Line No.", Rec."Line No.");
                                if CallOff.FindFirst() then begin
                                    CallOff."Cont/Blanket Order Line No." := rec."Blanket Order Line No.";

                                    //     if CallOff.Updated = true then begin
                                    //         Error('Changes cannot be made.\The Call-Off already updated');
                                    //     end
                                    //     else begin
                                    //TMY/Samia//051023
                                    SalesHeader.Reset();
                                    SalesHeader.SetRange("No.", CallOff."Sales Order No.");
                                    if SalesHeader.FindFirst() then begin
                                        SalesHeader.TestField(Type);
                                        SalesHeader.TestField("Equipment Type");
                                        // SalesHeader.TestField("No of Equipments");
                                        SalesHeader.TestField("Incoterm Destination");
                                        // SalesHeader.TestField("Requested Delivery Date");
                                        SalesHeader.TestField("Payment Terms Code");
                                        SalesHeader.TestField("Marking No.");
                                        SalesHeader.TestField("Other Comments No");
                                        SalesHeader.TestField("Shipment Method Code");

                                        CallOff.Type := SalesHeader.Type;
                                        CallOff."Customer PO" := SalesHeader."Your Reference";
                                        // TMY/Adarsh/10-04-24
                                        CallOff."Combine Refer No." := SalesHeader."Combine Refer No.";
                                        // tmy / adarsh / 15-04-24
                                        CallOff."Shipment Method Code" := SalesHeader."Shipment Method Code";

                                        // tmy / adarsh / 15-04-24
                                        CallOff."Assigned User ID" := SalesHeader."Assigned User ID";
                                        CallOff."K2 No." := SalesHeader."K2 no.";
                                        CallOff.City := SalesHeader."Sell-to City";
                                        CallOff."Sell-to Country/Region Code" := SalesHeader."Sell-to Country/Region Code";
                                        CallOff."Bill-to Address" := SalesHeader."Bill-to Address";
                                        CallOff."Bill-to Address 2" := SalesHeader."Sell-to Address 2";
                                        CallOff."Bill-to Post Code" := SalesHeader."Bill-to Post Code";
                                        CallOff."Sell-to Customer No." := SalesHeader."Sell-to Customer No.";
                                        CallOff."Order Type" := (SalesHeader."Order Type");
                                        CallOff."Port of Loading" := SalesHeader."Port of Loading";
                                        CallOff."Equipment Type" := SalesHeader."Equipment Type"; // adarsh 040424
                                        CallOff."Equipment" := SalesHeader."Equipment";
                                        CallOff."Number of Equipment" := SalesHeader."No of Equipments";
                                        CallOff."Shipping Method" := SalesHeader."Shipment Method Code";
                                        CallOff."Sales PIC" := SalesHeader."Salesperson Code";  // TMY / ADARSH / 26-04-24
                                        CallOff."Vessel Closing Rmks (ETD date)" := SalesHeader."Shipping Date";// TMY / ADARSH / 26-04-24

                                        // tmy / adarsh / 15-04-24
                                        //TMY ADARSH/30-04-24
                                        CallOff.RSPO := SalesHeader.RSPO;
                                        CallOff."RSPO Certification No." := SalesHeader."RSPO Certification No.";
                                        CallOff."RSPO Expiry Date" := SalesHeader."RSPO Expiry Date";
                                        CallOff."Marking No." := SalesHeader."Marking No.";
                                        CallOff."Incoterm Destination" := SalesHeader."Incoterm Destination";
                                        CallOff."Ship to Party" := SalesHeader."Ship-to Name";
                                        // TMY ADARSH / 09-10-24
                                        CallOff."Ship To" := SalesHeader."Ship-to Address";
                                        CallOff."Address 2" := SalesHeader."Ship-to Address 2";
                                        // TMY ADARSH / 09-10-24


                                        CallOff."Company Bank Account Code " := SalesHeader."Company Bank Account Code";
                                        // TMY ADARSH 4-7-24
                                        CallOff."LC Details" := SalesHeader."LC Details";
                                        CallOff."RSPO MB" := SalesHeader."RSPO MB";
                                        CallOff."RSPO SG" := SalesHeader."RSPO SG";
                                        CallOff."Packing Types" := SalesHeader.Packing;
                                        CallOff."Country Name" := SalesHeader."Country Name";
                                        // Flow Incoterm Year because in Posted Sales Inv report client wants this value // TMY // Adarsh / 13-08-24
                                        CallOff."Incoterm Year" := SalesHeader."Incoterm Year";
                                        CallOff.Palatalized := SalesHeader.Palatalized; // tmy adarsh /23-6-25 / flow Sales order --> call off --> sales trip line
                                        CallOff."Sample boolean" := SalesHeader."Sample Boolean";
                                        CallOff."Kosher Quality" := SalesHeader."Kosher Quality";
                                        CallOff.Postcode := SalesHeader."Sell-to Post Code";
                                        CallOff."Country Name" := SalesHeader."Country Name";
                                        CallOff."Customer PO Date" := SalesHeader."Customer PO Date";

                                    end;
                                    CallOff."Lot No." := rec."Lot No";
                                    CallOff.Description := Rec.Description;
                                    CallOff."Description 2" := Rec."Description 2";
                                    CallOff."Cust Requested Delivery Date" := Rec."Requested Delivery Date";
                                    CallOff."Cust Requested Arrival Date" := Rec."Planned Delivery Date";
                                    //CallOff."Other Comments No." := SalesHdr."Other Comments No";                            
                                    CallOff."Freight Costing" := (Rec.Freight);
                                    CallOff.Updated := true;
                                    CallOff."Last Updated" := CurrentDateTime;
                                    CallOff."Warehouse Location" := Rec."Location Code"; //TMY/Samia
                                    CallOff."HS Code" := Rec."Tariff No./HS Code"; //TMY/Samia
                                    CallOff."Specification ID" := Rec."Spec ID";
                                    CallOff."Contract/Blanket Order No." := rec."Blanket Order No.";

                                    //TMY/Samia//030923
                                    CallOff.Modify();
                                    Message('The call-off updated.');
                                end;
                            end;
                        end
                        else
                            Error('The Type must be item to Update Call off');

                    //
                end;
            }

            //TMY/Samia//260923
            action("Call-Off Document")
            {
                Caption = 'Call-Off Document';
                ApplicationArea = all;
                Image = Document;

                trigger OnAction()
                var
                    CallOffHeader: Record "SalesCall-offHdr_POC-Log_Shp";
                    salesHeader: Record "Sales Header";
                    NewType: text[20];
                begin
                    if rec."Call-Off No" = '' then Error('Call off does not exists for this document');
                    CallOffHeader.Reset();
                    CallOffHeader.SetRange("Call-off ID", rec."Call-Off No");
                    if CallOffHeader.FindFirst() then
                        // if CallOffHeader.Get(Rec."Call-Off No") then
                        Page.RunModal(50251, CallOffHeader);
                end;
            }
        }


    }
    trigger OnAfterGetRecord()
    var
        myInt: Integer;
        salesheader: Record "Sales Header";
    begin
        salesheader.Reset();
        salesheader.SetRange(salesheader."No.", rec."Document No.");
        if salesheader.FindFirst() then begin
            rec."Other Comment" := salesheader."Other Comments No";
        end;
    end;


    procedure UpdatePage()
    begin
        CurrPage.update;
    end;

    procedure CheckCallOffType()
    var
        SH: Record "Sales Header";
    begin
        SH.Reset();
        SH.SetRange("Document Type", Rec."Document Type");
        SH.SetRange("No.", Rec."Document No.");
        SH.SetRange(Type, SH.Type::" ");
        if SH.FindFirst() then
            Error('Type(Export/Local) cannot be blank.');
    end;

    procedure checkcalloffShipment()
    var
        SalesHeader: Record "Sales Header";
    begin
        SalesHeader.Reset();
        SalesHeader.SetRange("Document Type", rec."Document Type");
        SalesHeader.SetRange("No.", rec."Document No.");
        if SalesHeader.FindFirst() then
            // if SalesHeader."Shipment Method Code" = '' then
            //     Error('Shipment Method code cannot be blank');
        if SalesHeader."Incoterm Destination" = '' then
                Error('Incoterm Destination cannot be balnk');
        if rec."Tariff No./HS Code" = '' then Error('Tariff No./HS Code cannot be blank');
    end;



    var
        ConverttoTExt: option;
        SpecInoVisible: Boolean;
        SalesAndRecivables: Record "Sales & Receivables Setup";
        IsOverShipOn: Boolean;

    trigger OnOpenPage()
    begin
        IsOverShipOn := false;
        SalesAndRecivables.get();
        If SalesAndRecivables."Overshipment Enable" then IsOverShipOn := true Else IsOverShipOn := false;

    end;
}


