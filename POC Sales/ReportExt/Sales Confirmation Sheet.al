report 50801 "Sales Confirmation Sheet"
{
    Caption = 'Sales Confirmation Sheet';
    DefaultLayout = RDLC;
    RDLCLayout = './src/RDLC/Sales Confirmation Sheet.rdlc';
    ApplicationArea = All;
    UsageCategory = ReportsAndAnalysis;

    dataset
    {
        dataitem("Company Information"; "Company Information")
        {
            DataItemTableView = SORTING("Primary Key");

            column(Name; Name)
            {
            }
            column(Picture; Picture)
            {
            }

            dataitem("Sales Header"; "Sales Header")
            {
                RequestFilterFields = "No.", "Document Type";
                column(No; "No.")
                {

                }

                // TMY // ADARSH // 02-12-24 // BUG 392
                column(Sell_to_Contact; "Sell-to Contact")
                {

                }
                column(Valid_To; "Valid To")
                {

                }

                // TMY // ADARSH // 02-12-24 // BUG 392

                column(Sell_to_Customer_Name; "Sell-to Customer Name")
                { }
                column(Document_Date; "Document Date")
                { }
                column(Sell_to_Address; "Sell-to Address")
                { }
                column(Sell_to_Address_2; "Sell-to Address 2")
                { }
                column(Sell_to_City; "Sell-to City")
                { }
                column(Sell_to_County; "Sell-to County")
                { }
                column(Requested_Delivery_Date; "Start Date") //FORMAT("Start Date", 0, '<Month Text>')
                { }
                column(NewDate; FORMAT("Start Date", 0, '<Month Text>/<Year4>'))
                {
                }
                // column(Requested_Delivery_Date; "Requested Delivery Date")
                // { }
                column(Promised_Delivery_Date; "Promised Delivery Date")
                {

                }
                column(CustOrderNo; "Sales Header"."Your Reference")
                { }
                column(Packing_Description; "Sales Header"."Packing Description")
                { }
                column(CreatedBy; UserName)
                { }
                // column(Payment_Terms_Code; "Payment Terms Code")
                // { }
                // addded code
                column(paymentternName; paymentternName)
                {

                }
                column(Shipment_Method_Code; "Shipment Method Code")
                { }
                column(Work_Description; WorkDescText)
                { }
                column(ContactName; ContactName)
                { }
                column(Salesperson_Code; "Salesperson Code")
                {

                }
                // added code
                column(salespersonName; salespersonName)
                {

                }
                column(CustNo; CustNo)
                {

                }
                column(PhoneNo; PhoneNo)
                { }
                column(Freight; Freight)
                { }
                column(Commision; Commision)
                { }
                column(Insurance; Insurance)
                { }
                // column(forex; "Sales Header"."Currency Factor")
                // { }
                column(Contribution_Margin__CM_; "Contribution Margin (CM)")
                {

                }
                column(CPKO; CPKO)
                {

                }
                column(CPO; CPO)
                {

                }
                column(RPS; RPS)
                {

                }
                column(Other; Other)
                {

                }
                column(Others; Others) { }
                column(Forex; Forex)
                {

                }
                column(IncotermDesc; IncotermDesc)
                {

                }
                // column(Currency_Code; "Currency Code")
                // {

                // }
                column(CurrencyText; CurrencyText)
                {

                }


                column(External_Document_No_; "External Document No.")
                {

                }
                column(Assigned_User_ID; "Assigned User ID")
                {

                }

                column(doneBy; doneBy)
                {

                }
                column(Start_Date; "Start Date")
                {

                }


                column(Remark; Remark)
                {

                }
                column(Interest; Interest)
                {

                }
                column(Sell_to_Post_Code; "Sell-to Post Code")
                {

                }
                column(CountryName; CountryName)
                {

                }
                column(GetLineAmountExclVAT; SaleslineAmount) { }
                column(VAT__; SalesVat) { }
                column(GetLineAmountInclVAT; IncludingVat) { }
                // column(NewGrandTotal; ExcludingVat) { }
                column(SST; SST) { }
                column(ShowSST; ShowSST) { }

                dataitem("Sales Line"; "Sales Line")
                {
                    DataItemLink = "Document No." = FIELD("No."), "Document Type" = field("Document Type");
                    DataItemLinkReference = "Sales Header";
                    RequestFilterFields = "Document No.", "Document Type";
                    // DataItemTableView = SORTING("Document Type", "Document No.", "Line No.") WHERE("Document Type" = FILTER(Order));

                    column(Description_salesline; "Sales Line".Description)
                    {
                    }
                    column(UnitofMeasureCode; "Unit of Measure Code")
                    {
                    }
                    column(Quantity; Quantity)
                    {
                    }
                    column(UnitPrice; "Unit Price")
                    {
                    }
                    column(UnitPriceQuantity; "Line Amount")
                    {
                    }
                    column(LineDiscountAmount; "Line Discount Amount")
                    {
                    }
                    column(Amount; CheckSST())
                    { }

                    // column(GetLineAmountExclVAT; "Unit Price") { }
                    column(Posting_Group; "Posting Group")
                    { }

                }
                trigger OnAfterGetRecord()
                var
                    Contact: Record Contact;
                    User: Record User;
                    salesPErson: Record "Salesperson/Purchaser";
                    paymentTerms: Record "Payment Terms";
                    SalesLine: Record "Sales Line";
                    Customer: Record Customer;
                    Shipmenytmethod: Record "Shipment Method";
                    PortLog: Record "Port_POC-Log_Shp";
                    glSetup: Record "General Ledger Setup";
                    Country: Record "Country/Region";
                    Port: Record "Port_POC-Log_Shp";
                    VatPosting: Record "VAT Business Posting Group";

                begin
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
                    SalesLine.SetRange("Document Type", "Document Type");
                    if SalesLine.FindFirst() then begin
                        SaleslineAmount := SalesLine."Unit Price";
                        SalesVat := SalesLine."VAT %";
                        // new calculation / TMY/ADARS/ 01-7-25
                        if salesline."VAT %" = 0 then begin
                            IncludingVat := salesline."Unit Price";
                            ExcludingVat := salesline."Unit Price";
                        end
                        else begin
                            // IncludingVat := salesline."Unit Price" * SalesLine."VAT %" / salesline."VAT %";
                            ExcludingVat := salesline."Unit Price";
                            SST := ExcludingVat * SalesLine."VAT %" / 100;
                            IncludingVat := ExcludingVat + SST;
                        end;
                        // new calculation / TMY/ADARS/ 01-7-25
                    end;
                    Port.Reset();
                    Port.SetRange(Code, "Incoterm Destination");
                    if not port.FindFirst() then
                        Error('Port %1 Does not exsits', "Incoterm Destination");
                    Country.Reset();
                    Country.SetRange(Code, "Sell-to Country/Region Code");
                    if Country.FindFirst() then begin
                        CountryName := Country.Name;
                    end;
                    if "Currency Code" = '' then begin
                        GLSetup.GET;
                        GLSetup.TESTFIELD("LCY Code");
                        // TotalText := STRSUBSTNO(Text001, GLSetup."LCY Code");
                        CurrencyText := GLSetup."LCY Code";
                    end else begin
                        // TotalText := STRSUBSTNO(Text001, "Currency Code");
                        CurrencyText := "Currency Code"
                    end;
                    PortLog.Reset();
                    PortLog.SetRange(code, "Incoterm Destination");
                    if PortLog.FindFirst() then begin
                        IncotermDesc := PortLog.Description;
                    end;
                    Customer.Reset();
                    Customer.SetRange("No.", "Sell-to Customer No.");
                    if Customer.FindFirst() then begin
                        Contact.Reset();
                        Contact.SetRange("No.", Customer."Primary Contact No.");
                        if Contact.FindFirst() then
                            salespersonName := Contact.Name;
                        CustNo := Customer."Phone No.";

                    end;

                    Shipmenytmethod.Reset();
                    Shipmenytmethod.SetRange(Code, "Shipment Method Code");
                    if Shipmenytmethod.Find() then begin
                        incoDest := Shipmenytmethod.Description;
                    end;
                    // if salesPErson.Get("Salesperson Code") then begin
                    // end;
                    salesPErson.Reset();
                    salesPErson.SetRange(Code, "Salesperson Code");
                    if salesPErson.FindFirst() then begin
                        if "Salesperson Code" <> '' then
                            DoneBy := salesPErson.Name + '/' + "Assigned User ID"
                        else
                            DoneBy := "Assigned User ID";
                    end;
                    if paymentTerms.Get("Payment Terms Code") then begin
                        paymentternName := paymentTerms.Description;
                    end;

                    CalcFields("Work Description");
                    "Sales Header"."Work Description".CreateInStream(WorkDescStream, TextEncoding::UTF8);
                    WorkDescStream.ReadText(WorkDescText);
                    Contact.Reset();
                    Contact.SetRange("No.", "Sales Header"."Sell-to Contact No.");
                    if Contact.FindFirst() then begin
                        ContactName := Contact.Name;
                        PhoneNo := Contact."Phone No.";
                    end;

                    // if User.Get("Sales Header"."Assigned User ID") then begin
                    UserName := "Sales Header"."Assigned User ID";
                end;
            }


        }
    }
    local procedure CheckSST(): Decimal
    begin
        IF "Sales Line"."VAT %" = 0 THEN
            exit("Sales Line"."Unit Price")
        else
            exit("Sales Line"."Unit Price" / "Sales Line"."VAT %" + "Sales Line"."Unit Price")
    end;

    var
        SST: Decimal;
        ShowSST: Boolean;
        ExcludingVat: Decimal;
        IncludingVat: Decimal;
        SalesVat: Decimal;
        SaleslineAmount: Decimal;

        CountryName: text[50];
        CurrencyText: code[10];
        IncotermDesc: text[50];
        incoDest: text[100];
        CustNo: text[30];
        ContactName: Text[100];
        PhoneNo: Text[30];
        WorkDescText: Text[100];
        UserName: Text[100];
        WorkDescStream: InStream;
        salespersonName: text[50];

        // cpko: Integer;
        // cpo: Integer;
        // others2: Integer;
        // rps: Integer;
        paymentternName: code[100];


        DoneBy: Text;


}
