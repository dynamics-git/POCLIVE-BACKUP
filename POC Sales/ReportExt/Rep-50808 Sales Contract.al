report 50808 "Sales Contract"
{
    Caption = 'Sales Contract';
    DefaultLayout = RDLC;
    RDLCLayout = './src/RDLC/Sales Contract.rdl';
    ApplicationArea = All;
    UsageCategory = ReportsAndAnalysis;
    dataset
    {
        dataitem("Company Information"; "Company Information")
        {
            DataItemTableView = SORTING("Primary Key");
            column(COMPANYNAME; COMPANYNAME)
            {
            }
            column(ComName; ComName)
            {
            }
            column(RSPO_Certificate_Number; "RSPO Certificate Number") { }
            column(Name; Name)
            { }
            column(Address; Address)
            { }
            column(Address_2; "Address 2")
            { }
            column(City; City)
            { }
            column(Post_Code; "Post Code") { }
            column(County; County)
            { }
            // column(CountryName; CountryName) { }
            column(Phone_No_; "Phone No.")
            { }
            column(Fax_No_; "Fax No.")
            { }
            column(E_Mail; "E-Mail")
            { }

            column(Home_Page; "Home Page")
            { }
            column(comTel; comTel)
            {
            }
            column(Registration_No_; "Registration No.") { }
            column(comFax; comFax)
            {
            }
            // column(Picutre; "Company Information".Picture)
            // {
            // }
            column(ComAddress; ComAddress)
            {
            }
            column(BankName; BankName)
            {
            }
            column(BankAddress; BankAddress)
            {
            }
            column(ACNo; ACNo)
            {
            }
            column(SwiftCode; SwiftCode)
            {
            }
            column(Email; Email)
            {
            }
            column(HomePage; HomePage)
            {
            }
            column(ComTelFax; ComTelFax)
            {
            }
            column(ACNo2; ACNo2)
            {
            }
            column(Industrial_Classification; "Industrial Classification") { }
            dataitem("Sales Header"; "Sales Header")
            {
                RequestFilterFields = "No.", "Document Type";
                column(DocumentNo; "No.")
                {
                }
                column(Date; "Document Date")
                {
                }
                column(OCNo; "No.")
                {
                }
                column(CustOrdNo; "No.")
                {
                }
                column(CustOrderNo; "Sales Header"."Your Reference")
                { }
                column(Requested_Delivery_Date; "Requested Delivery Date")
                { }
                column(Packing_Description; "Sales Header"."Packing Description")
                { }
                column(ShipMethName; ShipMethName)
                {

                }

                column(ShipPeriod; ShipPeriod)
                {

                }
                column(PaymentTermName; PaymentTermName)
                {

                }
                column(Shipment; "Sales Header"."Port Of Loading")
                {
                }
                column(Shipment_Period; "Shipment Period")
                {

                }
                column(Picutre; "recCompInfor".Picture)
                {

                }

                column(CustomerName; CustomerName)
                {

                }
                column(CustomerAddress; CustomerAddress)
                {

                }
                column(customeraddress2; customeraddress2)
                {

                }
                column(customerState; customerState)
                {

                }
                column(customerPost; customerPost)
                {

                }
                column(CustomerCity; CustomerCity)
                {

                }
                column(Incoterm_Destination; "Incoterm Destination")
                {

                }
                column(Incoterm_Year; "Incoterm Year")
                {

                }
                column(IncoDest; IncoDest)
                {

                }
                column(Start_Date; "Start Date")
                {

                }
                column(Valid_To; "Valid To")
                {

                }
                column(Remark; Remark)
                {

                }
                column(Shipment_Method_Code; "Shipment Method Code")
                {

                }
                column(Terms___Conditions; "Terms & Conditions")
                {

                }
                column(RSPO_Certification_No_; "RSPO Certification No.")
                {

                }
                column(RSPO_Expiry_Date; "RSPO Expiry Date")
                {

                }
                column(RSPOMBCap; RSPOMBCap)
                {

                }
                column(RSPOSGCAp; RSPOSGCAp) { }
                column(CurrName2; CurrName2) { }

                // need new fileds in the report /TMY /ADARSH / 1/7/25
                column(GetLineAmountInclVAT; IncludingVat) { }

                column(NewGrandTotal; ExcludingVat) { }
                // need new fileds in the report /TMY /ADARSH / 1/7/25

                // new fileds for E invoice 
                column(compemail; compemail)
                {

                }
                column(CustTIN; CustTIN) { }
                // new fileds for E invoice 


                dataitem("Sales Line"; "Sales Line")
                {
                    DataItemLinkReference = "Sales Header";
                    DataItemLink = "Document No." = FIELD("No."), "Document Type" = field("Document Type");
                    // DataItemTableView = SORTING("Type", "Document No.", "Line No.") WHERE("Type" = FILTER(item));
                    column(LineNo; "Sales Line"."Line No.")
                    {
                    }
                    column(Document_No_; "Document No.")
                    {

                    }
                    column(VAT__; "VAT %") { }

                    column(GetLineAmountExclVAT; GetLineAmountExclVAT()) { }

                    column(SalesDescription; "Sales Line".Description)
                    {

                    }

                    column(DimensionCode; DimensionCode)
                    {

                    }
                    column(Currency_Code; CurrencyText)
                    {

                    }






                    column(SalesNo; "Sales Line"."No.")
                    {
                    }
                    // column(Quantity__Base_; "Sales Line"."Quantity (Base)")
                    // {

                    // }
                    column(Quantity; "Sales Line".Quantity)
                    {

                    }
                    column(SQuantity; SQuantity)
                    {

                    }
                    column(Line_Amount; "Sales Line"."Line Amount")
                    {

                    }
                    column(Unit_of_Measure_Code; "Unit of Measure Code")
                    {

                    }
                    column(Unit_Price; "Sales Line"."Unit Price")
                    {

                    }
                    column(unitPrice; unitPrice)
                    {

                    }
                    column(Description; Description)
                    {
                    }
                    column(UnitofMeasureCode; "Sales Line"."Unit of Measure Code")
                    {
                    }
                    column(Total; "Unit Price" * Quantity)
                    {
                    }
                    column(Total_Excl__VAT__MYR_; "Total Excl. VAT (MYR)")
                    {

                    }

                    column(SpecDesc; SpecDesc)
                    {

                    }
                    column(SpecMax; SpecMax)
                    {

                    }
                    column(specMin; specMin)
                    {

                    }
                    column(ItemDim; ItemDim)
                    {

                    }
                    column(ItemDesc; ItemDesc)
                    {

                    }
                    column(CompName; CompName)
                    {

                    }
                    column(CompAdd; CompAdd)
                    {

                    }
                    column(CompAdd2; CompAdd2)
                    {

                    }
                    column(CompTel; CompTel)
                    {

                    }
                    column(compCity; compCity)
                    {

                    }
                    column(CompPost; CompPost)
                    {

                    }
                    column(CountryName; CountryName)
                    {

                    }
                    column(compInd; compInd) { }
                    column(compregis; compregis) { }
                    column(ShowSST; ShowSST) { }
                    column(SST;SST){}
                    trigger OnAfterGetRecord()
                    var
                        Dimension: record "Default Dimension";
                        DimensionValue: Record "Dimension Value";
                        Items: Record Item;

                    begin
                        Dimension.Reset();
                        Dimension.SetRange("No.", "No.");
                        if Dimension.FindFirst() then begin
                            DimensionValue.Reset();
                            DimensionValue.SetRange(Code, Dimension."Dimension Value Code");
                            if DimensionValue.FindFirst() then
                                // if DimensionValue.get(Dimension."Dimension Value Code") then
                                ItemDim := DimensionValue.Name;
                        end;
                        Items.Reset();
                        Items.SetRange("No.", "No.");
                        if items.FindFirst() then begin
                            ItemDesc := Items.Description;
                        end;

                    end;



                }
                trigger OnAfterGetRecord()
                var
                    specLine: record "Specification Line";
                    ShipmentMethod: Record "Shipment Method";
                    paymentTerms: Record "Payment Terms";
                    CountryRegion: Record "Country/Region";
                    portList: Record "Port_POC-Log_Shp";
                    Dimension: record "Default Dimension";
                    GLSetup: Record "General Ledger Setup";
                    CompInfo: Record "Company Information";
                    countryRegion2: record "Country/Region";
                    port: Record "Port_POC-Log_Shp";
                    Currency: Record Currency;
                    VatPosting: Record "VAT Business Posting Group";
                // items : Record Item;
                begin
                    Port.Reset();
                    Port.SetRange(Code, "Incoterm Destination");
                    if not port.FindFirst() then
                        Error('Port %1 Does not exsits', "Incoterm Destination");
                    if "RSPO MB" = true then
                        RSPOMBCap := 'RSPO (MB GRADE)';
                    if "RSPO SG" = true then
                        RSPOSGCAp := 'RSPO (SG GRADE)';
                    if "Currency Code" = '' then begin
                        GLSetup.GET;
                        GLSetup.TESTFIELD("LCY Code");
                        // TotalText := STRSUBSTNO(Text001, GLSetup."LCY Code");
                        CurrencyText := GLSetup."LCY Code";
                    end else begin
                        // TotalText := STRSUBSTNO(Text001, "Currency Code");
                        CurrencyText := "Currency Code"
                    end;
                    portList.Reset();
                    portList.SetRange(Code, "Incoterm Destination");
                    if portList.FindFirst() then begin
                        IncoDest := portList.Description;
                    end;
                    CountryRegion.Reset();
                    CountryRegion.SetRange(Code, "Bill-to Country/Region Code");
                    if CountryRegion.FindFirst() then begin
                        customerState := CountryRegion.Name;
                    end;
                    recCompInfor.get();
                    recCompInfor.CalcFields(Picture);
                    CompName := recCompInfor.Name;
                    CompAdd := recCompInfor.Address;
                    CompAdd2 := recCompInfor."Address 2";
                    CompTel := recCompInfor."Phone No.";
                    compCity := recCompInfor.City;
                    CompPost := recCompInfor."Post Code";
                    compregis := recCompInfor."Registration No.";
                    compInd := recCompInfor."Industrial Classification";
                    compemail := recCompInfor."E-Mail";
                    CustTIN := recCompInfor."eMy Supplier TIN";

                    countryRegion2.Reset();
                    CountryRegion2.SetRange(Code, recCompInfor."Country/Region Code");
                    if countryRegion2.FindFirst() then begin
                        CountryName := countryRegion2.Name;
                    end;

                    if ShipmentMethod.Get("Shipment Method Code") then begin
                        ShipMethName := ShipmentMethod.Description;
                        ShipPeriod := (ShipmentMethod."Last Modified Date Time");
                    end;



                    if paymentTerms.get("Payment Terms Code") then begin
                        PaymentTermName := paymentTerms.Description;
                    end;
                    if Customer.get("Sell-to Customer No.") then begin
                        CustomerName := Customer.Name;
                        CustomerAddress := Customer.Address;
                        customeraddress2 := Customer."Address 2";
                        CustomerCity := Customer.City;
                        customerPost := customer."Post Code";
                    end;

                    Customer.Reset();
                    Customer.SetRange("No.", "Sell-to Customer No.");
                    if Customer.FindFirst() then begin
                        VatPosting.Reset();
                        VatPosting.SetRange(Code, Customer."VAT Bus. Posting Group");
                        if VatPosting.FindFirst() then
                            if VatPosting."Show SST" = true then
                                ShowSST := true;
                    end;


                    SalesLine.Reset();
                    SalesLine.SetRange("Document No.", "No.");
                    // SalesLine.SetRange(SalesLine.Type,"Sales Line".type::Item);
                    if SalesLine.FindFirst() then begin
                        SalesNo := SalesLine."Document No.";
                        unitPrice := SalesLine."Unit Price";
                        SQuantity := "Sales Line".Quantity;
                        repeat
                            if "SalesLine"."No." <> '' then
                                "Total Excl. VAT (MYR)" += SalesLine."Line Amount";
                        until SalesLine.Next() = 0;
                    end;

                    // new calculation / TMY/ADARS/ 01-7-25
                    if salesline."VAT %" = 0 then begin
                        ExcludingVat := salesline."Line Amount";
                        SST := 0;
                        IncludingVat := ExcludingVat + SST
                    end
                    else begin
                        ExcludingVat := salesline."Line Amount";
                        SST := ExcludingVat * SalesLine."VAT %" / 100;
                        IncludingVat := ExcludingVat + SST;
                    end;
                    // new calculation / TMY/ADARS/ 01-7-25
                    currency.reset();
                    currency.SetRange(Code, "Currency Code");
                    if currency.FindFirst() then begin
                        // CurrName := currency.Description;
                        CurrName2 := currency.Code;
                    end;
                    if not currency.FindFirst() then
                        CurrName2 := 'MYR';
                end;

            }


            dataitem("Specification Line"; "Specification Line")
            {
                DataItemLink = "Spec ID" = FIELD("Spec ID");
                DataItemLinkReference = "Sales Line";
                column(Character_Code; "Character Code")
                { }
                column(Character_Type; "Character Type") { }
                column(Spec_Description; Description)
                {
                }
                column(Min__Value__Num_; "Min. Value (Num)")
                { }
                column(Max__Value__Num_; "Max. Value (Num)")
                { }
                column(Normal_Value__Char_; "Normal Value (Char)")
                {

                }
                column(NewMin; NewMin) { }
                column(Dash; Dash) { }
                trigger OnAfterGetRecord()
                begin
                    Dash := '-';
                    // tmy adarsh / 5-3-25// new Spec line validation
                    NewMin := false;
                    if ("Normal Value (Char)" <> '') AND ("Min. Value (Num)" = 0) then
                        NewMin := true;
                    if ("Normal Value (Char)" = '') then
                        NewMin := false;
                    // tmy adarsh / 5-3-25// new Spec line validation
                end;
            }


        }
    }


    var
        SST: Decimal;
        compemail: text[80];
        CustTIN: code[14];
        ShowSST: Boolean;
        SalesVat: Decimal;
        SaleslineAmount: Decimal;
        CurrName2: code[10];
        ExcludingVat: Decimal;
        IncludingVat: Decimal;
        compInd: Text[30];
        compregis: text[20];
        NewMin: Boolean;
        RSPOMBCap: text;
        RSPOSGCAp: Text;
        CountryName: Text[50];
        compCity: text[30];
        CompPost: Code[20];
        CompName: text[100];
        CompAdd: text[100];
        CompAdd2: Text[50];
        CompTel: Text[30];
        ItemDesc: text[100];
        Dash: Text;

        CurrencyText: code[10];
        ItemDim: Code[50];
        DimensionCode: code[50];
        IncoDest: text[60];
        CustomerCity: Text[30];
        customerState: Text[30];
        customerPost: code[20];
        CustomerName: Text[100];
        CustomerAddress: Text[100];
        customeraddress2: Text[100];
        "Total Excl. VAT (MYR)": Decimal;
        PackingDesc: code[40];
        ShipPeriod: DateTime;
        SQuantity: Integer;
        SalesLine: record "Sales Line";
        recCompInfor: record "Company Information";

        SpecDesc: code[100];
        SpecMax: Integer;
        specMin: Integer;
        SalesNo: code[20];
        UOM: code[20];
        Amount: Decimal;
        unitPrice: Decimal;

        Qty: Integer;
        PaymentTermName: code[100];
        ShipMethName: code[100];
        g_recCustomer: Record Customer;
        Contact: Record Contact;
        Customer: Record Customer;
        CustEmail: Text[100];
        CustFax: Text[30];
        g_txtCustName: Text[300];
        ContactName: Text[100];
        ContactTel: Text[30];
        ContactFax: Text[30];
        g_txtCustAddress: Text[300];
        g_txtCountry: Text[100];
        SalesTel: Text[30];
        g_recCountry: Record "Country/Region";
        g_txtPostCode: Text[100];
        g_recSalesPerson: Record "Salesperson/Purchaser";
        g_txtSalesPerson: Text[100];
        g_intLineNum: Integer;
        g_intDescCounter: Integer;
        g_txtDescArray: array[100] of Text[1024];
        g_txtDescription: Text[500];
        g_decTotalAmount: Decimal;
        g_recSalesLine: Record "Sales Line";
        g_txtPaymentTerm: Text[250];
        g_txtGeneralComment: Text[500];
        g_recSalesHeaderDetails: Record "Sales Header";
        g_txtArrTradeTerm: Text[150];
        g_DisplayItemNo2: Boolean;
        g_codItemNo: Code[30];
        TradeTermDesc: Text[300];
        g_txtPaymentTerm2: Text[250];
        g_recPaymentMethodCode: Record "Payment Method";
        "----Nicklaus@20141203": Integer;
        ComName: Text[50];
        ComAddress: Text[100];
        ComTelFax: Text[100];
        Email: Text[30];
        HomePage: Text[50];
        BankName: Text[50];
        BankAddress: Text[100];
        SwiftCode: Text[30];
        g_recCompany: Record "Company Information";
        ACNo: Text[100];
        g_recBankAcc: Record "Vendor Bank Account";
        comFax: Code[20];
        comTel: Code[20];
        g_ShowProformaInvoice: Boolean;
        g_txtheader: Text[50];
        ACNo2: Text[100];
}