report 50032 "Call Off Report"
{
    Caption = 'Sales Order Call Off';
    DefaultLayout = RDLC;
    RDLCLayout = './src/RDLC/CallOff Report.rdlc';
    ApplicationArea = all;
    //PreviewMode = PrintLayout;
    // ApplicationArea = All;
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
            column(Post_Code; "Post Code")
            {

            }

            dataitem("SalesCall-offHdr_POC-Log_Shp"; "SalesCall-offHdr_POC-Log_Shp")
            {
                RequestFilterFields = "Sales Order No.";
                column(No; "Sales Order No.")
                {
                }
                column(Sales_Line_No_; "Sales Line No.") { }
                column(Call_off_ID; "Call-off ID") { }
                column(g_txtCustTel; g_txtCustTel)
                {
                }
                // column(SelltoContact; "Sell-to Contact")
                // {x11
                // }
                column(g_txtCustAddress; g_txtCustAddress)
                {
                }
                column(g_txtCustFax; g_txtCustFax)
                {
                }
                column(g_txtCustEmail; g_txtCustEmail)
                {
                }
                column(g_txtCustName; g_txtCustName)
                {
                }
                column(Sell_to_Customer_No_; "Sell-to Customer No.")
                { }
                column(Sell_to_Customer_Name; "Customer Name")
                { }
                column(Sell_to_Address; "Ship To")
                { }
                column(Sell_to_Address_2; "Address 2")
                { }
                column(Sell_to_City; City)
                { }
                column(Sell_to_County; "Sell-to Country/Region Code")
                { }
                column(CountryName; CountryName)
                {

                }
                column(CustOrderNo; "Customer PO")
                {
                }
                column(CompanyInformationEMail; "Company Information"."E-Mail")
                {
                }
                column(CompanyInformationFaxNo; "Company Information"."Fax No.")
                {
                }
                column(CompanyInformationPhoneNo; "Company Information"."Phone No.")
                {
                }
                column(ShiptoName; "Ship to Party")
                {
                }
                column(DocumentDate; "Call-off Date") // need to flow in calloff 07-04-25
                {
                }
                // column(Blanket_Order_No_; "Blanket Order No.")
                // {
                // } // blocked code
                column(Customer_PO_Date; "Call-off Date")
                {
                }
                column(Customer_PO_; "Sales Order No.")
                {
                }
                column(Requested_Delivery_Date; "Cust Requested Delivery Date")
                {
                }
                column(Packing_Description; "Packing Description")
                {
                }
                column(Shipment_Method_Code; "Shipment Method Code")
                {
                }
                // added code 
                column(ShipMethName; ShipMethName)
                {

                }
                column(IncotermDesc; IncotermDesc)
                {

                }
                // column(ShiptoContat; "Ship-to Contact")  // need to flow in calloff 07-04-25
                // {
                // }
                column(Kosher_Quality; "Kosher Quality")
                { } // need to flow in calloff 07-04-25
                column(g_txtShipToAddress; g_txtShipToAddress)
                {
                }
                column(g_txtShipToTel; g_txtShipToTel)
                {
                }
                column(g_txtPaymentMethod; g_txtPaymentMethod)
                {
                }
                column(Tradeterm; g_txtDimension)
                {
                }
                column(g_txtDimension; g_txtDimension)
                {
                }
                column(g_boolhasDiscount; g_boolhasDiscount)
                {
                }
                // column(Payment_Terms_Code; "Payment Terms Code")
                // { }
                // added code

                column(paytermcode; paytermcode)
                {

                }
                column(Marking_No_2; "Marking No.")
                {

                }
                column(Other_Comments_No; "Other Comments No.") { }
                column(RSPO_Certification_No_; "RSPO Certification No.")
                {

                }
                column(RSPO_Expiry_Date; "RSPO Expiry Date")
                {

                }
                column(RspBool; RspBool)
                {

                }
                column(Dash; Dash)
                {

                }
                column(Sell_to_Post_Code; Postcode)
                {

                }
                column(RSPO_MB; RSPOMBcap)
                {

                }
                column(RSPO_SG; RSPOSGcap)
                {

                }
                column(LineNo;
                "Sales Line No.")
                {
                }
                column(No_; "Sales Order No.")
                {

                }

                column(g_intNumber; g_intNumber)
                {
                }
                column(No_salesline; "Item No. ")
                {
                }
                column(UnitofMeasureCode; "Unit of Measure Code")
                {
                }
                // TMY ADARSH // 19-01-25 taking value from call off instead of Sales line
                column(Quantity; Quantity)
                {
                }
                // TMY ADARSH // 19-01-25

                // column(UnitPrice; "Unit Price")
                // {
                // }
                // column(UnitPriceQuantity; "Line Amount")
                // {
                // }
                // column(LineDiscountAmount; "Line Discount Amount")
                // {
                // }
                column(unitCode; unitCode)
                {
                }
                column(Description_SL; Description)
                {

                }
                column(Description; Desc)
                {
                }
                column(Description2; Desc2)
                {
                }
                column(Item_Reference_No_; "Combine Refer No.") //need to flow
                {
                }
                column(g_decTotalAmount; g_decTotalAmount)
                {
                }
                column(g_fncAmountToText1; g_decTotalAmount)//ATPL
                {//ATPL
                }//ATPL
                column(SalesHeadeETD; "Sales Order No.")
                {
                }
                // column(SalesHeaderCurrencyCode; "Sales Header"."Currency Code")
                // {
                // } need tpo flow to call off

                column(Blanket_Order_No_; "Contract/Blanket Order No.")
                {
                } // added code

                column(ItemRefDesc; ItemRefDesc)
                {

                }
                column(Spec_ID2; "Specification ID")
                {

                }
                dataitem("POC Other Comments Table"; "POC Other Comments Table") // added new other comments table
                {
                    DataItemLink = "No." = FIELD("Sales Order No.");
                    column(DetailComment; Detail)
                    { }
                }
                dataitem("POC Marking Line"; "POC Marking Line") // tmy // Adarsh / 4-3-25//data need to flow from new table 
                {
                    DataItemLink = "No." = FIELD("Sales Order No.");
                    column(Marking_No_; "Marking No.")
                    { }
                    column(Detail; Detail)
                    { }
                    column(Detail_Value; Value)
                    { }

                }


                dataitem("Specification Line"; "Specification Line")
                {
                    DataItemLink = "Spec ID" = FIELD("Specification ID");
                    DataItemTableView = sorting("Spec ID") where("Character Type" = filter(= 'Standard' | 'Heading'));

                    column(Spec_ID;
                    "Spec ID")
                    {

                    }
                    column(Character_Type; "Character Type") { }
                    column(Character_Code; "Character Code")
                    { }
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
                    trigger OnAfterGetRecord()
                    var
                        blank: Boolean;
                    begin
                        NewMin := false;
                        if ("Normal Value (Char)" <> '') AND ("Min. Value (Num)" = 0) then
                            NewMin := true;
                        if ("Normal Value (Char)" = '') then
                            NewMin := false;
                    end;
                }

                trigger OnAfterGetRecord();
                var
                    shpmethodCode: Record "Shipment Method";
                    payMethCode: Record "Payment Terms";
                    PortLog: Record "Port_POC-Log_Shp";
                    ItemRef: Record "Item Reference";
                    CallOff: Record "SalesCall-offHdr_POC-Log_Shp";
                    SpecificationHeader: Record "Specification Header";
                    SpecificationLine: Record "Specification Line";
                    // PortLog: Record "Port_POC-Log_Shp";
                    salesheader: Record "Sales Header";
                    country: Record "Country/Region";
                begin
                    if RSPO = true then
                        RspBool := True;
                    if "RSPO MB" = true then
                        RSPOMBcap := 'RSPO (MB GRADE)';
                    if "RSPO SG" = True then
                        RSPOSGCap := 'RSPO (SG GRADE)';

                    country.Reset();
                    country.SetRange(Code, "Sell-to Country/Region Code");
                    if country.FindFirst() then
                        CountryName := country.Name;

                    SpecificationHeader.Reset();
                    SpecificationHeader.SetRange("Spec ID", "Specification ID");
                    if SpecificationHeader.FindFirst() then begin
                        SpecificationLine.Reset();
                        SpecificationLine.SetCurrentKey("Spec ID");
                        SpecificationLine.SetRange("Spec ID", SpecificationHeader."Spec ID");
                        if SpecificationLine.FindSet() then;
                    end;

                    PortLog.Reset();
                    PortLog.SetRange(Code, "Incoterm Destination");
                    if PortLog.FindFirst() then begin
                        IncotermDesc := PortLog.Description;
                    end;


                    if Item.Get("Item No. ") then begin
                        Desc := Item.Description;
                        Desc2 := Item."Description 2";
                    end;

                    ItemRef.Reset();
                    ItemRef.SetRange("Item No.", "Item No. ");
                    if ItemRef.FindFirst() then begin
                        ItemRefDesc := ItemRef.Description;
                    end;
                    Dash := '-';

                    if shpmethodCode.Get("Shipment Method Code") then begin
                        ShipMethName := shpmethodCode.Description;
                    end;

                    if payMethCode.Get("Payment Terms") then begin
                        paytermcode := payMethCode.Description;
                    end;

                    CLEAR(unitCode);
                    g_recUnitofMeasure.RESET;
                    if "Unit of Measure Code" <> '' then begin
                        g_recUnitofMeasure.SETFILTER(Code, "Unit of Measure Code");
                        if g_recUnitofMeasure.FIND('-') then begin
                            unitCode := g_recUnitofMeasure.Description;
                        end;
                    end;

                    CLEAR(g_txtDescription);
                    g_txtDescription := "Description 2" + "Description 2" + '\' + ' ';

                    g_intNumber := g_intNumber + 1;
                end;


                // dataitem("Other Comment Line_POC-Sales "; "Other Comment Line_POC-Sales ")


            }


            trigger OnAfterGetRecord();
            begin



                CLEAR(g_txtCompanyPhone);
                CLEAR(g_txtCompanyFax);
                CLEAR(g_website);
                if "Phone No." <> '' then begin
                    g_txtCompanyPhone := 'Tel: ' + "Phone No.";
                end;

                if "Fax No." <> '' then begin
                    g_txtCompanyFax := 'Fax: ' + "Fax No.";
                end;
                if "Home Page" <> '' then begin
                    g_website := "Home Page";
                end;
            end;
        }
    }

    requestpage
    {

        layout
        {
            area(content)
            {
                field("Custom Tel No.:"; CustomTel)
                {
                    ApplicationArea = All;
                }
                field("Custom Fax No.:"; CustomFax)
                {
                    ApplicationArea = All;
                }
                field("Custom Email:"; CustomEmail)
                {
                    ApplicationArea = All;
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

    var
        NewOriginal: Decimal;
        newQty: Decimal;
        NewMin: Boolean;
        CallOffQty: Decimal;
        RSPOMBcap: Text;
        RSPOSGcap: Text;
        ItemRefDesc: Text[100];
        Dash: Text;
        CountryName: Text[50];
        RspBool: Boolean;
        IncotermDesc: text[50];
        paytermcode: code[200];
        ShipMethName: code[200];
        SalesLine: Record "Sales Line";
        Item: Record Item;
        g_txtCompanyPhone: Text[100];
        Desc: Text[100];
        Desc2: Text[100];
        g_txtCompanyFax: Text[100];
        g_website: Text[100];
        g_recCustomer: Record Customer;
        g_txtCustName: Text[300];
        g_txtCustAddress: Text[300];
        g_txtContact: Text[100];
        g_txtCustTel: Text[30];
        g_txtCustFax: Text[30];
        g_txtCustEmail: Text[100];
        g_recCountry: Record "Country/Region";
        g_txtShipToName: Text[300];
        g_txtShipToAddress: Text[500];
        g_recShipToAddress: Record "Ship-to Address";
        g_txtShipToContact: Text[100];
        g_txtShipToTel: Text[100];
        g_recPaymentMethod: Record "Payment Method";
        g_txtPaymentMethod: Text[1024];
        g_recUnitofMeasure: Record "Unit of Measure";
        unitCode: Code[20];
        g_intDescCounter: Integer;
        g_txtDescArray: array[100] of Text[1024];
        g_txtDescription: Text[1024];
        g_recSalesLine: Record "Sales Line";
        g_decTotalAmount: Decimal;
        g_rptCheck: Report Check;
        g_txtComment: Text[1024];
        g_recSalesCommentLine: Record "Sales Comment Line";
        g_intNumber: Integer;
        g_recDimensionValue: Record "Dimension Value";
        g_txtDimension: Text[200];
        "----20131113----": Integer;
        g_recSalesHeaderDetails: Record "Sales Header";
        g_txtShiptoAdd3: Text[150];
        CustOrderNo: Code[50];
        CustomTel: Text[150];
        CustomFax: Text[150];
        CustomEmail: Text[150];
        salespersoncode: Code[20];
        g_boolhasDiscount: Boolean;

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
        // Bob
        // Declare characters
        char92 := 92; // Character '\'
        char32 := 32; // Character ' '
        char13 := 13;
        char10 := 10;
        char0 := 0;   // Character ''

        // Init variables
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

