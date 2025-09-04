report 50802 "Sales Order Confirmation"
{

    DefaultLayout = RDLC;
    RDLCLayout = './src/RDLC/Order Confirmation.rdlc';
    Caption = 'Sales Order Confirmation';
    PreviewMode = PrintLayout;
    ApplicationArea = all;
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
            column(CountryName; CountryName) { }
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
            column(Picutre; "Company Information".Picture)
            {
            }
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
            // new fileds for E invoice 
            column(compemail; "E-Mail")
            {

            }
            column(CustTIN; "eMy Supplier TIN") { }
            // new fileds for E invoice 
            column(Industrial_Classification; "Industrial Classification") { }
            dataitem("Sales Header"; "Sales Header")
            {
                RequestFilterFields = "No.", "Document Type";
                column(g_txtCustName; g_txtCustName)
                {
                }
                column(No_; "No.")
                {

                }
                column(CurrName2; CurrName2) { }

                column(Sell_to_Address; "Sell-to Address") { }
                column(Sell_to_Address_2; "Sell-to Address 2") { }
                column(Sell_to_City; "Sell-to City") { }
                column(Sell_to_Post_Code; "Sell-to Post Code") { }
                column(External_Document_No_; "External Document No.")
                {

                }

                column(Order_Date; "Order Date")
                {

                }
                column(g_txtCustAddress; "Sell-to Customer Name")
                {
                }
                column(CustName; CustName)
                {

                }
                column(Sell_to_Phone_No_; "Sell-to Phone No.")
                { }
                column(g_txtPostCode; "Sell-to Post Code")
                {
                }
                column(g_txtCountry; g_txtCountry)
                {
                }
                column(DocumentNo; "No.")
                {
                }
                column(Date; "Document Date")
                {
                }
                column(OCNo; "No.")
                {
                }
                column(Customer_PO_Date; "Customer PO Date")
                {

                }
                column(CustOrdNo; "No.")
                {
                }
                column(ContactName; ContactName)
                { }
                column(ContactTel; ContactTel)
                { }
                column(ContactFax; ContactFax)
                { }
                column(ContactEmail; ContactEmail)
                {

                }
                column(CustOrderNo; "Sales Header"."Your Reference")
                { }
                column(Requested_Delivery_Date; "Requested Delivery Date")
                { }
                column(Packing_Description; "Sales Header"."Packing Description")
                { }
                // column(Shipment_Method_Code; "Shipment Method Code")
                // { }
                // added code
                column(ShipMethName; ShipMethName)
                {

                }
                // column(Payment_Terms_Code; "Payment Terms Code")
                // { }
                column(PaymentTermName; PaymentTermName)
                {

                }
                column(g_txtSalesPerson; g_txtSalesPerson)
                {
                }
                column(SalesTel; SalesTel)
                { }
                column(CustEmail; CustEmail)
                { }
                column(CustFax; CustFax)
                { }
                column(g_txtHeader; g_txtheader)
                {
                }
                column(CurrencyCode; "Sales Header"."Currency Code")
                {
                }
                column(g_decTotalAmount; g_decTotalAmount)
                {
                }
                column(g_txtArrTradeTerm; g_txtArrTradeTerm)
                {
                }
                column(TradeTermDesc; TradeTermDesc)
                {
                }
                column(g_txtPaymentTerm2; g_txtPaymentTerm2)
                {
                }
                column(g_txtPaymentTerm; g_txtPaymentTerm)
                {
                }
                column(Shipment; "Sales Header"."Port Of Loading")
                {
                }
                column(MarkingNo; MarkingNo)
                {

                }
                column(MarkingDetails; MarkingDetails)
                {

                }
                column(MarkingValue; MarkingValue)
                {

                }
                column(Agent_Name; "Agent Name")
                {

                }

                column(Tel; Tel)
                {

                }
                column(Fax; Fax)
                {

                }
                column(AgentEmail; Email)
                {

                }

                // column()
                column(Product_Grouping; "Product Grouping")
                {

                }
                column(Remark; Remark)
                {

                }
                column(Start_Date; "Start Date")
                {

                }
                column(Valid_To; "Valid To")
                {

                }
                column(Incoterm_Year; "Incoterm Year")
                {

                }
                column(IncotermDesc; IncotermDesc)
                {

                }
                column(Shipment_Method_Code; "Shipment Method Code")
                {

                }
                column(TotalNew; TotalNew)
                {

                }
                column(Sum_Line; "Sum Line")
                {

                }
                column(Terms___Conditions; "Terms & Conditions")
                {

                }
                column(CurrencyText; CurrencyText)
                {

                }
                column(Dash; Dash)
                {

                }
                // need new fileds in the report /TMY /ADARSH / 1/7/25
                column(GetLineAmountExclVAT; SaleslineAmount) { }
                column(GetLineAmountInclVAT; IncludingVat) { }

                column(NewGrandTotal; ExcludingVat) { }
                column(VAT__; SalesVat) { }
                // need new fileds in the report /TMY /ADARSH / 1/7/25
                column(ShowSST; ShowSST) { }

                column(SST; SST) { }
                // dataitem("Marking Line_POC-Sales"; "Marking Line_POC-Sales")
                dataitem("POC Marking Line"; "POC Marking Line") // tmy // Adarsh / 4-3-25//data need to flow from new table 
                {
                    // DataItemLinkReference = "Sales Header";
                    DataItemLink = "No." = FIELD("No.");
                    DataItemTableView = sorting() where("QC Marking" = filter(<> true));
                    RequestFilterFields = "Marking No.";
                    column(Marking_No_; "Marking No.")
                    { }
                    column(Detail; Detail)
                    { }
                    column(Detail_Value; Value)
                    { }
                }
                dataitem(GeneralComment; "Integer")
                {
                    DataItemTableView = SORTING(Number);
                    column(Number_Comment; Number)
                    {
                    }
                    column(g_txtDescArray_Comment; g_txtDescArray[Number])
                    {
                    }
                    column(NewSum; NewSum)
                    {

                    }

                    trigger OnPreDataItem();
                    begin
                        l_fncUpdateDescArray(g_txtGeneralComment, 1024);
                        SETRANGE(Number, 1, g_intDescCounter + 1);
                    end;
                }

                dataitem("Sales Line"; "Sales Line")
                {
                    DataItemLinkReference = "Sales Header";
                    DataItemLink = "Document No." = FIELD("No."), "Document Type" = field("Document Type");
                    RequestFilterFields = "Document No.", "Document Type";
                    // DataItemTableView = SORTING("Document Type", "Document No.", "Line No.") WHERE("Document Type" = FILTER(Order));
                    column(LineNo; "Sales Line"."Line No.")
                    {
                    }
                    column(g_intLineNum; g_intLineNum)
                    {
                    }
                    column(g_codItemNo; g_codItemNo)
                    {
                    }
                    column(Description; Description)
                    {
                    }
                    column(Quantity; Quantity)
                    {
                    }
                    column(UnitofMeasureCode; "Unit of Measure Code")
                    {
                    }
                    column(UnitPrice; FORMAT("Unit Price"))
                    {
                    }
                    column(Total; "Line Amount")
                    {
                    }
                    column(item_No_; "No.")
                    {

                    }
                    column(ItemDescription; ItemDescription)
                    {

                    }
                    column(ItemDescription2; ItemDescription2)
                    {

                    }
                    column(Item_Reference_No_; "Item Reference No.")
                    {

                    }

                    column(Custref; Custref)
                    {

                    }
                    column(LineSum; LineSum)
                    {

                    }



                    dataitem("Specification Line"; "Specification Line")
                    {
                        DataItemLink = "Spec ID" = FIELD("Spec ID");
                        // DataItemLinkReference = "Sales Line";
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
                        column(newmin; newmin) { }
                        trigger OnAfterGetRecord()
                        begin
                            // tmy adarsh / 5-3-25// new Spec line validation
                            NewMin := false;
                            if ("Normal Value (Char)" <> '') AND ("Min. Value (Num)" = 0) then
                                NewMin := true;
                            if ("Normal Value (Char)" = '') then
                                NewMin := false;
                            // tmy adarsh / 5-3-25// new Spec line validation
                        end;
                    }
                    dataitem("Integer"; "Integer")
                    {
                        DataItemTableView = SORTING(Number);
                        column(IntegerNumber; Number)
                        {
                        }
                        column(g_txtDescArray; g_txtDescArray[Number])
                        {
                        }
                        column(g_txtDescription; g_txtDescription)
                        {
                        }
                        column(GrandTotal; GrandTotal) { }




                        trigger OnPreDataItem();
                        begin
                            l_fncUpdateDescArray(g_txtDescription, 1024);
                            SETRANGE(Number, 1, 3 + 1);
                        end;
                    }

                    trigger OnAfterGetRecord();
                    var
                        ShipmentMethod: record "Shipment Method";
                        paymentTerms: Record "Payment Terms";
                        Items: Record Item;
                        salesLine: Record "Sales Line";
                        ItemRef: Record "Item Reference";
                        SalesHeader: Record "Sales Header";
                    begin


                        TotalNew := "Line Amount";
                        LineSum += "Line Amount";

                        CLEAR(g_txtDescription);
                        g_intLineNum := g_intLineNum + 1;
                        g_txtDescription := "Description 2";

                        ItemRef.Reset();
                        ItemRef.SetRange("Reference No.", "Item Reference No.");
                        if ItemRef.FindFirst() then begin
                            Custref := ItemRef.Description;
                        end;

                        //TMY Adarsh 16-06-2024
                        Items.Reset();
                        Items.SetRange("No.", "No.");
                        if items.FindFirst() then begin
                            ItemDescription := Items.Description;
                            ItemDescription2 := Items."Description 2";
                        end;



                    end;

                    trigger OnPreDataItem();
                    begin
                        CLEAR(g_intLineNum);
                    end;



                }


                dataitem("Sales Comment Line"; "Sales Comment Line")
                {
                    DataItemLinkReference = "Sales Header";
                    DataItemLink = "Document Type" = FIELD("Document Type"), "No." = FIELD("No.");
                    DataItemTableView = SORTING("Document Type", "No.", "Line No.");
                    column(SalesComments; Comment)
                    {
                    }
                }



                trigger OnAfterGetRecord();
                var
                    ShipmentMethod: record "Shipment Method";
                    paymentTerms: Record "Payment Terms";
                    MarkingLines: Record "Marking Line_POC-Sales";
                    portLog: Record "Port_POC-Log_Shp";
                    GLSetup: Record "General Ledger Setup";
                    port: Record "Port_POC-Log_Shp";
                    currency: Record Currency;
                    SalesLine: Record "Sales Line";
                    VatPosting: Record "VAT Business Posting Group";

                begin
                    SalesLine.Reset();
                    SalesLine.SetRange("Document No.", "No.");
                    SalesLine.SetRange("Document Type", "Document Type");
                    if SalesLine.FindFirst() then begin
                        SaleslineAmount := SalesLine.GetLineAmountExclVAT();
                        SalesVat := SalesLine."VAT %";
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
                    currency.reset();
                    currency.SetRange(Code, "Currency Code");
                    if currency.FindFirst() then begin
                        // CurrName := currency.Description;
                        CurrName2 := currency.Code;
                    end;
                    if not currency.FindFirst() then
                        CurrName2 := 'MYR';
                    Port.Reset();
                    Port.SetRange(Code, "Incoterm Destination");
                    if not port.FindFirst() then
                        Error('Port %1 Does not exsits', "Incoterm Destination");
                    Dash := '-';

                    if "Currency Code" = '' then begin
                        GLSetup.GET;
                        GLSetup.TESTFIELD("LCY Code");
                        // TotalText := STRSUBSTNO(Text001, GLSetup."LCY Code");
                        CurrencyText := GLSetup."LCY Code";
                    end else begin
                        // TotalText := STRSUBSTNO(Text001, "Currency Code");
                        CurrencyText := "Currency Code"
                    end;
                    if ShipmentMethod.Get("Sales Header"."Shipment Method Code") then begin
                        ShipMethName := ShipmentMethod.Description;
                    end;
                    PortLog.Reset();
                    PortLog.SetRange(Code, "Incoterm Destination");
                    if PortLog.FindFirst() then begin
                        IncotermDesc := PortLog.Description;
                    end;
                    if paymentTerms.get("Sales Header"."Payment Terms Code") then begin
                        PaymentTermName := paymentTerms.Description;
                    end;
                    CLEAR(g_txtCustName);
                    CLEAR(g_txtCustAddress);
                    CLEAR(g_txtPostCode);
                    CLEAR(g_txtCountry);
                    g_recCountry.RESET;
                    g_recCustomer.RESET;
                    g_recCustomer.SETFILTER("No.", "Sell-to Customer No.");
                    if g_recCustomer.FIND('-') then begin
                        g_txtCustName := g_recCustomer."Name";
                        g_txtCustAddress := g_recCustomer."Address";
                        CustName := g_recCustomer.Name;

                        if g_recCustomer."Post Code" <> '' then begin
                            g_txtPostCode := g_recCustomer."Post Code" + ' ' + g_recCustomer.City;
                        end else
                            g_txtPostCode := g_recCustomer.City;

                        g_recCountry.SETFILTER(Code, g_recCustomer."Country/Region Code");
                        if g_recCountry.FIND('-') then begin
                            g_txtCountry := g_recCountry.Name;
                        end;
                    end;

                    g_recSalesPerson.RESET;
                    g_recSalesPerson.SETFILTER(Code, "Salesperson Code");
                    if g_recSalesPerson.FIND('-') then begin
                        g_txtSalesPerson := g_recSalesPerson."Name";
                        SalesTel := g_recSalesPerson."Phone No.";
                    end;

                    GrandTotal := 0;
                    "Sales Line".Reset();
                    "Sales Line".SetRange("Document No.", "No.");
                    "Sales Line".SetRange("Document Type", "Document Type"::"Blanket Order");
                    IF "Sales Line".FindSet() then
                        repeat
                            GrandTotal := GrandTotal + ("Sales Line"."Unit Price" * "Sales Line".Quantity);
                        until "Sales Line".next() = 0;


                    Contact.Reset();
                    Contact.SetRange("No.", "Sales Header"."Sell-to Contact No.");
                    if Contact.FindFirst() then begin
                        ContactName := Contact.Name;
                        ContactTel := Contact."Phone No.";
                        ContactFax := Contact."Fax No.";
                        ContactEmail := Contact."E-Mail";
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

                    MarkingLines.Reset();
                    MarkingLines.SetRange("Marking No.", "Marking No.");
                    if MarkingLines.FindFirst() then begin
                        MarkingNo := MarkingLines."Marking No.";
                        MarkingDetails := MarkingLines.Detail;
                        MarkingValue := MarkingLines."Detail Value";
                    end;

                end;

            }
            // tmy adarsh 25-3-25
            trigger OnAfterGetRecord()
            var
                CountryRegion: Record "Country/Region";
            begin
                CountryRegion.Reset();
                CountryRegion.SetRange(Code, "Country/Region Code");
                if CountryRegion.FindFirst() then
                    CountryName := CountryRegion.Name;
            end;
            // tmy adarsh 25-3-25





        }



    }


    requestpage
    {

        layout
        {
            area(content)
            {
                field("Proforma Invoice"; g_ShowProformaInvoice)
                {
                    ApplicationArea = all;
                }
            }
        }

        actions
        {

        }
    }


    labels
    {
    }
    // trigger OnPostReport()
    // begin

    // end;


    var
        ShowSST: Boolean;
        SST: Decimal;
        compemail: text[80];
        CustTIN: code[14];
        SalesVat: Decimal;
        SaleslineAmount: Decimal;
        CurrName2: code[10];
        ExcludingVat: Decimal;
        IncludingVat: Decimal;
        newmin: Boolean;
        CountryName: Text[50];
        Dash: text;
        CurrencyText: Code[10];
        CustName: text[100];
        TotalNew: Decimal;
        NewSum: decimal;
        IncotermDesc: Text[100];
        ContactEmail: text[80];
        Custref: text[100];
        LineSum: Decimal;
        ItemDescription: code[100];
        ItemDescription2: code[100];
        MarkingNo: code[100];
        MarkingDetails: code[50];
        MarkingValue: code[20];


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

        GrandTotal: Decimal;

    procedure l_fncUpdateDescArray(var p_txtDescription: Text[1024]; p_intLineMaxLength: Integer);
    var
        l_tempchar: Text[1];
        l_intCharCounter: Integer;
        l_intCharCounter2: Integer;
        l_booNextLine: Boolean;
        l_booEOF: Boolean;
        char92: Char;
        char32: Char;
        char0: Char;
        char13: Char;
        char10: Char;
    begin

        char92 := 92;
        char32 := 32;
        char13 := 13;
        char10 := 10;
        char0 := 0;
        l_intCharCounter := 1;
        g_intDescCounter := 1;
        CLEAR(l_booNextLine);
        CLEAR(l_booEOF);
        CLEAR(g_txtDescArray);

        // Update Description Array
        repeat
            l_intCharCounter2 := 1;
            l_booNextLine := false;

            repeat
                l_tempchar := COPYSTR(p_txtDescription, l_intCharCounter, 1); // Read one character from the current description

                if l_tempchar <> '' then begin   // Continue if not End of String
                    if (l_intCharCounter2 < p_intLineMaxLength) then begin
                        if l_tempchar <> '\' then begin  // Continue if character <> '\'
                            g_txtDescArray[g_intDescCounter] += COPYSTR(p_txtDescription, l_intCharCounter, 1);
                            l_intCharCounter += 1;
                            l_intCharCounter2 += 1;
                        end
                        else
                            if l_tempchar = '\' then begin  // Continue if character = '\'
                                g_txtDescArray[g_intDescCounter] += FORMAT(char13) + FORMAT(char10);
                                l_intCharCounter += 1;

                            end;
                    end

                end
                else
                    if l_tempchar = '' then begin //Run if End of string
                        l_booNextLine := true;
                        l_booEOF := true;
                    end;
            until l_booNextLine;
            if not l_booEOF then
                g_intDescCounter += 1;
        until l_booEOF;

        if p_txtDescription = '' then
            CLEAR(g_intDescCounter);
        // Bob

    end;


}

