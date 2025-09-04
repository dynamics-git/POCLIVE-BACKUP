report 50823 "Sales Order Call Off"
{
    Caption = 'Sales Order Report';
    DefaultLayout = RDLC;
    RDLCLayout = './src/RDLC/Sales Order CallOff.rdlc';
    //PreviewMode = PrintLayout;
    // ApplicationArea = All;
    UsageCategory = ReportsAndAnalysis;
    dataset
    {
        dataitem("Company Information"; "Company Information")
        {
            DataItemTableView = SORTING("Primary Key");

            column(g_txtCompanyPhong_txtCompanyFax; g_txtCompanyPhone + '      ' + g_txtCompanyFax)
            {
            }
            column(Name; Name)
            {
            }
            column(Picture; Picture)
            {
            }
            column(Post_Code; "Post Code")
            {

            }
            column(E_Mail; "E-Mail") { }

            dataitem("Sales Header"; "Sales Header")
            {
                DataItemTableView = SORTING("Document Type", "No.") WHERE("Document Type" = FILTER(Order));
                RequestFilterFields = "No.", "Document Type";
                column(No; "No.")
                {
                }
                column(g_txtCustTel; g_txtCustTel)
                {
                }
                column(SelltoContact; "Sell-to Contact")
                {
                }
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
                column(Sell_to_Customer_Name; "Sell-to Customer Name")
                { }
                column(Sell_to_Address; "Sell-to Address")
                { }
                column(Sell_to_Address_2; "Sell-to Address 2")
                { }
                column(Sell_to_City; "Sell-to City")
                { }
                column(Sell_to_County; "Sell-to County")
                { }
                column(CountryName; CountryName)
                {

                }
                column(CustOrderNo; "Sales Header"."Your Reference")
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
                column(ShiptoName; "Ship-to Name")
                {
                }
                column(DocumentDate; "Document Date")
                {
                }
                // column(Blanket_Order_No_; "Blanket Order No.")
                // {
                // } // blocked code
                column(Customer_PO_Date; "Sales Header"."Customer PO Date")
                {
                }
                column(Customer_PO_; "Sales Header"."No.")
                {
                }
                column(Requested_Delivery_Date; "Sales Header"."Requested Delivery Date Custom")
                {
                }
                column(Packing_Description; "Sales Header"."Packing Description")
                {
                }
                column(Shipment_Method_Code; "Sales Header"."Shipment Method Code")
                {
                }
                // added code 
                column(ShipMethName; ShipMethName)
                {

                }
                column(IncotermDesc; IncotermDesc)
                {

                }
                column(ShiptoContat; "Ship-to Contact")
                {
                }
                column(Kosher_Quality; "Kosher Quality")
                { }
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
                column(Other_Comments_No; "Other Comments No") { }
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
                column(Sell_to_Post_Code; "Sell-to Post Code")
                {

                }
                column(RSPO_MB; RSPOMBcap)
                {

                }
                column(RSPO_SG; RSPOSGcap)
                {

                }

                dataitem("Sales Line"; "Sales Line")
                {
                    DataItemLink = "Document No." = FIELD("No.");
                    DataItemTableView = SORTING("Document Type", "Document No.", "Line No.") WHERE("Document Type" = FILTER(Order));
                    column(Document_No_; "Document No.") { }
                    column(LineNo;
                    "Line No.")
                    {
                    }
                    column(No_; "No.")
                    {

                    }

                    column(g_intNumber; g_intNumber)
                    {
                    }
                    column(No_salesline; "Sales Line"."No.")
                    {
                    }
                    column(UnitofMeasureCode; "Unit of Measure Code")
                    {
                    }
                    // TMY ADARSH // 19-01-25 taking value from call off instead of Sales line
                    column(Quantity; NewOriginal)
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
                    column(Item_Reference_No_; "Sales Line"."Item Reference No.")
                    {
                    }
                    column(g_decTotalAmount; g_decTotalAmount)
                    {
                    }
                    column(g_fncAmountToText1; g_decTotalAmount)//ATPL
                    {//ATPL
                    }//ATPL
                    column(SalesHeadeETD; "Sales Header"."No.")
                    {
                    }
                    column(SalesHeaderCurrencyCode; "Sales Header"."Currency Code")
                    {
                    }

                    column(Blanket_Order_No_; "Blanket Order No.")
                    {
                    } // added code

                    column(ItemRefDesc; ItemRefDesc)
                    {

                    }
                    column(Spec_ID2; "Spec ID")
                    {

                    }


                    dataitem("Specification Line"; "Specification Line")
                    {
                        DataItemLink = "Spec ID" = FIELD("Spec ID");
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
                    dataitem("Integer"; "Integer")
                    {
                        DataItemTableView = SORTING(Number);
                        column(Number1;
                        Number)
                        {
                        }
                        column(g_txtDescArrayNumber; g_txtDescArray[Number])
                        {
                        }

                        trigger OnPreDataItem();
                        begin

                            l_fncUpdateDescArray(g_txtDescription, 1024);
                            SETRANGE(Number, 1, g_intDescCounter + 1);
                        end;
                    }

                    trigger OnAfterGetRecord();
                    var
                        shpmethodCode: Record "Shipment Method";
                        payMethCode: Record "Payment Terms";
                        PortLog: Record "Port_POC-Log_Shp";
                        ItemRef: Record "Item Reference";
                        CallOff: Record "SalesCall-offHdr_POC-Log_Shp";
                        Item: Record Item;
                    begin
                        Item.Reset();
                        Item.SetRange("No.", "No.");
                        if item.FindFirst() then begin
                            Desc := Item.Description;
                            Desc2 := Item."Description 2";
                        end;
                        // TMY / ADARSH / 19-3-24
                        // CalcFields("Original Qty");
                        newQty := "Original Qty";
                        if newQty <> 0 then
                            NewOriginal := newQty
                        else
                            NewOriginal := "Quantity";
                        // CallOff.Reset();
                        // CallOff.SetRange("Call-off ID", "Call-Off No");
                        // if CallOff.FindFirst() then begin
                        //     CallOffQty := CallOff.Quantity;
                        // end;
                        // TMY / ADARSH / 19-3-24

                        ItemRef.Reset();
                        ItemRef.SetRange("Item No.", "No.");
                        if ItemRef.FindFirst() then begin
                            ItemRefDesc := ItemRef.Description;
                        end;
                        Dash := '-';

                        if shpmethodCode.Get("Sales Header"."Shipment Method Code") then begin
                            ShipMethName := shpmethodCode.Description;
                        end;

                        if payMethCode.Get("Sales Header"."Payment Terms Code") then begin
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
                }

                // dataitem("Other Comment Line_POC-Sales "; "Other Comment Line_POC-Sales ")
                dataitem("POC Other Comments Table"; "POC Other Comments Table") // added new other comments table
                {
                    DataItemLink = "No." = FIELD("No.");
                    column(DetailComment; Detail)
                    { }
                }
                dataitem("POC Marking Line"; "POC Marking Line") // tmy // Adarsh / 4-3-25//data need to flow from new table 
                {
                    DataItemLink = "No." = FIELD("No.");
                    DataItemTableView = sorting() where("QC Marking" = filter(<> true));
                    column(Marking_No_; "Marking No.")
                    { }
                    column(Detail; Detail)
                    { }
                    column(Detail_Value; Value)
                    { }

                }

                dataitem("<Integer_Footer1>"; "Integer")
                {
                    DataItemTableView = SORTING(Number) WHERE(Number = CONST(1));
                    column(Number2; Number)
                    {
                    }
                }
                // dataitem("Sales Comment Line"; "Sales Comment Line")
                // {
                //     DataItemLink = "No." = FIELD("No.");
                //     DataItemTableView = SORTING("Document Type", "No.", "Document Line No.", "Line No.") WHERE("Document Type" = FILTER(Order));
                //     dataitem("<Integer_Body>"; "Integer")
                //     {
                //         DataItemTableView = SORTING(Number);
                //         column(Number3; Number)
                //         {
                //         }
                //         column(g_txtDescArrayNumber1; g_txtDescArray[Number])
                //         {
                //         }

                //         trigger OnPreDataItem();
                //         begin

                //             l_fncUpdateDescArray(g_txtComment, 1024);
                //             SETRANGE(Number, 1, g_intDescCounter + 1);
                //         end;
                //     }

                //     trigger OnAfterGetRecord();
                //     begin

                //         g_txtComment := Comment + '"Comment 2"';
                //     end;
                // }
                dataitem("<Integer_Footer2>"; "Integer")
                {
                    DataItemTableView = SORTING(Number) WHERE(Number = CONST(1));
                    column(CompanyName; "Company Information".Name + "Company Information"."Name 2")
                    {
                    }
                    column(salespersoncode; salespersoncode)
                    {
                    }

                }

                trigger OnAfterGetRecord()
                var
                    SpecificationHeader: Record "Specification Header";
                    SpecificationLine: Record "Specification Line";
                    PortLog: Record "Port_POC-Log_Shp";
                    salesheader: Record "Sales Header";
                begin
                    salesheader.Reset();
                    salesheader.SetRange("Document Type", "Document Type");
                    salesheader.SetRange("No.", "No.");
                    if salesheader.FindFirst() then begin
                        salesheader.InsertnewMarkingInreport();
                        salesheader.insertOtherComments();
                    end;
                    if RSPO = true then
                        RspBool := True;
                    if "RSPO MB" = true then
                        RSPOMBcap := 'RSPO (MB GRADE)';
                    if "RSPO SG" = True then
                        RSPOSGCap := 'RSPO (SG GRADE)';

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

                    if "Salesperson Code" <> '' then salespersoncode := '/' + "Salesperson Code";

                    g_recCustomer.RESET;
                    CLEAR(g_txtCustName);
                    CLEAR(g_txtCustAddress);
                    CLEAR(g_txtContact);
                    CLEAR(g_txtCustTel);
                    CLEAR(g_txtCustFax);
                    CLEAR(g_txtCustEmail);
                    if "Sell-to Customer No." <> '' then begin
                        g_recCustomer.SETFILTER("No.", "Sell-to Customer No.");
                        if g_recCustomer.FIND('-') then begin
                            g_txtCustName := g_recCustomer."Name";
                            g_txtCustAddress := g_recCustomer."Address";
                            if (g_recCustomer."Post Code" <> '') or (g_recCustomer.City <> '') then begin
                                if g_recCustomer."Post Code" <> '' then begin
                                    g_txtCustAddress := g_txtCustAddress + ', ' + g_recCustomer."Post Code";
                                end;
                                if g_recCustomer.City <> '' then begin
                                    if g_recCustomer."Post Code" <> '' then begin
                                        g_txtCustAddress := g_txtCustAddress + ' ' + g_recCustomer.City;
                                    end else
                                        if g_recCustomer."Post Code" = '' then begin
                                            g_txtCustAddress := g_txtCustAddress + ', ' + g_recCustomer.City;
                                        end;
                                end;
                            end;

                            g_recCountry.RESET;
                            if g_recCustomer."Country/Region Code" <> '' then begin
                                g_recCountry.SETFILTER(Code, g_recCustomer."Country/Region Code");
                                if g_recCountry.FIND('-') then begin
                                    g_txtCustAddress := g_txtCustAddress + ', ' + g_recCountry.Name;
                                    CountryName := g_recCountry.Name;
                                end;
                            end;
                            g_txtContact := g_recCustomer.Contact;
                            g_txtCustTel := g_recCustomer."Phone No.";
                            g_txtCustFax := g_recCustomer."Fax No.";
                            g_txtCustEmail := g_recCustomer."E-Mail";
                        end;
                    end;
                    if CustomTel <> '' then g_txtCustTel := CustomTel;
                    if CustomFax <> '' then g_txtCustFax := CustomFax;
                    if CustomEmail <> '' then g_txtCustEmail := CustomEmail;
                    //get Address
                    if "Ship-to Address" <> '' then begin
                        g_txtShipToAddress := "Ship-to Address";
                    end;
                    if "Ship-to Address 2" <> '' then begin
                        g_txtShipToAddress := g_txtShipToAddress + ', ' + "Ship-to Address 2";
                    end;

                    g_recSalesHeaderDetails.RESET;
                    g_recSalesHeaderDetails.SETRANGE("Document Type", "Document Type");
                    if g_recSalesHeaderDetails.FIND('-') then begin
                        if g_txtShipToAddress = '' then
                            g_txtShipToAddress := g_recSalesHeaderDetails."Ship-to Address"
                        else
                            g_txtShipToAddress := g_txtShipToAddress + ', ' + g_recSalesHeaderDetails."Ship-to Address 2";
                    end;
                    if "Ship-to Post Code" <> '' then begin
                        g_txtShipToAddress := g_txtShipToAddress + ', ' + "Ship-to Post Code";
                    end;
                    if "Ship-to City" <> '' then begin
                        g_txtShipToAddress := g_txtShipToAddress + '  ' + "Ship-to City";
                    end;
                    if "Ship-to Code" <> '' then begin
                        g_recShipToAddress.RESET;
                        g_recShipToAddress.SETFILTER("Customer No.", "Sell-to Customer No.");
                        g_recShipToAddress.SETFILTER(Code, "Ship-to Code");
                        if g_recShipToAddress.FIND('-') then begin
                            g_recCountry.RESET;
                            g_recCountry.SETRANGE(Code, g_recShipToAddress."Country/Region Code");
                            if g_recCountry.FIND('-') then begin
                                g_txtShipToAddress := g_txtShipToAddress + ', ' + g_recCountry.Name;
                            end;
                            //get phone no
                            g_txtShipToTel := g_recShipToAddress."Phone No.";
                        end;
                    end;
                    if "Ship-to Code" = '' then begin
                        g_recCustomer.RESET;
                        g_recCustomer.SETRANGE("No.", "Sell-to Customer No.");
                        if g_recCustomer.FIND('-') then begin
                            g_recCountry.RESET;
                            g_recCountry.SETRANGE(Code, g_recCustomer."Country/Region Code");
                            if g_recCountry.FIND('-') then begin
                                g_txtShipToAddress := g_txtShipToAddress + ', ' + g_recCountry.Name;
                            end;
                            //get phone no
                            g_txtShipToTel := ''; // It is empty if "Ship-to Code" is not exist.
                        end;
                    end;

                    //Feilong@20131113 get data from form directly >>


                    CLEAR(g_txtPaymentMethod);
                    g_recPaymentMethod.RESET;
                    if "Payment Method Code" <> '' then begin
                        g_recPaymentMethod.SETFILTER(Code, "Payment Method Code");
                        if g_recPaymentMethod.FIND('-') then begin
                            g_txtPaymentMethod := g_recPaymentMethod."Description";
                        end;
                    end;

                    CLEAR(g_decTotalAmount);
                    g_recSalesLine.RESET;
                    if "No." <> '' then begin
                        g_recSalesLine.SETRANGE("Document Type", g_recSalesLine."Document Type"::Order);
                        g_recSalesLine.SETFILTER("Document No.", "No.");
                        if g_recSalesLine.FIND('-') then begin
                            repeat
                                g_decTotalAmount := g_decTotalAmount + g_recSalesLine."Line Amount";
                            until g_recSalesLine.NEXT = 0;
                        end;
                    end;
                    CLEAR(g_txtDimension);
                    g_txtDimension := '';
                    g_recDimensionValue.RESET;
                    if "Shortcut Dimension 1 Code" <> '' then begin
                        g_recDimensionValue.SETFILTER(Code, "Shortcut Dimension 1 Code");
                        if g_recDimensionValue.FIND('-') then begin
                            g_txtDimension := g_txtDimension + g_recDimensionValue.Code;
                        end;
                    end;

                    g_recSalesLine.RESET;
                    g_recSalesLine.SETRANGE("Document No.", "No.");
                    g_recSalesLine.SETRANGE("Document Type", "Document Type");
                    g_recSalesLine.SETFILTER("Line Discount Amount", '<>%1', 0);
                    if g_recSalesLine.FIND('-') then
                        g_boolhasDiscount := true;
                    // if item.get("Sales Line"."Item Reference No.") then begin
                    //     ItemRef := 
                    // end;
                end;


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

