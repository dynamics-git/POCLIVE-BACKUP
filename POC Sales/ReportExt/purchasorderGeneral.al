report 50671 "Purchase Order General"
{
    UsageCategory = ReportsAndAnalysis;
    ApplicationArea = All;
    DefaultLayout = RDLC;
    RDLCLayout = './src/RDLC/Purchase Order General2.rdl';
    PreviewMode = PrintLayout;

    dataset
    {
        dataitem("Company Information"; "Company Information")
        {
            DataItemTableView = SORTING("Primary Key");
            column(Picture; "Company Information".Picture)
            {
            }
            column(DocumentTitle; DocumentTitle)
            {
            }
            column(Name; Name)
            { }
            // column(Address; Address)
            // { }
            column(MaxAddress; MaxAddress)
            {

            }
            column(MaxAddress2; MaxAddress2)
            {

            }
            // column(Address_2; "Address 2")
            // { }
            column(City; City)
            { }
            column(County; County)
            { }
            column(Phone_No_; "Phone No.")
            { }
            column(Fax_No_; "Fax No.")
            { }
            column(E_Mail; "E-Mail")
            { }

            column(Home_Page; "Home Page")
            { }
            column(CountryName; CountryName)
            {

            }
            column(Post_Code; "Post Code")
            {

            }
            column(newCity; newCity + ',' + "Post Code" + ',' + CountryName)
            {

            }
            dataitem("Purchase Header"; "Purchase Header")
            {
                DataItemTableView = SORTING("Document Type", "No.");
                RequestFilterFields = "No.", "Document Type";

                column(LongRemark; LongRemark)
                {
                }
                column(Pay_to_Vendor_No_; "Pay-to Vendor No.")
                { }
                column(Document_Date; "Document Date")
                { }
                column(PaytoName; "Pay-to Name")
                {
                }
                // TMY ADARSH /5-6-24
                column(Your_Contract_No; "Your Contract No")
                {

                }
                column(Packing_Types; "Packing Types")
                {

                }
                // TMY ADARSH /5-6-24

                column(Broker_Contract_No; "Broker Contract No")
                {

                }
                column(PaytoAddr; "Pay-to Address" + "Pay-to Address 2")
                {
                }
                column(PostCode; "Pay-to Post Code" + '    ' + "Pay-to City")
                {
                }
                column(g_txtCountryName; g_txtCountryName)
                {
                }
                column(VendorName; VendorName)
                { }
                column(VendorAddress; VendorAddress)
                { }
                column(VendorAddress1; VendorAddress1)
                { }
                column(VendorCity; VendorCity)
                { }
                // column(Remark; Remark)
                // {

                // }

                column(VendorpostCode; VendorpostCode)
                { }
                column(VendorCountry; VendorCountry)
                { }
                column(VendorphoneNo; VendorphoneNo)
                { }
                column(VendorFaxNo; VendorFaxNo)
                { }
                column(VendorEmail; VendorEmail)
                { }

                column(PaytoContact; "Pay-to Contact")
                {
                }
                column(g_txtVendorVATRegisterNo; g_txtVendorVATRegisterNo)
                {
                }
                column(g_txtOrderTermCode; g_txtOrderTermCode)
                {
                }
                column(ExpReceiptDate; "Expected Receipt Date")
                {
                }
                column(g_txtCompanyName; g_txtCompanyName)
                {
                }
                column(g_txtCompanyAddress1; g_txtCompanyAddress1)
                {
                }
                column(g_txtCompanyAddress2; g_txtCompanyAddress2)
                {
                }
                column(g_txtCompanyAddress3; g_txtCompanyAddress3)
                {
                }
                column(VATRegistrationNo; "Company Information"."VAT Registration No.")
                {
                }
                column(PhoneNo; "Company Information"."Phone No.")
                {
                }
                column(FaxNo; "Company Information"."Fax No.")
                {
                }
                column(HeaderNo; "No.")
                {
                }
                column(PostingDate; "Posting Date")
                {
                }
                column(TotalText; TotalText)
                {
                }
                column(CurrCode2; CurrCode2)
                {

                }
                column(LineAmount_Header; "Purchase Line"."Line Amount" - "Purchase Line"."Inv. Discount Amount")
                {
                }
                column(g_txtPaymentTerm; g_txtPaymentTerm)
                {
                }
                // column(Remark; g_txtPaymentTerm)
                // {
                // }
                column(Your_Reference; "Your Reference")
                { }
                column(PR_No_; "PR No.")
                { }
                column(Payment_Terms_Code; "Payment Terms Code")
                { }
                column(PaymentDesc; PaymentDesc) { }

                column(Currency_Code; CurrencyText)
                { }
                column(ShipToAddr1; ShipToAddr[1])
                {
                }
                column(ShipToAddr2; ShipToAddr[2])
                {
                }
                column(ShipToAddr3; ShipToAddr[3])
                {
                }
                column(ShipToAddr4; ShipToAddr[4])
                {
                }
                column(ShipToAddr5; ShipToAddr[5])
                {
                }
                column(ShipToAddr6; ShipToAddr[6])
                {
                }
                column(ShipToAddr7; ShipToAddr[7])
                {
                }
                column(ShipToAddr8; ShipToAddr[8])
                {
                }
                column(Freight_Term_Code; "Freight Term Code")
                { }
                column(Shipment_Method_Code; "Shipment Method Code")
                { }
                column(Specification_ID; "Specification ID")
                {

                }
                column(DeliDesc; DeliDesc)
                {

                }
                column(Destination; Destination)
                {

                }
                column(FreightDesc; FreightDesc)
                {

                }

                column(OtherCommentsDesc; OtherCommentsDesc)
                {

                }
                column(Terms___Conditions; "Terms & Conditions")
                {

                }
                column(Amount_Including_VAT; "Amount Including VAT")
                {

                }



                column(HideHeader; HideHeader)
                {

                }
                column(PurchLineInvDiscAmtCaption; PurchLineInvDiscAmtCaptionLbl)
                {
                }
                column(SubtotalCaption; SubtotalCaptionLbl)
                {
                }

                dataitem("Purchase Line"; "Purchase Line")
                {
                    DataItemLink = "Document No." = FIELD("No."), "Document Type" = FIELD("Document Type");
                    // DataItemTableView = sorting("Document No.") where("Type" = filter('G/L Account' | 'Item' | 'Resource' | 'Fixed Asset' | 'Charge (Item)' | 'Allocation Account'));


                    column(longDesc; "Detailed Description")
                    {

                    }
                    // column(totoa)
                    column(Inv__Discount_Amount; "Inv. Discount Amount")
                    {

                    }

                    column(SrNum; g_intLineNum)
                    {
                    }
                    column(No_; "No.")
                    {

                    }
                    column(Type; Type)
                    { }
                    column(LineNo; "Line No.")
                    {
                    }
                    column(specdesc; specdesc)
                    {

                    }
                    column(ItemNo; "Purchase Line"."No.")
                    {
                    }

                    column(g_txtDescArray1; g_txtAllDesc)
                    {
                    }

                    column(g_txtDesc4; g_txtDesc4)
                    {
                    }
                    column(Quantity; "Purchase Line".Quantity)
                    {
                    }
                    // column(UnirofMeasure; "Purchase Line"."Unit of Measure")
                    // {
                    // }
                    column(Unit_of_Measure_Code; "Unit of Measure Code")
                    {

                    }
                    column(UnitCost; "Direct Unit Cost") //"Unit Cost"
                    {
                    }
                    column(Spec_ID; "Spec ID")
                    {

                    }
                    column(LineAmount; "Purchase Line"."Line Amount")
                    {
                    }
                    column(ExDate; ExDate)
                    {
                    }
                    column(Line_Discount__; "Line Discount %")
                    { }
                    column(Planned_Receipt_Date; "Planned Receipt Date")
                    { }
                    column(Delivery_Date_To; "Delivery Date To")
                    {

                    }
                    column(SpecDescription; SpecDescription)
                    {

                    }
                    column(Description; Description)
                    {

                    }
                    column(NormValue; NormValue)
                    {

                    }
                    column(LineSum; LineSum)
                    {

                    }
                    column(Spec_Info; "Spec Info")
                    {

                    }
                    column(VAT__; "VAT %")
                    {

                    }
                    // column(TotalVat; TotalVat)
                    // {

                    // }
                    column(VAT_Base_Amount; "VAT Base Amount")
                    {

                    }

                    column(MinValue; MinValue) { }
                    column(MaxValue; MaxValue) { }
                    column(CommentDesc; CommentDesc)
                    {

                    }


                    dataitem("Specification Line"; "Specification Line")
                    {
                        DataItemLink = "Spec ID" = FIELD("Spec ID");
                        DataItemTableView = sorting("Spec ID") where("Character Code" = filter(= 'Standard'));

                        column(Spec_ID2; "Spec ID")
                        {

                        }
                        column(Character_Code; "Character Code")
                        { }
                        column(Spec_Description; Description)
                        {
                        }
                        column(Normal_Value__Num_; "Normal Value (Num)")
                        {

                        }
                        column(Min__Value__Num_; "Min. Value (Num)")
                        { }
                        column(Max__Value__Num_; "Max. Value (Num)")
                        { }
                        column(InvDisTotal; InvDisTotal)
                        {

                        }
                        column(TotalVat; TotalVat)
                        {

                        }
                        column(TotalIncVat; TotalIncVat)
                        {

                        }
                        column(NewMin; NewMin) { }


                        trigger OnAfterGetRecord()
                        var
                            Empty: text;
                            SpecLine: Record "Specification Line";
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

                    trigger OnAfterGetRecord();
                    var
                        CountryRegion: Record "Country/Region";
                        specLine: Record "Specification Line";
                        Items: Record Item;
                        purchLine: Record "Purchase Line";
                        Shpmenthod: Record "Shipment Method";
                        purchLineNew: Record "Purchase Line";
                        purchLineNew2: Record "Purchase Line";
                    begin
                        TotalVat := 0;
                        // clear(longDesc);
                        Clear(SpecDescription);
                        Clear(NormValue);
                        Clear(MinValue);
                        Clear(MaxValue);
                        SpecLine.Reset();
                        SpecLine.SetRange("Spec ID", "Spec ID");
                        SpecLine.SetFilter("Character Type", '%1', SpecLine."Character Type"::Standard);
                        if SpecLine.Findset() then begin
                            repeat
                                if SpecDescription = '' then
                                    SpecDescription := specLine.Description
                                else
                                    SpecDescription := SpecDescription + '          ' + specLine.Description;


                                if NormValue = '' then
                                    NormValue := format(specLine."Normal Value (Num)")
                                else
                                    NormValue := NormValue + '          ' + format(specLine."Normal Value (Num)");


                                if MaxValue = '' then
                                    MaxValue := format(specLine."Normal Value (Num)")
                                else
                                    MaxValue := MaxValue + '          ' + format(specLine."Min. Value (Num)");


                                if MinValue = '' then
                                    MinValue := format(specLine."Normal Value (Num)")
                                else
                                    MinValue := MinValue + '          ' + format(specLine."Min. Value (Num)");

                            until SpecLine.Next() = 0;
                        end;
                        // TotalVat += "Amount Including VAT";
                        TotalVat += "Line Amount";
                        InvDisTotal += "Inv. Discount Amount";
                        TotalIncVat := TotalVat - InvDisTotal;
                        // end;
                        purchLine.Reset();
                        purchLine.SetRange("Document No.", "Document No.");
                        purchLine.SetRange("Document Type", "Document Type");
                        if purchLine.FindFirst() then
                            repeat
                                if purchLine.Type <> Type::Item then
                                    CommentDesc := purchLine.Description;
                                LineSum += purchLine."Line Amount";
                            until "purchLine".Next() = 0;
                        Items.Reset();
                        Items.SetRange("No.", "No.");
                        if Items.FindFirst() then begin
                            g_txtAllDesc := Items."Description 2";
                            // longDesc := Items."Detailed Description";
                            // if longDesc = '' then
                            //     longDesc := "Detailed Description";
                        end;
                        if Type <> Type::" " then
                            g_intLineNum := g_intLineNum + 1;

                        ExDate := "Expected Receipt Date";

                        // if Type <> Type::Item then

                        purchLineNew.Reset();
                        purchLineNew.SetRange("Document No.", "Document No.");
                        purchLineNew.SetRange("Document Type", "Document Type");
                        if purchLineNew.FindFirst() then
                            repeat
                                if purchLineNew.type <> purchLineNew.Type::Item then
                                    OtherCommentsDesc := purchLineNew.Description;
                            until purchLineNew.next = 0;

                        TotalSubTotal += "Purchase Line"."Line Amount";
                        TotalInvoiceDiscountAmount -= "Purchase Line"."Inv. Discount Amount";
                        TotalAmount += "Purchase Line".Amount;

                    end;

                    trigger OnPreDataItem();
                    var
                        SpecLine: record "Specification Line";
                    begin
                        CLEAR(g_intLineNum);
                    end;

                }
                dataitem("Purch. Comment Line"; "Purch. Comment Line")
                {
                    DataItemLink = "No." = FIELD("No."), "Document Type" = FIELD("Document Type");
                    DataItemTableView = SORTING("Document Type", "No.", "Line No.");
                    column(Comment; Comment)
                    { }
                    column(Line_No_; "Line No.")
                    { }
                }
                trigger OnAfterGetRecord();
                VAR
                    specHeader: Record "Specification Header";
                    CountryRegion: record "Country/Region";
                    SpecLine: Record "Specification Line";
                    PaymentTerms: Record "Payment Terms";
                    ShpMeth: Record "Shipment Method";
                    ShpMeth2: Record "Shipment Method";
                    vendor: Record Vendor;
                    salesperson: Record "Salesperson/Purchaser";
                    OtherCOmments: Record "Other Comment Line_POC-Purch";
                    PurchLine: Record "Purchase Line";
                    genLegSet: Record "General Ledger Setup";
                    TempPrepmtPurchLine: Record "Purchase Line" temporary;
                    TempPurchLine: Record "Purchase Line" temporary;
                    TempPurchaseLine: Record "Purchase Line" temporary;
                    TempVATAmountLine: Record "VAT Amount Line" temporary;
                begin
                    Clear(TotalInvoiceDiscountAmount);
                    Clear(TotalSubTotal);
                    Clear(TotalAmount);
                    if "Show Company Details" = true then begin
                        HideHeader := "Show Company Details";
                    end;
                    if "Currency Code" = '' then begin
                        genLegSet.Get();
                        if genLegSet.FindFirst() then
                            CurrCode := genLegSet."LCY Code"

                        else
                            CurrCode := "Currency Code";
                    end;
                    FreightDesc := "Assigned User ID";


                    // if "Order Type" = "Order Type"::Oil then 
                    if "Order Type" <> "Order Type"::General then
                        Error('Order type must be General to open this report');
                    LongRemark := "Purchase Header".Remark;

                    ShpMeth.Reset();
                    ShpMeth.SetRange(Code, "Shipment Method Code");
                    if ShpMeth.FindFirst() then begin
                        DeliDesc := ShpMeth.Description;
                    end;
                    ShpMeth2.Reset();
                    ShpMeth2.SetRange(Code, "Freight Term Code");
                    if ShpMeth2.FindFirst() then begin

                    end;

                    // TMY Adarsh 25-06-24

                    // OtherCOmments.Reset();
                    // OtherCOmments.SetRange("Other Comment No", "Other Comments No");
                    // if OtherCOmments.FindFirst() then begin
                    //     OtherCommentsDesc := OtherCOmments."Detail Value";
                    // end;
                    // TMY Adarsh 25-06-24

                    Vendor.Reset();
                    vendor.SetRange("No.", "Buy-from Vendor No.");
                    if vendor.FindFirst() then;
                    PaymentTerms.Reset();
                    PaymentTerms.SetRange(Code, "Payment Terms Code");
                    if PaymentTerms.FindFirst() then begin
                        PaymentDesc := PaymentTerms.Description;
                    end;

                    if "Document Type" = "Document Type"::Order then
                        DocumentTitle := 'PURCHASE ORDER';

                    //get Country Name
                    g_recCountry.RESET;
                    g_recCountry.SETRANGE(Code, "Pay-to Country/Region Code");
                    if g_recCountry.FIND('-') then begin
                        g_txtCountryName := g_recCountry.Name;
                    end;

                    //get VAT registration No from Customer (Only for Customer,So PO not use)
                    g_recCustomer.RESET;
                    g_recCustomer.SETRANGE("No.", "Sell-to Customer No.");
                    if g_recCustomer.FIND('-') then begin
                        g_txtVATRegistrationNo := g_recCustomer."VAT Registration No.";
                    end;

                    //get Show String about total Currency Code
                    if "Currency Code" = '' then begin
                        GLSetup.GET;
                        GLSetup.TESTFIELD("LCY Code");
                        TotalText := STRSUBSTNO(Text001, GLSetup."LCY Code");
                        CurrCode2 := STRSUBSTNO(GLSetup."LCY Code");
                        CurrencyText := GLSetup."LCY Code";
                    end else begin
                        TotalText := STRSUBSTNO(Text001, "Currency Code");
                        CurrCode2 := StrSubstNo("Currency Code");
                        CurrencyText := "Currency Code"
                    end;
                    //get Payment Term
                    g_recPaymentTerm.RESET;
                    g_recPaymentTerm.SETRANGE(Code, "Payment Terms Code");
                    if g_recPaymentTerm.FIND('-') then begin
                        g_txtPaymentTerm := g_recPaymentTerm.Description;
                    end;

                    g_txtOrderTermCode := "Shortcut Dimension 1 Code";

                    //Obtain Vendor VAT #
                    g_recVendor.RESET;
                    g_recVendor.SETRANGE("No.", "Pay-to Vendor No.");
                    if g_recVendor.FIND('-') then begin
                        g_txtVendorVATRegisterNo := g_recVendor."VAT Registration No.";
                        VendorName := g_recVendor.Name;
                        VendorAddress := g_recVendor.Address;
                        VendorAddress1 := g_recVendor."Address 2";
                        VendorCity := g_recVendor.City;
                        VendorpostCode := g_recVendor."Post Code";
                        VendorCountry := g_recVendor."Country/Region Code";
                        VendorphoneNo := g_recVendor."Phone No.";
                        VendorFaxNo := g_recVendor."Fax No.";
                        VendorEmail := g_recVendor."E-Mail";
                        salesperson.Reset();
                        // salesperson.SetRange(Code, g_recVendor."Purchaser Code");
                        // if salesperson.FindFirst() then
                        //     VendorRef := salesperson.Name;
                    end;
                    if "Pay-to Contact" = 'na' then "Pay-to Contact" := '';

                    FormatAddr.PurchHeaderShipTo(ShipToAddr, "Purchase Header");

                    specHeader.Reset();
                    specHeader.SetRange("Spec ID", "Specification ID");
                    if specHeader.FindFirst() then begin
                        specdesc := specHeader.Description;
                    end;

                    Clear(TempPurchaseLine);
                    Clear(PurchPost);
                    TempPurchaseLine.DeleteAll();
                    TempVATAmountLine.DeleteAll();
                    PurchPost.GetPurchLines("Purchase Header", TempPurchaseLine, 0);
                    TempPurchaseLine.CalcVATAmountLines(0, "Purchase Header", TempPurchaseLine, TempVATAmountLine);
                    TempPurchaseLine.UpdateVATOnLines(0, "Purchase Header", TempPurchaseLine, TempVATAmountLine);
                    VATAmount := TempVATAmountLine.GetTotalVATAmount();
                    // VATBaseAmount := TempVATAmountLine.GetTotalVATBase();
                    // VATDiscountAmount :=
                    //   TempVATAmountLine.GetTotalVATDiscount("Purchase Header"."Currency Code", "Purchase Header"."Prices Including VAT");
                    TotalAmountInclVAT := TempVATAmountLine.GetTotalAmountInclVAT();

                end;
            }


            trigger OnAfterGetRecord()
            var
                CountryRegion: Record "Country/Region";
                PostCode: Record "Post Code";

            begin


                CountryRegion.Reset();
                CountryRegion.SetRange(code, "Country/Region Code");
                if CountryRegion.FindFirst() then begin
                    CountryName := CountryRegion.Name;
                end;

                // PostCode.Reset();
                // PostCode.SetRange(Code, "Post Code");
                // if PostCode.FindFirst() then begin
                //     CountryPostCity := post
                // end;

                newCity := City;
                MaxAddress := Address;
                MaxAddress2 := "Address 2";
            end;




        }

    }






    requestpage
    {

        layout
        {
            area(content)
            {
                field("Display Company Name"; HeaderClass)
                {
                    ApplicationArea = All;
                }
                field("Show Company Details"; "Show Company Details")
                {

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
        NewMin: Boolean;

        CurrCode2: text;
        TotalIncVat: Decimal;
        InvDisTotal: Decimal;
        HideHeader: Boolean;
        "Show Company Details": Boolean;
        CurrCode: code[10];
        TotalVat: decimal;
        CommentDesc: text[1000];
        OtherCommentsDesc: text[2048];
        VendorRef: text[100];
        FreightDesc: text[400];
        longDesc: text[2048];
        LineSum: Decimal;
        LongRemark: text[10000];
        DeliDesc: code[100];
        PaymentDesc: code[100];
        specCharCode: code[20];
        SpecDescription: code[2048];
        NormValue: text;
        MinValue: text;
        MaxValue: text;
        MaxAddress2: Text[100];
        MaxAddress: text[100];
        newCity: text[100];
        CountryPostCity: text[100];
        CountryName: Text[100];
        ExDate: date;
        specdesc: code[100];
        g_recCountry: Record "Country/Region";
        FormatAddr: Codeunit "Format Address";
        ShipToAddr: array[8] of Text[100];
        CurrencyText: Text[30];
        g_txtCountryName: Text[100];
        g_recCustomer: Record Customer;
        g_txtVATRegistrationNo: Text[30];
        VendorName: Text[100];
        VendorAddress: Text[100];
        VendorAddress1: Text[100];
        VendorCity: Text[30];
        VendorpostCode: Text[30];
        VendorCountry: Text[30];
        VendorphoneNo: Text[30];
        VendorFaxNo: Text[30];
        VendorEmail: Text[100];
        g_recItem: Record Item;
        g_txtDesc4: Text[250];
        g_intUnitofMeasure: Integer;
        g_intBoxtoOrder: Integer;
        g_recItemUnitofMeasure: Record "Item Unit of Measure";
        GLSetup: Record "General Ledger Setup";
        TotalText: Text[30];
        g_intLineNum: Integer;
        "----footer----": Text[30];
        g_txtRemark: Text[30];
        g_recPaymentTerm: Record "Payment Terms";
        g_txtPaymentTerm: Text[100];
        "----loop----": Text[30];
        g_txtDescArray: array[100] of Text[100];
        g_intDescCounter: Integer;
        g_txtAllDesc: Text[250];
        DocumentTitle: Text[30];
        "-----20131211-----": Integer;
        g_txtOrderTermCode: Text[30];
        g_recVendor: Record Vendor;
        g_txtVendorVATRegisterNo: Text[30];
        "----20140226----": Integer;
        HeaderClass: Option;
        g_txtCompanyName: Text[500];
        g_txtCompanyAddress1: Text[1024];
        g_txtCompanyAddress2: Text[1024];
        g_txtCompanyAddress3: Text[1024];
        Text001: Label 'TOTAL AMOUNT : %1';
        TotalAmountInclVAT: Decimal;
        TotalSubTotal: Decimal;
        TotalAmount: Decimal;
        VATAmount: Decimal;
        TotalInvoiceDiscountAmount: Decimal;
        PurchPost: Codeunit "Purch.-Post";
        PurchLineInvDiscAmtCaptionLbl: Label 'Invoice Discount Amount';
        SubtotalCaptionLbl: Label 'Subtotal';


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
    begin

        // Declare characters
        char92 := 92; // Character '\'
        char32 := 32; // Character ' '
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

                if l_tempchar <> FORMAT(char0) then begin   // Continue if not End of String
                    if (l_intCharCounter2 < p_intLineMaxLength) then begin
                        if l_tempchar <> FORMAT(char92) then begin  // Continue if character <> '\'
                            g_txtDescArray[g_intDescCounter] += COPYSTR(p_txtDescription, l_intCharCounter, 1);
                            l_intCharCounter += 1;
                            l_intCharCounter2 += 1;
                        end
                        else
                            if l_tempchar = FORMAT(char92) then begin  // Continue if character = '\'
                                l_intCharCounter += 1;
                                if l_intCharCounter2 <> 1 then
                                    l_booNextLine := true;
                            end;
                    end
                    else
                        if (l_intCharCounter2 = p_intLineMaxLength) then begin
                            if ((l_tempchar >= 'A') and (l_tempchar <= 'Z'))
                              or ((l_tempchar >= 'a') and (l_tempchar <= 'z')) then begin
                                // if next char is an English character, insert '-' at the end
                                g_txtDescArray[g_intDescCounter] += '-';
                            end else
                                if (l_tempchar = '\') or (l_tempchar = ' ') then begin
                                    // if char = '\' or ' ', skip it and go to next line
                                    l_intCharCounter += 1;
                                end else begin
                                    // else do nothing and go to next line
                                    ;
                                end;
                            l_booNextLine := true;
                        end;
                end
                else
                    if l_tempchar = FORMAT(char0) then begin //Run if End of string
                        l_booNextLine := true;
                        l_booEOF := true;
                    end;
            until l_booNextLine;
            if not l_booEOF then
                g_intDescCounter += 1;
        until l_booEOF;

        if p_txtDescription = '' then
            CLEAR(g_intDescCounter);
    end;
}
