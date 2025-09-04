reportextension 60103 "Sales Standard Custom" extends "Standard Sales - Invoice"
{
    dataset
    {
        add(Header)
        {
            column(Bill_to_Customer_No_; "Bill-to Customer No.") { }
            column(No_; "No.") { }
            column(Document_Date; "Document Date")
            {

            }
            column(Payment_Terms_Code; PaymentTerm) { }
            column(Due_Date; "Due Date") { }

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
            column(SwiftCode; SwiftCode)
            {
            }
            column(AccNo; AccNo)
            {

            }
            column(Namebank; Namebank)
            {

            }
            column(CurrName; CurrName)
            {

            }
            column(CurrName2; CurrName2) { }
            column(BankPost; BankPost) { }
            column(BankCount; BankCount) { }
            column(BankCity; BankCity) { }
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
            column(CustSST; CustSST) { }
            //QR Fileds
            column(CustName; CustName)
            {

            }
            column(CustAdd; CustAdd)
            {

            }
            column(custadd2; custadd2)
            {

            }
            column(custCity; custCity) { }
            column(custpost; custpost) { }
            column(custCountry; custCountry) { }
            column(CustTel; CustTel)
            {

            }
            column(CustFax; CustFax)
            {

            }
            column(ShowSST; ShowSST) { }
            column(SalesTaxExem; SalesTaxExem) { }
            column(ExpiredDateFrom; ExpiredDateFrom) { }
            column(ExpiredDate; ExpiredDate) { }
            column(GetLineAmountInclVAT; IncludingVat) { }
            column(NewGrandTotal; ExcludingVat) { }
            column(SST; SST) { }


        }
        add(Line)
        {
            column(Unit_of_Measure_Code; "Unit of Measure Code")
            {

            }
            column(eMy_Classification_Code; "eMy Classification Code") { }
            column(GetLineAmountExclVAT; GetLineAmountExclVAT) { }

            column(VAT__; "VAT %") { }


        }
        modify(line)
        {
            trigger OnAfterAfterGetRecord()
            begin
                IncludingVat := 0;
                ExcludingVat := 0;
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
                    // IncludingVat := ExcludingVat / salesline."VAT %";
                end;
            end;
        }

        modify(Header)
        {
            trigger OnAfterAfterGetRecord()
            var
                bankAc: record "Bank Account";
                CompInfo: Record "Company Information";
                "Cust Bank": Record "Customer Bank Account";
                currency: Record Currency;
                payment: Record "Payment Terms";
                Country: Record "Country/Region";
                Customer: Record Customer;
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
                salesLine: Record "Sales Invoice Line";

            begin
                showSST := false;
                customer.Reset();
                customer.SetRange("No.", "Sell-to Customer No.");
                if customer.FindFirst() then begin
                    CustName := customer.Name;
                    CustAdd := customer.Address;
                    CustAdd2 := customer."Address 2";
                    CustTel := customer."Phone No.";
                    CustFax := customer."Fax No.";
                    CustTIN := customer."eMY TIN";
                    CustVatRegNo := customer."VAT Registration No.";
                    SalesTaxExem := Customer."Exemption Certificate Number";
                    ExpiredDate := customer."Exemption Certificate Valid Date to";
                    ExpiredDateFrom := customer."Exemption Certificate Valid Date From";
                    CustRegNo := customer."Registration Number";
                    CustSST := Customer."SST No.";
                    custpost := Customer."Post Code";
                    custCity := Customer.City;
                    Country2.Reset();
                    Country2.SetRange(Code, "Sell-to Country/Region Code");
                    if Customer.FindFirst() then
                        custCountry := Country2.Name;
                    VatPosting.Reset();
                    VatPosting.SetRange(Code, Customer."VAT Bus. Posting Group");
                    if VatPosting.FindFirst() then
                        if VatPosting."Show SST" = true then
                            ShowSST := true;
                end;
                payment.Reset();
                payment.SetRange(Code, "Payment Terms Code");
                if payment.FindFirst() then begin
                    PaymentTerm := payment.Description;
                end;
                currency.reset();
                currency.SetRange(Code, "Currency Code");
                if currency.FindFirst() then begin
                    CurrName := currency.Description;
                    CurrName2 := currency.Code;
                end
                else begin
                    CurrName := 'MALAYSIAN RINGGIT';
                    CurrName2 := 'MYR';
                end;

                bankAc.Reset();
                bankAc.SetRange("No.", "Company Bank Account Code");
                if bankAc.FindFirst() then begin
                    BranchNo := bankAc."Bank Branch No.";
                    BankName := bankAc.Name;
                    BankAdd := bankAc.Address;
                    BankAdd2 := bankAc."Address 2";
                    BankPost := bankAc."Post Code";
                    BankCity := bankAc.City;
                    Country.Reset();
                    Country.SetRange(Code, bankAc."Country/Region Code");
                    if Country.FindFirst() then begin
                        BankCount := Country.Name;
                    end;
                    BankRegionCode := bankAc."Country/Region Code";
                    SwiftCode := bankAc."SWIFT Code";
                    AccNo := bankAc."Bank Account No.";
                    compInfo.get();
                    Namebank := compInfo.Name;
                end;
                if not bankAc.FindFirst() then begin
                    "Cust Bank".Reset();
                    "Cust Bank".SetRange("Customer No.", "sell-to Customer No.");
                    if "Cust Bank".FindFirst() then begin
                        BranchNo := "Cust Bank"."Bank Branch No.";
                        BankName := "Cust Bank".Name;
                        BankAdd := "Cust Bank".Address;
                        BankAdd2 := "Cust Bank"."Address 2";
                        BankPost := "Cust Bank"."Post Code";
                        BankCity := "Cust Bank".City;
                        Country.Reset();
                        Country.SetRange(Code, "Cust Bank"."Country/Region Code");
                        if Country.FindFirst() then begin
                            BankCount := Country.Name;
                        end;
                        BankRegionCode := "Cust Bank"."Country/Region Code";
                        SwiftCode := "Cust Bank"."SWIFT Code";
                        AccNo := "Cust Bank"."Bank Account No.";
                        Namebank := "Sell-to Customer Name";

                    end;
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
                end;
                if Header.ConsolidatedInvNo <> '' then begin
                    InvRefNo := Header.ConsolidatedInvNo;
                end else begin
                    InvRefNo := Header."No.";
                end;

                SalesLine.Reset();
                SalesLine.SetRange("Document No.", "No.");
                if SalesLine.FindFirst() then begin
                    // new calculation / TMY/ADARS/ 01-7-25
                    if salesline."VAT %" = 0 then begin
                        ExcludingVat := salesline."Line Amount";
                        SST := 0;
                        IncludingVat := ExcludingVat + SST;
                    end
                    else begin
                        ExcludingVat := salesline."Line Amount";
                        SST := ExcludingVat * SalesLine."VAT %" / 100;
                        IncludingVat := ExcludingVat + SST;
                        // IncludingVat := ExcludingVat / salesline."VAT %";

                    end;
                    // new calculation / TMY/ADARS/ 01-7-25
                end;
            end;
        }
    }


    requestpage
    {
    }


    rendering
    {
        layout("Sundry Invoice")
        {
            Type = RDLC;
            LayoutFile = './Report Ext Layouts/SalesInvoiceCustom.rdl';
        }
    }

    var
        Country2: Record "Country/Region";

        custpost: Code[20];
        custCity: Text;
        custCountry: Text;
        CustSST: text[35];
        SST: Decimal;
        ExcludingVat: Decimal;
        IncludingVat: Decimal;
        NewGrandTotal: Boolean;
        ExpiredDate: date;
        ExpiredDateFrom: Date;
        SalesTaxExem: Text[35];
        ShowSST: Boolean;
        InvRefNo: Code[20];

        CustName: text[200];
        CustAdd: text[200];
        custadd2: Text[200];
        CustTel: text[200];
        CustFax: text[200];
        CustTIN: Code[14];
        CustRegNo: Text[50];
        CustVatRegNo: Text[20];
        BankCity: Text[30];
        BankPost: Code[20];
        BankCount: Text[50];
        PaymentTerm: Text[100];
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

        BankRegionCode: code[10];
        BankAdd2: text[100];

        IncoYear: text[50];
        BranchNo: text[20];
        CustDescription: Text[100];
        RSPO: Boolean;
        LCDetails: Text[2048];
        Namebank: Text[100];
        BankName: Text[100];
        BankAdd: text[100];
        SwiftCode: code[20];
        AccNo: Text[30];
        OrderNo: code[20];
        LCCheck2: Boolean;
        CertNo: Code[20];
        ExpDate: Date;

        PaymentTermName: text[100];
}