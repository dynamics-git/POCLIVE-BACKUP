report 50223 "Sales Invoice New"
{
    UsageCategory = Administration;
    ApplicationArea = All;
    DefaultLayout = RDLC;
    RDLCLayout = './Sales Invoice/report 50223 Sales Invoice New.rdl';
    PreviewMode = PrintLayout;
    UseRequestPage = true;

    dataset
    {
        dataitem("Sales Invoice Header"; "Sales Invoice Header")
        {
            column("Sales_inv_No"; "No.")
            {

            }
            column(ShowSST;ShowSST){}
            column(CurrExcRate;CurrExcRate){}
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
            column(CIF1;CIF1){}
            column(FOB1; FOB1) { }
            column(CFR1; CFR1) { }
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
            column(Currency_Code;"Currency Code"){}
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

            //QR Fileds
            column(ConsolidatedInvNo_SalesInvoiceHeader; InvRefNo)
            {
            }
            // column(ConsolidatedInvNo_SalesInvoiceHeader; ConsolidatedInvNo)
            // {
            // }
            column(IsConsolidated_SalesInvoiceHeader; IsConsolidated)
            {
            }
            column(eMyDateTimeofValidation_SalesInvoiceHeader; "eMy DateTime of Validation")
            {
            }
            column(eMyValidationLink_SalesInvoiceHeader; "eMy Validation Link")
            {
            }
            column(eMyUniqueIdentifierNumber_SalesInvoiceHeader; "eMy Unique Identifier Number")
            {
            }
            column(QRCode_SalesInvoiceHeader; "emy QR Code")
            {
            }
             column(CustTIN; CustTIN) { }
            column(CustVatRegNo; CustVatRegNo) { }
            column(CustRegNo; CustRegNo) { }
            column(CustSST;CustSST){}
            //QR Fileds
            column(Show_Conversion;"Show Conversion"){}
            column(VAT_Bus__Posting_Group;"VAT Bus. Posting Group"){}
                column(SalesTaxExem;SalesTaxExem){}
                column(ExpiredDateFrom;ExpiredDateFrom){}
                column(ExpiredDate;ExpiredDate){}



            dataitem("Sales Invoice Line"; "Sales Invoice Line")
            {
                DataItemLink = "Document No." = field("No.");

                // column(LC_Details; "LC Details")
                // {

                // }
                column(No_; "No.")
                {

                }
                column(eMy_Classification_Code;"eMy Classification Code"){}
                // need new fileds in the report /TMY /ADARSH / 1/7/25
                column(GetLineAmountExclVAT;GetLineAmountExclVAT){}
                column(GetLineAmountInclVAT; IncludingVat){}
                column(SST;SST){
                    
                }

                column(NewGrandTotal;ExcludingVat){}
                column(VAT__;"VAT %"){}
                // need new fileds in the report /TMY /ADARSH / 1/7/25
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
                    Customer2 : Record Customer;
                // rec : Record Equipment ta

                begin
                    IncludingVat := 0;
                    ExcludingVat := 0;
                    "Sales Invoice Line".SetFilter(Type, '=%1', "Sales Invoice Line".Type::Item);
                    if "Quantity (Base)" <> 0 then begin
                        LineFreight += Freight;
                        LineInsurance += Insurance;
                    end;
                   
                    ContractNo := "Blanket Order No.";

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
                        else
                            IncoYear := '';

                        Basis := SalesCallOff."Incoterm Destination";
                        // LCDetails := SalesCallOff."LC Details";

                        if SalesCallOff."RSPO MB" = true then
                            "RSPO Caption" := 'RSPO MB-GRADE';
                        if SalesCallOff."RSPO SG" = true then
                            "RSPO Caption" := 'RSPO SG-GRADE';


                    end;
                    customer.Reset();
                    customer.SetRange("No.", "Sell-to Customer No.");
                    if customer.FindFirst() then
                    CustName := customer.Name;
                    CustAdd := customer.Address;
                    CustAdd2 := customer."Address 2";
                    CustTel := customer."Phone No.";
                    CustFax := customer."Fax No.";
                    CustTIN := customer."eMY TIN";
                    CustVatRegNo := customer."VAT Registration No.";
                    CustRegNo := customer."Registration Number";
                    CustSST := customer."SST No.";

                    // new calculation / TMY/ADARS/ 01-7-25
                    if "VAT %" = 0 then begin
                        ExcludingVat := "Line Amount";
                        SST := 0;
                        IncludingVat := ExcludingVat + SST;
                    end
                    else begin
                        ExcludingVat := "Line Amount";
                        SST := ExcludingVat * "VAT %" / 100;
                        IncludingVat := ExcludingVat + SST;
                    end;
                end;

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
                 // barchode vars
                BarcodeSymbology2D: Enum "Barcode Symbology 2D";
                BarcodeFontProvider2D: Interface "Barcode Font Provider 2D";
                BarcodeString: Text;
                Client: HttpClient;
                Response: HttpResponseMessage;
                URL: Text;
                InS: InStream;
                OutS: OutStream;
                Filename: Text;
                VatPosting: Record "VAT Business Posting Group";
                CurrExc : Record "Currency Exchange Rate";


            begin
                ShowSST := false;
                BankBool := false;
                LCDetails := "LC Details";
                LCdetails2 := "LC Details 2";
                Clear(WBTicket);
                Clear(VehicleEq);
                Clear(PrevTick);
                clear(PrevVeh);
                // Message('the currency code is %1',"Currency Code");
                 Customer.Reset();
                    customer.SetRange("No.","Sell-to Customer No.");
                    if Customer.FindFirst() then begin
                        SalesTaxExem := Customer."Exemption Certificate Number";
                        ExpiredDate := customer."Exemption Certificate Valid Date to";
                        ExpiredDateFrom := customer."Exemption Certificate Valid Date From";
                    end;
                if "Currency Code" = '' then begin
                    CurrExcRate := 1;
                end
                else
                CurrExcRate := 1/"Currency Factor";

                if ("Currency Code" = '') OR ("Currency Code" = 'MYR') then 
                HideCalculation := true;
                // sst
                // Customer.Reset();
                //     Customer.SetRange("No.", "Sell-to Customer No.");
                //     if Customer.FindFirst() then begin
                        VatPosting.Reset();
                        VatPosting.SetRange(Code, "VAT Bus. Posting Group");
                        if VatPosting.FindFirst() then
                            if VatPosting."Show SST" = true then
                                ShowSST := true;
                    // end;
                    //sst
                
                    PaymentInstruction := 'PAYMENT OTHERWISE THAN IN STRICT COMPLIANCE WITH THE ABOVE PAYMENT INSTRUCTION SHALL NOT DISCHARGE YOUR PAYMENT OBLIGATION TO US. IF ANY CHANGES, KINDLY INFORM OUR COMPANY''S REPRESENTATIVES IMMEDIATELY.';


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
                SalesCallOff.Reset();
                SalesCallOff.SetRange("Sales Order No.", "Order No.");
                if SalesCallOff.FindFirst() then begin
                    if (SalesCallOff."Payment Terms" = 'LCS') AND (SalesCallOff."Shipment Method Code" = 'LC')
                    then
                        CIF := true;
                end;
                compInfo.get();
                CompName := compInfo.Name;
                CompTin := compInfo."eMy Supplier TIN";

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
                end;

                 // barchode validations 
                if "emy QR Code".HasValue then
                    CalcFields("emy QR Code")
                else begin
                    if "eMy Validation Link" <> '' then begin
                        URL := 'http://api.qrserver.com/v1/create-qr-code/?data=' + "eMy Validation Link";
                        if Client.get(URL, Response) then begin
                            if Response.IsSuccessStatusCode() then begin
                                Response.Content().ReadAs(InS);
                                "emy QR Code".CreateOutStream(OutS);
                                CopyStream(OutS, InS);
                                CalcFields("emy QR Code");
                            end;
                        end;
                    end;
                 // barchode validations 


                 if "Sales Invoice Header".ConsolidatedInvNo <> '' then begin
                        InvRefNo := "Sales Invoice Header".ConsolidatedInvNo;
                    end else begin
                        InvRefNo := "Sales Invoice Header"."No.";
                    end;

            end;
            end;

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
                        Caption = 'Dlvd to Local';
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
                        Editable = true;
                    }
                    field(LC; LC)
                    {
                        ApplicationArea = All;
                        Editable = false;
                        Visible = LCVisible;
                        Caption = 'CFR-LC';
                        trigger OnValidate()
                        begin

                            if LC = true then begin
                                LCCheck := LC;
                            end;
                        end;
                    }
                    field(FOB1; FOB1)
                    {
                        ApplicationArea = all;
                        Editable = false;
                        Caption = 'FOB-LC';
                    }
                    field(CIF1; CIF1)
                    {
                        ApplicationArea = all;
                        Editable = false;
                        Caption = 'CIF-LC';
                    }

                }
                group("Conversion to Local"){
                        Visible = Hidebool;
                    field("Show Conversion";"Show Conversion"){
                        ApplicationArea = all;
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
        

    end;

    trigger OnInitReport()
    var
        SalesCallOff: Record "SalesCall-offHdr_POC-Log_Shp";
        SalesInvHeader: Record "Sales Invoice Header";
        SingleInst: Codeunit "Single Instance";
        OrderNum: code[20];
        Docno : Code[20];
        VatBus : Record "VAT Business Posting Group";
        payment : Record "Payment Terms";
    begin
        // "VAT Bus. Posting Group" := "Sales Invoice Header"."VAT Bus. Posting Group";
        
        RSPO := false;
        Hidebool := false;
        OrderNum := SingleInst.Getvalue();
        // new calcualtions
        Docno := SingleInst.Getvalue2();
        SalesInvHeader.Reset();
        SalesInvHeader.SetRange("No.",Docno);
        if SalesInvHeader.FindFirst() then begin
            VatBus.Reset();
            VatBus.SetRange(Code,SalesInvHeader."VAT Bus. Posting Group");
            if VatBus.FindFirst() then 
            if VatBus."Show SST" = true then 
            Hidebool := true;
        end;
        // new calcualtions

        // insertLC();
        SalesCallOff.Reset();
        SalesCallOff.SetRange("Sales Order No.", OrderNum);
        if SalesCallOff.FindFirst() then
            // if SalesCallOff.Rspo = true then
            RSPO := SalesCallOff.rspo;
        CertNo := SalesCallOff."RSPO Certification No.";
        Expdate := SalesCallOff."RSPO Expiry Date";
        payment.Reset();
        payment.SetRange(Code,SalesCallOff."Payment Terms");
        if payment.FindFirst() then

        // LC condition

        if (payment."LC Received" = true) and
    (SalesCallOff."Shipment Method Code" = 'CFR') and
    (SalesCallOff.Type = SalesCallOff.Type::Export) then begin
            LCVisible :=true;
            lc := true;
            CFR1 := LC;
            // LC := CFR1;
        end;

        // CFR condition
        CFR := (SalesCallOff."Shipment Method Code" = 'CFR') and 
               (payment."LC Received" = false) and 
               (SalesCallOff.Type = SalesCallOff.Type::Export) and 
               (SalesCallOff."Sell-to Country/Region Code" <> 'MY');


        // FOB condition
        FOB := (payment."LC Received" = false) and
               (SalesCallOff."Shipment Method Code" = 'FOB');

        // FOB1 condition
        
        FOB1 := (payment."LC Received" = true) and
               (SalesCallOff."Shipment Method Code" = 'FOB') and (SalesCallOff.Type = SalesCallOff.Type::Export);

        // CIF condition
        CIF := 
               (SalesCallOff."Shipment Method Code" = 'CIF') and
               (payment."LC Received" = false) and
               (SalesCallOff."Sell-to Country/Region Code" <> 'MY') and
               (SalesCallOff.Type = SalesCallOff.Type::Export);

        // CIF1 condition
        CIF1 := (SalesCallOff."Shipment Method Code" <> 'CFR') and
               (SalesCallOff."Shipment Method Code" <> 'FOB') and
               (SalesCallOff."Shipment Method Code" <> 'DLVD') and
               (SalesCallOff."Shipment Method Code" <> 'EXW') and
               (payment."LC Received" = true) and
               (SalesCallOff."Shipment Method Code" <> 'SAMPLE') and
               (SalesCallOff."Sell-to Country/Region Code" <> 'MY') and
               (SalesCallOff.Type = SalesCallOff.Type::Export);
        if CIF1 = true then begin
            LC := CIF1;
        end; 

        // Sample Export condition
        "Sample Export" := (SalesCallOff.Type = SalesCallOff.Type::"Export") AND (SalesCallOff."Sample Boolean" = true) OR ("Sales Invoice Header"."Sample Boolean" =true);
          // Sample Local condition
        "Sample Local" := (SalesCallOff.Type = SalesCallOff.Type::"Local") AND(SalesCallOff."Sample Boolean" = true) OR ("Sales Invoice Header"."Sample Boolean" =true);
                           // flow a sample boolean to call off then posted sales Inv

        // Dlvd to Singapore_Roadtanker condition
        "Dlvd to Singapore_Roadtanker" := (SalesCallOff."Shipment Method Code" = 'DLVD') and
                                          (SalesCallOff."Sell-to Country/Region Code" = 'SG') and
                                          (SalesCallOff."Packing Types" = 'RTK');

        // Local dlvd to Singapore_Bag condition

        "Local dlvd to Singapore_Bag" := (SalesCallOff."Shipment Method Code" = 'DLVD') and
                                         (SalesCallOff."Sell-to Country/Region Code" = 'SG') and
                                         ((SalesCallOff."Packing Types" = 'BAG') or (SalesCallOff."Packing Types" = 'DRM'));

        // Dlvd to Local_Bag condition
        "Dlvd to Local_Bag" :=  (SalesCallOff."Sample boolean" = false)and
    (SalesCallOff."Shipment Method Code" <> 'CIF') and
    (SalesCallOff."Shipment Method Code" <> 'CFR') and
    (SalesCallOff."Shipment Method Code" <> 'DLVD') and
    (SalesCallOff."Shipment Method Code" <> 'SAMPLE') and
    (SalesCallOff."Shipment Method Code" <> 'SUNDRY GOODS') and
    (SalesCallOff."Shipment Method Code" <> 'SUNDRY SERVICE') and
    (SalesCallOff.Type = SalesCallOff.Type::Local);

        // Local Customer but Basis CIF CFR_Tender condition
        "Local Customer but Basis CIF CFR_Tender" := (SalesCallOff."Sell-to Country/Region Code" = 'MY') and (SalesCallOff.Type = SalesCallOff.Type::Export) And
                                                     ((SalesCallOff."Shipment Method Code" = 'CIF') or (SalesCallOff."Shipment Method Code" = 'CFR'));

        "Dlvd to Local_Roadtanker more than one DO" := (SalesCallOff.Type = salescalloff.Type::Local) AND (SalesCallOff."Shipment Method Code" = 'DLVD') AND
        (SalesCallOff."Sell-to Country/Region Code" = 'MY');

        if LCCheck2 = true then
            LC := true;
        
    end;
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
    CustSST : text[35];
    SST : Decimal;
    ExpiredDate : date;
    ExpiredDateFrom : Date;
    SalesTaxExem : Text[35];
    Hidebool : Boolean;
    "VAT Bus. Posting Group" : code[20];
    "Show Conversion" : Boolean;

    "Currency Code" : code[10];
    HideCalculation : Boolean;
    CurrExcRate : Decimal;
    ShowSST : Boolean;
     CustTIN: Code[14];
        CustRegNo: Text[50];
        CustVatRegNo: Text[20];
        InvRefNo: Code[20];

    CompTin : code[14];
    ExcludingVat : Decimal;
    IncludingVat : Decimal;
    NewGrandTotal : Boolean;
    LCVisible : Boolean;
        CIF1: Boolean;
        CFR1: Boolean;
        FOB1: Boolean;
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
                                       
