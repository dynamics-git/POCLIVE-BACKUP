report 50503 "Sales Ivvoice"
{
    UsageCategory = Administration;
    ApplicationArea = All;
    DefaultLayout = RDLC;
    RDLCLayout = './Sales Invoice/LC_Page3.rdlc';
    PreviewMode = PrintLayout;
    UseRequestPage = true;

    dataset
    {
        dataitem("Sales Invoice Header"; "Sales Invoice Header")
        {
            column("Sales_inv_No"; "No.")
            {

            }
            column("Invoice_Date"; "Document Date")
            {

            }
            column("Sales_order_no"; "Order No.")
            {

            }
            column(Payment_Terms_Code; "Payment Terms Code")
            {

            }
            column(ContractNo; ContractNo)
            {

            }
            column(LC; LC)
            {

            }
            column(CFR; CFR)
            {

            }
            column(CIF; CIF)
            {

            }
            column(FOB; FOB)
            {

            }
            column(Dlvd_to_Local_Bag; "Dlvd to Local_Bag")
            {

            }
            column(Sample_Export; "Sample Export")
            {

            }
            column(Dlvd_to_Singapore_Roadtanker; "Dlvd to Singapore_Roadtanker")
            {

            }
            column(Local_dlvd_to_Singapore_Bag; "Local dlvd to Singapore_Bag")
            {

            }
            column(Dlvd_to_Local_Roadtanker_more_than_one_DO; "Dlvd to Local_Roadtanker more than one DO")
            {

            }
            column(Local_Customer_but_Basis_CIF_CFR_Tender; "Local Customer but Basis CIF CFR_Tender")
            {

            }
            column(Sample_Local; "Sample Local")
            {

            }
            column(Sundry1; Sundry1)
            {

            }
            column(Sundry2; Sundry2)
            {

            }
            column(Shipment_Method_Code; "Shipment Method Code")
            {

            }
            column(Basis; Basis)
            {

            }
            column(PaymentTerm; PaymentTerm)
            {

            }
            // column(freight; freight)
            // {

            // }
            // column(Insurance; Insurance)
            // {

            // }
            column(FOBvalue; FOBvalue)
            {

            }
            column(No_Charge; "No Charge")
            {

            }
            column(VesselName; VesselName)
            {

            }

            // CustName
            // CustAdd
            // CustTel
            // CustFax
            column(CustName; CustName)
            {

            }
            column(CustAdd; CustAdd)
            {

            }
            column(custadd2; custadd2)
            {

            }
            column(CustTel; CustTel)
            {

            }
            column(CustFax; CustFax)
            {

            }
            column(portLoadign; portLoadign)
            {

            }
            column(portDis; portDis)
            {

            }
            column(PortLoading; PortLoading)
            {

            }
            column(PortLoadCountry; PortLoadCountry)
            {

            }
            column(PortDisCountry; PortDisCountry)
            {

            }
            column(LC_No_; "LC No.")
            {

            }
            column(External_Document_No_; "External Document No.")
            {

            }
            column(SailingOn; SailingOn)
            {

            }
            column(ETA; ETA)
            {

            }
            column(RSPO_MB; "RSPO MB")
            {

            }
            column(RSPO_SG; "RSPO SG")
            {

            }
            column(CertNo; CertNo)
            {

            }
            column(ExpDate; ExpDate)
            {

            }
            //      Namebank: Text[100];
            // BankName: Text[100];
            // BankAdd: text[100];
            // SwiftCode: code[20];
            // AccNo: Text[30];
            column(BankName; BankName)
            {

            }
            column(BranchNo; BranchNo)
            {

            }
            column(BankAdd; BankAdd)
            {

            }
            column(BankAdd2; BankAdd2)
            {

            }
            column(BankRegionCode; BankRegionCode)
            {

            }
            column(bankPost; bankPost) { }
            column(bankcity; bankcity) { }
            column(SwiftCode; SwiftCode)
            {

            }
            column(Iban; Iban) { }
            column(Others; Others) { }
            column(AccNo; AccNo)
            {

            }
            column(Namebank; Namebank)
            {

            }
            column(CompName; CompName) { }
            column(RSPO_Caption; "RSPO Caption")
            {

            }
            column(RSPO; RSPO)
            {

            }
            column(CurrName; CurrName)
            {

            }
            column(CurrName2; CurrName2)
            {

            }
            column(WBTicket; WBTicket)
            {

            }
            column(VehicleEq; VehicleEq)
            {

            }
            column(Your_Reference; "Your Reference")
            {

            }
            column(PaymentInstruction; PaymentInstruction) { }
            column(LCDetails; LCDetails)
            {

            }
            column(LCdetails2; LCdetails2) { }
            column(BankBool; BankBool) { }

            dataitem("Sales Invoice Line"; "Sales Invoice Line")
            {
                DataItemLink = "Document No." = field("No.");

                // column(LC_Details; "LC Details")
                // {

                // }
                column(No_; "No.")
                {

                }
                column(Description; Description)
                {

                }

                column(Quantity__Base_; Quantity)
                {

                }
                column(Unit_Price; "Unit Price")
                {

                }
                column(Amount; Amount)
                {

                }
                column(GrandTotal; GrandTotal)
                {

                }
                column(Gross_Weight; "Gross Weight")
                {

                }
                column(Net_Weight; "Net Weight")
                {

                }
                column(currencycode; currencycode)
                {

                }
                column(NoText; NoText)
                {

                }
                column(AmountVendor; AmountVendor)
                {

                }
                // column(WbTicketNo; WbTicketNo)
                // {

                // }
                // column(VehichleNo; VehichleNo)
                // {

                // }
                column(CustDescription; CustDescription)
                {

                }
                column(Freight; Freight)
                {

                }
                column(Insurance; Insurance)
                {

                }
                column(IncoYear; IncoYear)
                {

                }

                column(ConsignedCaption; ConsignedCaption)
                {

                }
                column(LineFreight; LineFreight)
                {

                }
                column(LineInsurance; LineInsurance)
                {

                }





                trigger OnAfterGetRecord()
                var
                    salesinvLine: Record "Sales Invoice Line";
                    CU: Codeunit AmountToWords;
                    SalesLine: Record "Sales Line";
                    Booking: record "Booking Header_POC-Log_Shp";
                    SalesTrip: record "Sales_Trip_Planner_POC-Log_Shp";
                    SalesCallOff: Record "SalesCall-offHdr_POC-Log_Shp";
                    customer: Record Customer;
                    Port: Record "Port_POC-Log_Shp";
                    port2: Record "Port_POC-Log_Shp";
                    Country: Record "Country/Region";
                    Country2: Record "Country/Region";
                    SalesCallOff2: Record "SalesCall-offHdr_POC-Log_Shp";
                    bankAc: record "Bank Account";
                    compInfo: Record "Company Information";
                    Item: Record Item;
                    ItemRef: Record "Item Reference";
                    currency: Record Currency;
                    SalesInvLine2: Record "Sales Invoice Line";
                // rec : Record Equipment ta

                begin
                    "Sales Invoice Line".SetFilter(Type, '=%1', "Sales Invoice Line".Type::Item);
                    if "Quantity (Base)" <> 0 then begin
                        LineFreight += Freight;
                        LineInsurance += Insurance;
                    end;
                    // SalesInvLine2.Reset();
                    // SalesInvLine2.SetRange("Document No.", "Document No.");
                    // if SalesInvLine2.FindFirst() then begin
                    //     // repeat
                    //     if SalesInvLine2."Quantity (Base)" <> 0 then begin
                    //         Freight += SalesInvLine2.Freight;
                    //         Insurance += SalesInvLine2.Insurance;
                    //     end;
                    // until SalesInvLine2.Next() = 0;
                    // if "Blanket Order No." <> '' then begin

                    // end
                    // else
                    ContractNo := "Blanket Order No.";
                    // end;

                    // "RSPO MB" := false;
                    // "RSPO SG" := true;
                    // FOB := Amount - (freight + Insurance);

                    currencycode := '';
                    AmountVendor := ROUND(Amount, 0.01);
                    cu.InitTextVariable();
                    cu.FormatNoText(TextArray, AmountVendor, CurrencyCode);
                    NoText := TextArray[1];
                    salesinvLine.Reset();
                    salesinvLine.SetRange("Document No.", "Document No.");
                    salesinvLine.SetFilter(Type, '=%1', Type::Item);
                    if salesinvLine.FindFirst() then begin
                        repeat
                            GrandTotal += salesinvLine.Amount;
                        until salesinvLine.Next() = 0;
                    end;
                    Booking.Reset();
                    Booking.SetRange("Sales Order No.", "Order No.");
                    if Booking.FindFirst() then begin
                        SailingOn := Booking."Sailing on Board (ETD)";
                        ETA := Booking.ETA;
                        VesselName := Booking."Feeder Vessel";

                    end;
                    // TMY Adarsh 27-7-24
                    Item.Reset();
                    Item.SetRange("No.", "No.");
                    if Item.FindFirst() then
                        ItemRef.Reset();
                    ItemRef.SetRange("Item No.", Item."No.");
                    if ItemRef.FindFirst() then
                        CustDescription := ItemRef.Description;
                    // TMY Adarsh 27-7-24

                    // SalesTrip.Reset();
                    // SalesTrip.SetRange("Sales Order No.", "Order No.");
                    // if SalesTrip.FindFirst() then begin
                    //     WbTicketNo := SalesTrip."WB Ticket No.";
                    //     VehichleNo := SalesTrip."Vehicle/Equipment No.";
                    // end;
                    SalesCallOff.Reset();
                    SalesCallOff.SetRange("Sales Order No.", "Order No.");
                    if SalesCallOff.FindFirst() then begin
                        // WbTicketNo



                        Port.Reset();
                        port.SetRange(Code, SalesCallOff."Port of Loading"); // need changes
                        if Port.FindFirst() then begin
                            PortLoading := port.Description;
                            Country.Reset();
                            Country.SetRange(Code, PORT.Country);
                            IF Country.FindFirst() then
                                PortLoadCountry := Country.Name;
                        end;
                        port2.Reset();
                        port2.SetRange(Code, SalesCallOff."Port of Discharge");
                        if port2.FindFirst() then begin
                            portDis := port2.Description;
                            Country2.Reset();
                            Country2.SetRange(Code, PORT2.Country);
                            IF Country2.FindFirst() then
                                PortDisCountry := Country2.Name;
                        end;



                        // ContractNo := SalesCallOff."Contract/Blanket Order No.";
                        if SalesCallOff.Type = SalesCallOff.Type::Export then begin
                            IncoYear := SalesCallOff."Incoterm Year";
                            Insurance := 0;


                        end
                        //  Freight := SalesCallOff."Freight (Budget)";
                        // Insurance := SalesCallOff."Insurance (Budget)";
                        else
                            IncoYear := '';
                        // Freight := SalesCallOff."Freight (Budget)";
                        // Insurance := SalesCallOff."Insurance (Budget)";

                        Basis := SalesCallOff."Incoterm Destination";
                        // LCDetails := SalesCallOff."LC Details";

                        if SalesCallOff."RSPO MB" = true then
                            "RSPO Caption" := 'RSPO MB-GRADE';
                        if SalesCallOff."RSPO SG" = true then
                            "RSPO Caption" := 'RSPO SG-GRADE';

                        // If CFR = true then
                        // FOBvalue := Amount - (Freight - 0)

                        // else
                        // FOBvalue := Amount - (Freight - Insurance);

                        //tmy ADARSH / 15-10-24 // If payment term is DPS DP and DA then fetch from customer account page (all the details of bank else same like below)

                        // DetailsBank := SalesCallOff."LC Details"
                        // "RSPO MB" := SalesCallOff."RSPO MB";
                        // "RSPO SG" := SalesCallOff."RSPO SG";

                    end;
                    customer.Reset();
                    customer.SetRange("No.", "Sell-to Customer No.");
                    if customer.FindFirst() then
                        CustName := customer.Name;
                    CustAdd := customer.Address;
                    CustAdd2 := customer."Address 2";
                    CustTel := customer."Phone No.";
                    CustFax := customer."Fax No.";

                end;

                // trigger OnPreDataItem()
                // begin
                //     insertLC();

                // end;


            }
            dataitem("Sales_Trip_Planner_POC-Log_Shp"; "Sales_Trip_Planner_POC-Log_Shp")
            {
                DataItemLinkReference = "Sales Invoice Header";
                DataItemLink = "Sales Order No." = field("Order No.");

                column(WbTicketNo; "WB Ticket No.")
                {

                }
                column(VehichleNo; "Vehicle/Equipment No.")
                {

                }


            }

            trigger OnAfterGetRecord()
            var
                SalesCallOff: Record "SalesCall-offHdr_POC-Log_Shp";
                salesOrder: Record "Sales Header";
                customer: Record Customer;
                Booking: record "Booking Header_POC-Log_Shp";
                Payment: Record "Payment Terms";
                shipment: Record "Shipment Method";
                Item: Record Item;
                ItemRef: Record "Item Reference";
                currency: Record Currency;
                SaleTrip: Record "Sales_Trip_Planner_POC-Log_Shp";
                bankAc: record "Bank Account";
                compInfo: Record "Company Information";
                "Cust Bank": Record "Customer Bank Account";
                country: Record "Country/Region";

            begin
                BankBool := false;
                LCDetails := "LC Details";
                LCdetails2 := "LC Details 2";
                Clear(WBTicket);
                Clear(VehicleEq);
                Clear(PrevTick);
                clear(PrevVeh);

                if (LC = true) OR (CFR = true) or (FOB = true) or ("Sample Local" = true) OR (CIF = true) then begin
                    PaymentInstruction := 'PAYMENT OTHERWISE THAN IN STRICT COMPLIANCE WITH THE ABOVE PAYMENT INSTRUCTION SHALL NOT DISCHARGE YOUR PAYMENT OBLIGATION TO US. IF ANY CHANGES, KINDLY INFORM OUR COMPANY''S REPRESENTATIVES IMMEDIATELY'
                end
                else
                    PaymentInstruction := 'PAYMENT OTHERWISE THAN IN STRICT COMPLIANCE WITH THE ABOVE PAYMENT INSTRUCTION SHALL NOT DISCHARGE YOUR PAYMENT OBLIGATION TO US. IF ANY CHANGES, KINDLY INFORM OUR COMPANY''S REPRESENTATIVES AT poc@pacificoleo.com AND TELEPHONE NUMBER +607 2527741 IMMEDIATELY';


                // Clear(LotQuantity);
                SaleTrip.Reset();
                SaleTrip.SetRange("Sales Order No.", "Order No.");
                // SaleTrip.SetFilter("Lot No.", '<>%1', '');
                // SaleTrip.SetRange(EntryNo, "Label Header".EntryNo);
                if SaleTrip.FindSet() then begin
                    repeat
                        // if "WBTicket No" <> '' then
                        //     "WBTicket No" := SaleTrip."WB Ticket No." + ':' + Format(SaleTrip."WB Ticket No.");

                        if PrevVeh <> SaleTrip."Vehicle/Equipment No." then begin
                            if VehicleEq = '' then
                                VehicleEq := SaleTrip."Vehicle/Equipment No."
                            else
                                VehicleEq := VehicleEq + '  ' + SaleTrip."Vehicle/Equipment No.";
                        end;

                        if PrevVeh = SaleTrip."Vehicle/Equipment No." then begin
                            if VehicleEq = '' then
                                VehicleEq := SaleTrip."Vehicle/Equipment No."
                            else
                                VehicleEq := VehicleEq + '  ' + SaleTrip."Vehicle/Equipment No.";
                        end;

                        if PrevTick <> SaleTrip."WB Ticket No." then begin
                            if WBTicket = '' then
                                WBTicket := SaleTrip."WB Ticket No."
                            else
                                WBTicket := WBTicket + '  ' + SaleTrip."WB Ticket No.";
                        end;

                        if PrevTick = SaleTrip."WB Ticket No." then begin
                            if WBTicket = '' then
                                WBTicket := SaleTrip."WB Ticket No."
                            else
                                WBTicket := WBTicket + '  ' + SaleTrip."WB Ticket No.";
                        end;
                        PrevTick := SaleTrip."WB Ticket No.";
                        PrevVeh := SaleTrip."Vehicle/Equipment No.";
                    until SaleTrip.Next() = 0;
                end;
                ConsignedCaption := 'CONSIGNED TO MESSRS';
                // Item.Reset();
                // Item.SetRange("No.", "No.");
                // if Item.FindFirst() then
                //     ItemRef.Reset();
                // ItemRef.SetRange("Item No.", Item."No.");
                // if ItemRef.FindFirst() then
                //     CustDescription := ItemRef.Description;
                SalesCallOff.Reset();
                SalesCallOff.SetRange("Sales Order No.", "Order No.");
                if SalesCallOff.FindFirst() then begin
                    if (SalesCallOff."Payment Terms" = 'LCS') AND (SalesCallOff."Shipment Method Code" = 'LC')
                    then
                        CIF := true;
                end;
                compInfo.get();
                CompName := compInfo.Name;

                bankAc.Reset();
                bankAc.SetRange("No.", "Company Bank Account Code");
                if bankAc.FindFirst() then begin
                    BankBool := true;
                    BranchNo := bankAc."Bank Branch No.";
                    compInfo.get();
                    Namebank := compInfo.Name;
                    BankName := bankAc.Name;
                    BankAdd := bankAc.Address;
                    BankAdd2 := bankAc."Address 2";
                    bankPost := bankAc."Post Code";
                    bankcity := bankAc.City;
                    // Kartika // need Country Name instead of Code // tmy adarsh 23-4-25\
                    country.Reset();
                    country.SetRange(Code, bankAc."Country/Region Code");
                    if country.FindFirst() then
                        BankRegionCode := country.Name;
                    // Kartika // need Country Name instead of Code // tmy adarsh 23-4-25

                    SwiftCode := bankAc."SWIFT Code";
                    AccNo := bankAc."Bank Account No.";
                end;
                if not bankAc.FindFirst() then begin
                    "Cust Bank".Reset();
                    "Cust Bank".SetRange("Customer No.", "sell-to Customer No.");
                    if "Cust Bank".FindFirst() then begin
                        BranchNo := "Cust Bank"."Bank Branch No.";
                        BankName := "Cust Bank".Name;
                        BankAdd := "Cust Bank".Address;
                        BankAdd2 := "Cust Bank"."Address 2";
                        bankPost := "Cust Bank"."Post Code";
                        bankcity := "Cust Bank".City;
                        Iban := "Cust Bank".IBAN;
                        Others := "Cust Bank".Others;

                        // Kartika // need Country Name instead of Code // tmy adarsh 23-4-25
                        country.Reset();
                        country.SetRange(Code, "Cust Bank"."Country/Region Code");
                        if country.FindFirst() then
                            BankRegionCode := country.Name;
                        // Kartika // need Country Name instead of Code // tmy adarsh 23-4-25

                        SwiftCode := "Cust Bank"."SWIFT Code";
                        AccNo := "Cust Bank"."Bank Account No.";
                        Namebank := "Sell-to Customer Name";

                    end;
                end;

                // shipment.Reset();
                // shipment.SetRange(Code, "Shipment Method Code");
                // if shipment.FindFirst() then begin
                //     Basis := shipment.Code;

                // end;
                // For the Booleans
                if CIFCheck = true then
                    CIF := true;

                if FOBCheck = true then
                    FOB := true;
                if CFRCheck = true then
                    CFR := true;
                IF LCCheck = true then
                    LC := true;
                if CheckSample = true then
                    "Sample Export" := true;
                if "Sample Export" = true then
                    ConsignedCaption := 'ON ACCOUNT AND RISK OF MESSRS';



                if DlvdRoTank = true then
                    "Dlvd to Singapore_Roadtanker" := true;
                if DlvdBag = true then
                    "Local dlvd to Singapore_Bag" := true;
                if LocalBag = true then
                    "Dlvd to Local_Bag" := true;
                if DlvdLocalRoad = true then
                    "Dlvd to Local_Roadtanker more than one DO" := true;
                if "Dlvd to Local_Roadtanker more than one DO" = true then
                    ConsignedCaption := 'ON ACCOUNT AND RISK OF MESSRS';

                if LocalCust = true then
                    "Local Customer but Basis CIF CFR_Tender" := true;
                if SampleLocal = true then
                    "Sample Local" := true;
                if Sund1 = true then
                    Sundry1 := true;
                if Sund2 = true then
                    Sundry2 := true;
                // For the Booleans

                salesOrder.Reset();
                salesOrder.SetRange("No.", "Order No.");
                if salesOrder.FindFirst() then begin
                    portLoadign := salesOrder."Port of Loading";

                    Payterm := salesOrder."Payment Terms Code";
                    LCNo := salesOrder."LC No.";
                    // freight := salesOrder.Freight;

                end;

                Payment.Reset();
                payment.SetRange(Code, "Payment Terms Code");
                if Payment.FindFirst() then begin
                    PaymentTerm := Payment.Description;
                end;

                currency.reset();
                currency.SetRange(Code, "Currency Code");
                if currency.FindFirst() then begin
                    CurrName := currency.Description;
                    CurrName2 := currency.Code;
                end;

                if "Currency Code" = '' then begin
                    CurrName := 'MALAYSIAN RINGGIT';
                    CurrName2 := 'MYR';
                end



                // Insurance := SalesCallOff."Insurance (Budget)";


            end;


            // trigger OnPreDataItem()
            // begin
            //     insertLC();
            // end;

        }

    }

    requestpage
    {
        AboutTitle = 'Teaching tip title';
        AboutText = 'Teaching tip content';
        layout
        {
            area(Content)
            {
                group("User Input")
                {

                    //                     LC_Page: Boolean;
                    // CFR: Boolean;
                    // FOB: Boolean;
                    // CIF : Boolean;
                    // "Sample Export" : Boolean;
                    // "Dlvd to Singapore_Roadtanker" : Boolean;
                    // "Local dlvd to Singapore_Bag" : Boolean;
                    // "Dlvd to Local_Bag" : Boolean;

                    // "Dlvd to Local_Roadtanker more than one DO" : Boolean;

                    // "Dlvd to Local_Roadtanker one DO" : Boolean;

                    // "Local Customer but Basis CIF CFR_Tender" : Boolean;

                    // "Sample Local" : Boolean;
                    // "Sundry1" : Boolean;
                    // "Sundry2" : Boolean;
                    field(LC; LC)
                    {
                        ApplicationArea = All;
                        Editable = false;
                        trigger OnValidate()
                        begin

                            if LC = true then begin
                                LCCheck := LC;
                            end;
                        end;
                    }

                    field(CFR; CFR)
                    {
                        ApplicationArea = all;
                        Editable = false;

                        trigger OnValidate()
                        begin
                            if CFR = true then begin
                                CGRCheck := CFR;
                            end;
                        end;

                    }
                    field(FOB; FOB)
                    {
                        ApplicationArea = all;
                        Editable = false;

                        trigger OnValidate()
                        begin
                            if FOB = true then begin
                                FOBCheck := FOB;
                            end;
                        end;

                    }
                    field(CIF; CIF)
                    {
                        ApplicationArea = all;
                        Editable = false;

                        trigger OnValidate()
                        begin
                            if CIF = true then begin
                                CIFCheck := CIF;
                            end;
                        end;

                    }
                    field("Sample Export"; "Sample Export")
                    {
                        ApplicationArea = all;
                        Editable = false;

                        trigger OnValidate()
                        begin
                            if "Sample Export" = true then begin
                                CheckSample := "Sample Export";
                            end
                        end;

                    }
                    field("Dlvd to Singapore_Roadtanker"; "Dlvd to Singapore_Roadtanker")//Dlvd to Singapore_Roadtanker
                    {
                        ApplicationArea = all;
                        Editable = false;
                        trigger OnValidate()
                        begin
                            if "Dlvd to Singapore_Roadtanker" = true then
                                DlvdRoTank := "Dlvd to Singapore_Roadtanker";
                        end;

                    }
                    field("Local dlvd to Singapore_Bag"; "Local dlvd to Singapore_Bag")//Local dlvd to Singapore_Bag
                    {
                        ApplicationArea = all;
                        Editable = false;
                        trigger OnValidate()
                        begin
                            if "Local dlvd to Singapore_Bag" = true then begin
                                DlvdBag := "Local dlvd to Singapore_Bag";
                            end;
                        end;

                    }
                    field("Dlvd to Local_Bag"; "Dlvd to Local_Bag")//Dlvd to Local_Bag
                    {
                        ApplicationArea = all;
                        Editable = false;
                        trigger OnValidate()
                        begin
                            if "Dlvd to Local_Bag" = true then
                                "LocalBag" := "Dlvd to Local_Bag";
                        end;

                    }
                    field("Dlvd to Local_Roadtanker more than one DO"; "Dlvd to Local_Roadtanker more than one DO") //Dlvd to Local_Roadtanker more than one DO
                    {
                        ApplicationArea = all;
                        Editable = false;
                        trigger OnValidate()
                        begin
                            if "Dlvd to Local_Roadtanker more than one DO" = true then begin
                                DlvdLocalRoad := "Dlvd to Local_Roadtanker more than one DO";
                            end;
                        end;

                    }
                    field("Dlvd to Local_Roadtanker one DO"; "Dlvd to Local_Roadtanker one DO") //Dlvd to Local_Roadtanker one DO
                    {
                        ApplicationArea = all;
                        Visible = false;

                    }
                    field("Local Customer but Basis CIF CFR_Tender"; "Local Customer but Basis CIF CFR_Tender")//Local Customer but Basis CIF CFR_Tender
                    {
                        ApplicationArea = all;
                        Editable = false;

                        trigger OnValidate()
                        begin
                            if "Local Customer but Basis CIF CFR_Tender" = true then begin
                                LocalCust := "Local Customer but Basis CIF CFR_Tender";
                            end;
                        end;

                    }
                    field("Sample Local"; "Sample Local")//Sample Local
                    {
                        ApplicationArea = all;
                        Editable = false;

                        trigger OnValidate()
                        begin
                            if "Sample Local" = true then begin
                                SampleLocal := "Sample Local";
                            end;
                        end;

                    }
                    field(Sundry1; Sundry1)
                    {
                        ApplicationArea = all;
                        Editable = false;

                        trigger OnValidate()
                        begin
                            if Sundry1 = true then begin
                                Sund1 := Sundry1;
                            end;
                        end;

                    }
                    field(Sundry2; Sundry2)
                    {
                        ApplicationArea = all;
                        Editable = false;
                        trigger OnValidate()
                        begin
                            if Sundry2 = true then begin
                                Sund2 := Sundry2;
                            end;
                        end;

                    }
                    field("No Charge"; "No Charge")
                    {
                        ApplicationArea = all;
                        Editable = false;
                    }

                }
            }
        }


        actions
        {
            area(processing)
            {
                action(LayoutName)
                {
                    ApplicationArea = All;

                }
            }
        }
    }
    trigger OnPreReport()
    var
        SalesCallOff: Record "SalesCall-offHdr_POC-Log_Shp";

    begin
        insertLC();
        // LC_Page := false;
        // CFR := false;
        // FOB := false;
        // CIF := false;


    end;

    // trigger OnPostReport()
    // begin
    //     if CFR = true then
    //         CFR := true;
    // end;

    trigger OnInitReport()
    var
        SalesCallOff: Record "SalesCall-offHdr_POC-Log_Shp";
        SalesInvHeader: Record "Sales Invoice Header";
        SingleInst: Codeunit "Single Instance";
        OrderNum: code[20];
    begin
        RSPO := false;
        OrderNum := SingleInst.Getvalue();
        // insertLC();
        SalesCallOff.Reset();
        SalesCallOff.SetRange("Sales Order No.", OrderNum);
        if SalesCallOff.FindFirst() then
            // if SalesCallOff.Rspo = true then
            RSPO := SalesCallOff.rspo;
        CertNo := SalesCallOff."RSPO Certification No.";
        Expdate := SalesCallOff."RSPO Expiry Date";
        // if (SalesCallOff."Payment Terms" = 'LCS') then
        //     if (SalesCallOff."Shipment Method Code" = 'CIF') then
        //         IF SalesCallOff.Type = SalesCallOff.Type::Export THEN
        //             LC := true;

        // if (SalesCallOff."Shipment Method Code" = 'CFR') then
        //     if (SalesCallOff."Payment Terms" <> 'LCS') then
        //         CFR := true;

        // if (SalesCallOff."Payment Terms" <> 'LCS') then
        //     if (SalesCallOff."Shipment Method Code" = 'FOB') then
        //         FOB := true;

        // if (SalesCallOff."Shipment Method Code" <> 'CFR') then
        //     if (SalesCallOff."Shipment Method Code" <> 'FOB') then
        //         if (SalesCallOff."Payment Terms" <> 'LCS') then
        //             if (SalesCallOff."Shipment Method Code" <> 'SAMPLE') then
        //                 if (SalesCallOff."Sell-to Country/Region Code" <> 'MY') then
        //                     IF SalesCallOff.Type = SalesCallOff.Type::Export THEN
        //                         CIF := true;

        // if (SalesCallOff."Payment Terms" <> 'LCS') then
        //     if (SalesCallOff."Shipment Method Code" = 'SAMPLE') then
        //         if SalesCallOff."Sell-to Country/Region Code" <> 'MY' then
        //             "Sample Export" := true;

        // if (SalesCallOff."Shipment Method Code" = 'DLVD') then
        //     if (SalesCallOff."Sell-to Country/Region Code" = 'SG') then
        //         if (SalesCallOff."Packing Types" = 'ROAD TANKER') then
        //             "Dlvd to Singapore_Roadtanker" := true;

        // if (SalesCallOff."Shipment Method Code" = 'DLVD') then
        //     if (SalesCallOff."Sell-to Country/Region Code" = 'SG') then
        //         if (SalesCallOff."Packing Types" = 'BAG') OR (SalesCallOff."Packing Types" = 'DRUM') then
        //             "Local dlvd to Singapore_Bag" := true;

        // if (SalesCallOff."Shipment Method Code" <> 'CIF') then
        //     if (SalesCallOff."Shipment Method Code" <> 'CFR') then
        //         IF SalesCallOff."Shipment Method Code" <> 'DLVD' THEN
        //             if (SalesCallOff."Shipment Method Code" <> 'SAMPLE') THEN
        //                 if (SalesCallOff."Shipment Method Code" <> 'SUNDRY GOODS') THEN
        //                     if (SalesCallOff."Shipment Method Code" <> 'SUNDRY SERVICE') THEN
        //                         if (SalesCallOff."Sell-to Country/Region Code" = 'MY') then
        //                             "Dlvd to Local_Bag" := true;

        // if (SalesCallOff."Sell-to Country/Region Code" = 'MY') then
        //     if (SalesCallOff."Shipment Method Code" = 'CIF') OR
        //     (SalesCallOff."Shipment Method Code" = 'CFR') then
        //         "Local Customer but Basis CIF CFR_Tender" := true;

        // if (SalesCallOff."Shipment Method Code" = 'SAMPLE') then
        //     if (SalesCallOff."Sell-to Country/Region Code" = 'MY') then
        //         "Sample Local" := true;

        // if (SalesCallOff."Shipment Method Code" = 'SUNDRY GOODS') then
        //     Sundry1 := true;

        // if (SalesCallOff."Shipment Method Code" = 'SUNDRY SERVICE') then
        //     Sundry2 := true;

        // LC condition
        LC := (SalesCallOff."Payment Terms" = 'LCS') and
              (SalesCallOff."Shipment Method Code" = 'CIF') and
              (SalesCallOff.Type = SalesCallOff.Type::Export);

        // CFR condition
        CFR := (SalesCallOff."Shipment Method Code" = 'CFR') and
               (SalesCallOff."Payment Terms" <> 'LCS');

        // FOB condition
        FOB := (SalesCallOff."Payment Terms" <> 'LCS') and
               (SalesCallOff."Shipment Method Code" = 'FOB');

        // CIF condition
        CIF := (SalesCallOff."Shipment Method Code" <> 'CFR') and
               (SalesCallOff."Shipment Method Code" <> 'FOB') and
               (SalesCallOff."Payment Terms" <> 'LCS') and
               (SalesCallOff."Shipment Method Code" <> 'SAMPLE') and
               (SalesCallOff."Sell-to Country/Region Code" <> 'MY') and
               (SalesCallOff.Type = SalesCallOff.Type::Export);

        // Sample Export condition
        "Sample Export" := (SalesCallOff."Payment Terms" <> 'LCS') and
                           (SalesCallOff."Shipment Method Code" = 'SAMPLE') and
                           (SalesCallOff."Sell-to Country/Region Code" <> 'MY');

        // Dlvd to Singapore_Roadtanker condition
        "Dlvd to Singapore_Roadtanker" := (SalesCallOff.Type = SalesCallOff.Type::Local) AND (SalesCallOff."Shipment Method Code" = 'DLVD') and
                                          (SalesCallOff."Sell-to Country/Region Code" = 'SG') and
                                          (SalesCallOff."Packing Types" = 'ROAD TANKER');

        // Local dlvd to Singapore_Bag condition

        "Local dlvd to Singapore_Bag" := (SalesCallOff.Type = SalesCallOff.Type::Local) AND (SalesCallOff."Shipment Method Code" = 'DLVD') and
                                         (SalesCallOff."Sell-to Country/Region Code" = 'SG') and
                                         ((SalesCallOff."Packing Types" = 'BAG') or (SalesCallOff."Packing Types" = 'DRUM'));

        // Dlvd to Local_Bag condition
        "Dlvd to Local_Bag" := not (SalesCallOff."Shipment Method Code" in ['CIF', 'CFR', 'DLVD', 'SAMPLE', 'SUNDRY GOODS', 'SUNDRY SERVICE']) and
                               (SalesCallOff."Sell-to Country/Region Code" = 'MY') AND (SalesCallOff.Type = SalesCallOff.Type::Local);

        // Local Customer but Basis CIF CFR_Tender condition
        "Local Customer but Basis CIF CFR_Tender" := (SalesCallOff."Sell-to Country/Region Code" = 'MY') and
                                                     ((SalesCallOff."Shipment Method Code" = 'CIF') or (SalesCallOff."Shipment Method Code" = 'CFR'));
                                                     
        "Dlvd to Local_Roadtanker more than one DO" := (SalesCallOff.Type = salescalloff.Type::Local) AND (SalesCallOff."Shipment Method Code" = 'DLVD') AND
        (SalesCallOff."Sell-to Country/Region Code" = 'MY');

        // Sample Local condition
        "Sample Local" := (SalesCallOff."Shipment Method Code" = 'SAMPLE') and
                          (SalesCallOff."Sell-to Country/Region Code" = 'MY');

        // Sundry conditions
        Sundry1 := (SalesCallOff."Shipment Method Code" = 'SUNDRY GOODS');
        Sundry2 := (SalesCallOff."Shipment Method Code" = 'SUNDRY SERVICE');

        if LCCheck2 = true then
            LC := true;
    end;

    // rendering
    // {
    //     layout(LayoutName)
    //     {
    //         Type = Excel;
    //         LayoutFile = 'mySpreadsheet.xlsx';
    //     }
    // }
    procedure insertLC()
        SalesInvHeader: Record "Sales Invoice Header";
    begin
        SalesInvHeader.Reset();
        SalesInvHeader.SetRange("No.", "Sales Invoice Header"."No.");
        if SalesInvHeader.Findfirst() then begin
            OrderNo := SalesInvHeader."Order No.";
        end;
    end;

    var
        BankBool: Boolean;
        Others: Text[50];
        Iban: code[20];
        bankcity: Text[50];
        bankPost: Code[20];

        LCdetails2: Text[2048];
        PaymentInstruction: Text[500];
        LineFreight: Decimal;
        LineInsurance: Decimal;
        PrevVeh: code[50];
        WBTicket: code[2048];
        VehicleEq: code[2048];
        PrevTick: code[50];
        "WBTicket No": code[20];
        ConsignedCaption: text[100];
        CurrName: text[30];
        CurrName2: code[10];

        BankRegionCode: text[50];
        BankAdd2: text[100];

        IncoYear: text[50];
        BranchNo: text[20];
        CustDescription: Text[100];
        RSPO: Boolean;
        LCDetails: Text[2048];
        Namebank: Text[100];
        CompName: Text[100];
        BankName: Text[100];
        BankAdd: text[100];
        SwiftCode: code[20];
        AccNo: Text[30];
        OrderNo: code[20];
        LCCheck2: Boolean;
        CertNo: Code[20];
        ExpDate: Date;
        Sund1: Boolean;
        Sund2: Boolean;
        SampleLocal: Boolean;
        LocalCust: Boolean;
        DlvdLocalRoad: Boolean;
        LocalBag: Boolean;
        "RSPO Caption": Text;
        "RSPO MB": Boolean;
        "RSPO SG": Boolean;
        SailingOn: date;

        "No Charge": Boolean;
        ETA: date;
        DlvdBag: Boolean;
        LCCheck: Boolean;
        CGRCheck: Boolean;
        FOBCheck: Boolean;
        CheckSample: Boolean;
        PortDisCountry: text[50];
        PortLoadCountry: text[50];
        FOBvalue: Decimal;
        VesselName: Text[100];
        // Insurance: Decimal;
        PortLoading: text[50];
        PaymentTerm: text[100];
        LC: Boolean;
        CFR: Boolean;
        CFRCheck: Boolean;
        CIFCheck: Boolean;
        DlvdRoTank: Boolean;
        FOB: Boolean;
        CIF: Boolean;
        "Sample Export": Boolean;
        "Dlvd to Singapore_Roadtanker": Boolean;
        "Local dlvd to Singapore_Bag": Boolean;
        "Dlvd to Local_Bag": Boolean;

        "Dlvd to Local_Roadtanker more than one DO": Boolean;

        "Dlvd to Local_Roadtanker one DO": Boolean;

        "Local Customer but Basis CIF CFR_Tender": Boolean;

        "Sample Local": Boolean;
        "Sundry1": Boolean;
        "Sundry2": Boolean;
        // WbTicketNo: code[20];
        // VehichleNo: code[20];
        // freight: Decimal;
        LCNo: text[20];
        CustName: text[200];
        CustAdd: text[200];
        custadd2: Text[200];
        CustTel: text[200];
        CustFax: text[200];
        Basis: text[100];
        portLoadign: text[200];
        portDis: text[50];
        Payterm: text[200];
        ContractNo: code[30];
        TextArray: array[10] of Text[80];
        currencycode: Text;
        AmountVendor: Decimal;
        NoText: Text;
        RepCheck: Report 1401;
        GrandTotal: Decimal;
        myInt: Integer;
}