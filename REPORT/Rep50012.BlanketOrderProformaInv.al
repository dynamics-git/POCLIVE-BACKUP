// TMY / ADARSH/ NEW REPORT FOR BLANKET ORDER PROFORMA INV / 27-7-25
report 50012 "Blanket Order Proforma Inv"
{
    Caption = 'Blanket Order Proforma Inv';
    DefaultLayout = RDLC;
    RDLCLayout = './src/RDLC/Blanket Order Proforma.rdlc';
    ApplicationArea = All;
    UsageCategory = ReportsAndAnalysis;

    dataset
    {
        dataitem("Company Information"; "Company Information")
        {
            column(Picture; Picture) { }
            dataitem("Sales Header"; "Sales Header")
            {
                DataItemTableView = sorting() where("Document Type" = filter('Blanket Order'));

                column(Document_Date; "Document Date")
                {

                }
                column(SelltoCustomerName; "Sell-to Customer Name")
                {

                }
                column(Start_Date; "Start Date")
                {

                }
                column(Sell_to_Customer_Name; "Sell-to Customer Name")
                {

                }
                column(Valid_To; "Valid To")
                {

                }
                column(CustAdd; CustAdd)
                {

                }
                column(CustAdd2; CustAdd2)
                {

                }
                column(CustCity; CustCity)
                {

                }
                column(CustPost; CustPost)
                {

                }
                // column(Document_Date; "Document Date")
                // {

                // }
                column(Proforma_Remark; "Proforma Remark")
                {

                }
                column(Incoterm_Destination; "Incoterm Destination")
                {

                }
                column(Incoterm_Year; "Incoterm Year")
                {

                }
                column("Incoterm_Code"; "Shipment Method Code")
                {

                }
                column(PmtDesc; PmtDesc)
                {

                }

                column(IncoDes; IncoDes)
                {

                }
                column(bankName; bankName)
                {

                }
                column(BankAdd; BankAdd)
                {

                }
                column(BankAdd2; BankAdd2)
                {

                }
                column(BankTel; BankTel)
                {

                }
                column(BankFax; BankFax)
                {

                }
                column(BankSwift; BankSwift)
                {

                }
                column(Name; CompName)
                {

                }
                column(compCity; compCity) { }
                column(compRegis; compRegis) { }
                column(compIndu; compIndu) { }
                column(CountryName; CountryName) { }
                column(compAdd2; compAdd2)
                {

                }
                column(CompAdd; CompAdd)
                {

                }
                column(CompTel; CompTel)
                {

                }
                column(compemail; compemail)
                {

                }
                column(CustTIN; CustTIN) { }
                column(CompFax; CompFax)
                {

                }
                column(CompPost; CompPost) { }
                column(Currency_Code; "Currency Code")
                {

                }
                column(SalesPersonName2; SalesPersonName2)
                {

                }
                column(LC; LC)
                {

                }
                column(DP; DP) { }
                column(Packing_Description; "Packing Description")
                {

                }

                column(CurrencyText; CurrencyText)
                {

                }
                column(bankNameNew; bankNameNew) { }
                column(BankAddNew; BankAddNew) { }
                column(BankAdd2New; BankAdd2New) { }
                column(BankTelNew; BankTelNew) { }
                column(BankFaxNew; BankFaxNew) { }
                column(BankSwiftNew; BankSwiftNew) { }
                column(BankEmailNew; BankEmailNew) { }
                column(bankAccNew; bankAccNew) { }
                column(bankBranchNew; bankBranchNew) { }
                column(BankAccNo; BankAccNo) { }
                column(bankbranch; bankbranch) { }
                column(compSwift; compSwift) { }
                column(compbranch; compbranch) { }
                column(compAccNo; compAccNo) { }
                column(compbank; compbank)
                {
                }

                // need new fileds in the report /TMY /ADARSH / 1/7/25
                column(CurrName2; CurrName2) { }
                column(GetLineAmountExclVAT; SaleslineAmount) { }
                column(GetLineAmountInclVAT; IncludingVat) { }

                column(NewGrandTotal; ExcludingVat) { }
                column(VAT__; SalesVat) { }
                // need new fileds in the report /TMY /ADARSH / 1/7/25
                column(NewHeading; NewHeading) { }
                column(PageLbl; PageLbl)
                {
                }

                // Change req new booleans required for report fileds visibility // tmy / adarsh / 28-7-25
                column(FOB_Boolean; "FOB Boolean")
                {
                }

                column(Total_Value_Boolean; "Total Value Boolean")
                {
                }

                column(HS_Code_Boolean; "HS Code Boolean")
                {
                }

                column(Payment_Alert_Boolean; "Payment Alert Boolean")
                {
                }

                column(Payment_Term_Boolean; "Payment Term Boolean")
                {
                }
                column(FREIGHT_Boolean_; "FREIGHT Boolean,")
                {

                }
                // Change req new booleans required for report fileds visibility // tmy / adarsh / 28-7-25

                dataitem("Sales Line"; "Sales Line")
                {
                    DataItemLink = "Document No." = field("No."), "Document Type" = field("Document Type");
                    column(Quantity; Quantity) { }
                    column(Document_No_; "Document No.") { }
                    column(Description; Description) { }
                    column(Unit_of_Measure_Code; "Unit of Measure Code") { }
                    column(Unit_Price; "Unit Price") { }
                    column(Line_Amount; "Line Amount") { }
                    column(Freight; Freight)
                    {

                    }
                    column(TotalAmountInclVAT; GetLineAmountInclVAT())
                    {
                    }
                    column(Tariff_No__HS_Code; "Tariff No./HS Code")
                    {

                    }
                    column(CurrCode; CurrCode) { }
                    column(LineSum; LineSum)
                    {

                    }

                }

                trigger OnAfterGetRecord()
                // begin
                var

                    Customer: Record Customer;
                    paymentTerms: Record "Payment Terms";
                    CompInfo: Record "Company Information";
                    PortLog: Record "Port_POC-Log_Shp";
                    BankAccount: Record "Bank Account";
                    SalesPerson: Record "Salesperson/Purchaser";
                    salesHeader: Record "Sales Header";
                    SingleInst: Codeunit "Single Instance";
                    SOrderNo: code[20];
                    salesorder: Record "Sales Header";
                    glSetup: Record "General Ledger Setup";
                    currency1: Record Currency;
                    Country: Record "Country/Region";
                    SalesLine: Record "Sales Line";
                    Currency: Record Currency;


                begin
                    NewHeading := 'Proforma Invoice';
                    SalesLine.Reset();
                    SalesLine.SetRange("Document No.", "No.");
                    SalesLine.SetRange("Document Type", "Document Type");
                    if SalesLine.FindFirst() then begin
                        SaleslineAmount := SalesLine.GetLineAmountExclVAT();
                        SalesVat := SalesLine."VAT %";
                        // new calculation / TMY/ADARS/ 01-7-25
                        if salesline."VAT %" = 0 then begin
                            IncludingVat := SalesLine."Line Amount";
                            ExcludingVat := salesline.GetLineAmountExclVAT();
                        end
                        else begin
                            IncludingVat := salesline."Line Amount" / salesline."VAT %";
                            ExcludingVat := salesline.GetLineAmountExclVAT() + IncludingVat;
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
                    if "Currency Code" = '' then begin
                        GLSetup.GET;
                        if glSetup.FindFirst() then
                            CurrencyText := glSetup."Local Currency Description";
                        CurrCode := 'MYR';
                    end;
                    if "Currency Code" <> '' then
                        currency1.reset();
                    currency1.SetRange(Code, "Currency Code");
                    if currency1.FindFirst() then begin
                        CurrencyText := currency1.Description;
                        CurrCode := currency1.Code;
                    end;

                    SOrderNo := SingleInst.Getvalue();
                    salesorder.Reset();
                    salesorder.SetRange("No.", SOrderNo);
                    if salesorder.FindFirst() then begin
                        if salesorder."Payment Terms Code" = 'LCS' then begin
                            "LC Received" := true;
                        end;
                    end;

                    if "LC Received" = true then
                        LC := "LC Received";
                    SalesPerson.Reset();
                    SalesPerson.SetRange(Code, "Salesperson Code");
                    if SalesPerson.FindFirst() then begin
                        SalesPersonName2 := SalesPerson.Name;
                    end;
                    CompInfo.get();
                    if CompInfo.FindFirst() then begin
                        CompName := CompInfo.Name;
                        CompAdd := CompInfo.Address;
                        compAdd2 := CompInfo."Address 2";
                        compCity := CompInfo.City;
                        compRegis := CompInfo."Registration No.";
                        compIndu := CompInfo."Industrial Classification";
                        CompTel := CompInfo."Phone No.";
                        CompFax := CompInfo."Fax No.";
                        compemail := CompInfo."E-Mail";
                        compSwift := CompInfo."SWIFT Code";
                        compAccNo := CompInfo."Bank Account No.";
                        compbranch := CompInfo."Bank Branch No.";
                        compbank := CompInfo."Bank Name";
                        CompPost := CompInfo."Post Code";
                        CustTIN := CompInfo."eMy Supplier TIN";
                        compemail := CompInfo."E-Mail";
                        // compphoto := CompInfo.Picture;
                        Country.Reset();
                        Country.SetRange(Code, CompInfo."Country/Region Code");
                        if Country.FindFirst() then
                            CountryName := Country.Name;
                    end;
                    Customer.Reset();
                    Customer.SetRange("No.", "Sell-to Customer No.");
                    if Customer.FindFirst() then begin
                        CustAdd := Customer.Address;
                        CustAdd2 := Customer."Address 2";
                        CustCity := Customer.City;
                        CustPost := customer."Post Code";
                    end;
                    paymentTerms.Reset();
                    paymentTerms.SetRange(Code, "Payment Terms Code");
                    if paymentTerms.FindFirst() then begin
                        PmtDesc := paymentTerms.Description;
                    end;
                    PortLog.Reset();
                    PortLog.SetRange(Code, "Incoterm Destination");
                    if PortLog.FindFirst() then begin
                        IncoDes := PortLog.Description;
                    end;


                    BankAccount.Reset();
                    BankAccount.SetRange("No.", "Company Bank Account Code");
                    if BankAccount.FindFirst() then begin
                        bankName := BankAccount.Name;
                        BankAdd := BankAccount.Address;
                        BankAdd2 := BankAccount."Address 2";
                        BankTel := BankAccount."Phone No.";
                        BankFax := BankAccount."Fax No.";
                        BankSwift := BankAccount."SWIFT Code";
                        bankbranch := BankAccount."Bank Branch No.";
                        BankAccNo := BankAccount."Bank Account No.";
                    end;
                    // end;

                    // TMY / ADARSH / 9-1-25 // for intermediary bank infor LC general

                    BankAccount.Reset();
                    BankAccount.SetRange("No.", "Intermediary Bank Acc. Code ");
                    if BankAccount.FindFirst() then begin
                        bankNameNew := BankAccount.Name;
                        BankAddNew := BankAccount.Address;
                        BankAdd2New := BankAccount."Address 2";
                        BankTelNew := BankAccount."Phone No.";
                        BankFaxNew := BankAccount."Fax No.";
                        BankSwiftNew := BankAccount."SWIFT Code";
                        BankEmailNew := BankAccount."E-Mail";
                        bankBranchNew := BankAccount."Bank Branch No.";
                        bankAccNew := BankAccount."Bank Account No.";
                    end;
                end;
                // end;

            }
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
                field(LC; LC)
                {
                    ApplicationArea = all;
                }
                field(DP; DP)
                {
                    ApplicationArea = all;
                }
                group("Custom Booleans")
                {
                    field("FOB Boolean"; "FOB Boolean")
                    {
                        ApplicationArea = all;
                    }
                    field("Total Value Boolean"; "Total Value Boolean")
                    {
                        ApplicationArea = all;
                    }

                    field("HS Code Boolean"; "HS Code Boolean")
                    {
                        ApplicationArea = all;
                    }

                    field("Payment Alert Boolean"; "Payment Alert Boolean")
                    {
                        ApplicationArea = all;
                    }

                    field("Payment Term Boolean"; "Payment Term Boolean")
                    {
                        ApplicationArea = all;
                        Caption = 'Payment Term Boolean Checking - TT Local';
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

                }
            }
        }
    }



    var
        "FOB Boolean", "Total Value Boolean",
        "HS Code Boolean", "Payment Alert Boolean",
         "Payment Term Boolean", "FREIGHT Boolean," : boolean;
        PageLbl: Label 'Page';

        CustTIN: code[14];
        NewHeading: Text;
        SalesVat: Decimal;
        SaleslineAmount: Decimal;
        CurrName2: code[10];
        ExcludingVat: Decimal;
        IncludingVat: Decimal;
        DP: Boolean;
        CompPost: code[20];
        CurrCode: code[10];
        compbank: Text[100];
        compbranch: Text[20];
        compAccNo: Text[30];
        compSwift: code[20];
        bankbranch: Text[20];
        BankAccNo: Text[30];
        bankBranchNew: Text[20];
        bankAccNew: Text[30];
        CountryName: Text[50];
        compIndu: Text[30];
        compRegis: Text[20];
        compCity: Text[30];
        BankEmailNew: Text[80];
        bankNameNew: text[100];
        BankAddNew: text[100];
        BankAdd2New: text[50];
        BankTelNew: text[30];
        BankFaxNew: text[30];
        BankSwiftNew: code[20];
        CurrencyText: text[100];
        LCEnables: Boolean;
        LC: Boolean;
        SalesPersonName2: Text[50];
        CompAdd: Text[100];
        compAdd2: Text[100];
        CompTel: Text[100];
        CompFax: Text[100];
        compemail: Text[100];
        bankName: text[100];
        BankAdd: Text[100];
        BankAdd2: Text[50];
        BankTel: Text[30];
        BankFax: Text[30];
        BankSwift: code[20];
        IncoDes: text[50];
        LineSum: Decimal;
        CompName: Text[100];
        PmtDesc: text[100];
        CustAdd: Text[100];
        CustAdd2: Text[50];
        CustCity: Text[30];

        CustPost: Code[20];
}