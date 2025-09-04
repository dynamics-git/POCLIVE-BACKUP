report 50803 "Purchase Requisition"
{
    DefaultLayout = RDLC;
    RDLCLayout = './src/RDLC/Purchase Requisition2.rdlc';
    Caption = 'Purchase Requisition';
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
            column(Name; Name)
            { }
            column(Address; Address)
            { }
            column(Address_2; "Address 2")
            { }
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
            column(comTel; comTel)
            {
            }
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
            dataitem("Sales Header"; "Purchase Requisition Header")
            {
                DataItemTableView = SORTING("No.");
                RequestFilterFields = "No.";

                column(DocumentNo; "No.")
                {
                }
                column(Date; "Requisition Date")
                {
                }
                column(Department_Code; "Department Code")
                { }
                column(Purchase_Type; "Purchase Type")
                { }
                column(ContactName; ContactName)
                { }
                column(ContactTel; ContactTel)
                { }
                column(ContactFax; ContactFax)
                { }
                column(CreatedBy; UserName)
                { }
                dataitem("Purchase Header"; "Purchase Header")
                {
                    DataItemTableView = SORTING("Document Type", "No.") WHERE("Document Type" = FILTER(Order));
                    DataItemLink = "PR No." = FIELD("No.");
                    column(PODocument_Date; "Document Date")
                    { }
                    column(Pay_to_Name; "Pay-to Name")
                    { }
                    column(PR_No_; "PR No.")
                    { }
                    dataitem("Purchase Line"; "Purchase Line")
                    {
                        DataItemLink = "Document No." = FIELD("No.");
                        DataItemTableView = SORTING("Document Type", "Document No.", "Line No.") WHERE("Document Type" = FILTER(Order), Type = const(item));

                        column(OrderITEMNo_; "No.")
                        { }
                        column(PODocument_No_; "Document No.")
                        { }

                    }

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

                    trigger OnPreDataItem();
                    begin
                        l_fncUpdateDescArray(g_txtGeneralComment, 1024);
                        SETRANGE(Number, 1, g_intDescCounter + 1);
                    end;
                }

                dataitem("Sales Line"; "Purchase Requisition Line")
                {
                    DataItemLink = "Document No." = FIELD("No.");
                    // DataItemTableView = SORTING("Document No.", "Line No.");
                    DataItemLinkReference = "Sales Header";
                    column(LineNo; "Sales Line"."Line No.")
                    {
                    }
                    // column(Type; Type)
                    // {

                    // }


                    column(g_intLineNum; g_intLineNum)
                    {
                    }
                    column(g_codItemNo; g_codItemNo)
                    {
                    }
                    column(No_; "No.")
                    { }
                    column(Description; Description)
                    {
                    }
                    column(Quantity; Quantity)
                    {
                    }
                    column(On_Hand_Balance; "On Hand Balance")
                    { }
                    column(Date_of_Require; "Date of Require")
                    { }
                    column(UnitofMeasureCode; "Unit of Measure")
                    {
                    }
                    column(Amount; Amount)
                    { }
                    column(Remarks; Remarks)
                    { }
                    column(Type; Type)
                    { }
                    column(Spec_Info; "Spec Info")
                    {

                    }
                    column(LongDesc; "Long Desc")
                    {

                    }
                    column(Description2; Description2)
                    {

                    }
                    column(CommntDesc; CommntDesc)
                    {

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
                        // column(LongDesc; LongDesc)
                        // {

                        // }
                        column(EmptyDesc; EmptyDesc)
                        {

                        }
                        column(Comments; Comments)
                        {

                        }
                        column(CommentBool; CommentBool)
                        {

                        }


                        trigger OnPreDataItem();
                        begin
                            // l_fncUpdateDescArray(g_txtDescription, 1024);
                            SETRANGE(Number, 1, 10 + 1);
                        end;
                    }

                    trigger OnAfterGetRecord();
                    var
                        Item: Record Item;
                        PurchReqLine: Record "Purchase Requisition Line";

                    begin

                        CLEAR(g_txtDescription);

                        if Type <> Type::" " then begin
                            CommentBool := true;
                        end;

                        if Type = type::Item then begin
                            g_intLineNum := g_intLineNum + 1;
                        end;

                        Item.Reset();
                        item.SetRange("No.", "No.");
                        if item.FindFirst() then begin
                            if Type = Type::Item then
                                // Description2 := Item."Description 2";
                                Description2 := Item."Detailed Description";

                            // if Item."Detailed Description" = '' then
                            //     EmptyDesc := '';

                            // end;
                            // if Type = Type::" " then
                            //     Comments := Description;
                        end;
                            PurchReqLine.Reset();
                            PurchReqLine.SetRange("Document No.", "Document No.");
                            PurchReqLine.SetRange("Document Type", "Document Type");
                            if PurchReqLine.FindFirst() then begin
                                if PurchReqLine.Type = type::" " then
                                    Comments := PurchReqLine.Description;
                            end;
                        end;

                    trigger OnPreDataItem();
                    begin
                        CLEAR(g_intLineNum);
                    end;
                }
                dataitem("Sales Comment Line"; "Sales Comment Line")
                {
                    DataItemLink = "Document Type" = FIELD("Document Type"), "No." = FIELD("No.");
                    DataItemTableView = SORTING("Document Type", "No.", "Line No.");
                    column(SalesComments; Comment)
                    {
                    }
                }


                trigger OnAfterGetRecord();
                var
                    PurchReqLine: Record "Purchase Requisition Line";
                    Items: Record Item;
                begin
                    CLEAR(g_txtCustName);
                    CLEAR(g_txtCustAddress);
                    CLEAR(g_txtPostCode);
                    CLEAR(g_txtCountry);
                    g_recCountry.RESET;
                    g_recCustomer.RESET;
                    // g_recCustomer.SETFILTER("No.", "Sell-to Customer No.");
                    PurchReqLine.Reset();
                    PurchReqLine.SetRange("Document No.", "No.");
                    PurchReqLine.SetRange("Document Type", "Document Type");
                    if PurchReqLine.FindFirst() then begin
                        // items.Reset();
                        // Items.SetRange("No.", PurchReqLine."No.");
                        // if PurchReqLine.FindFirst() then
                        //     repeat
                        //         LongDesc := Items."Detailed Description";
                        //     until PurchReqLine.Next() = 0;
                    end;
                    if g_recCustomer.FIND('-') then begin
                        g_txtCustName := g_recCustomer."Name";
                        g_txtCustAddress := g_recCustomer."Address";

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
                    // g_recSalesPerson.SETFILTER(Code, "Salesperson Code");
                    if g_recSalesPerson.FIND('-') then begin
                        g_txtSalesPerson := g_recSalesPerson."Name";
                        SalesTel := g_recSalesPerson."Phone No.";
                    end;


                    CLEAR(g_decTotalAmount);
                    g_recSalesLine.RESET;
                    g_recSalesLine.SETFILTER("Document No.", "No.");
                    g_recSalesLine.SETFILTER("Document Type", 'Order');
                    if g_recSalesLine.FIND('-') then begin
                        repeat
                            g_decTotalAmount := g_decTotalAmount + g_recSalesLine."Unit Price" * g_recSalesLine.Quantity;
                        until g_recSalesLine.NEXT = 0;
                    end;

                    Contact.Reset();
                    //  Contact.SetRange("No.", "Sales Header"."Sell-to Contact No.");
                    if Contact.FindFirst() then begin
                        ContactName := Contact.Name;
                        ContactTel := Contact."Phone No.";
                        ContactFax := Contact."Fax No.";
                    end;

                    Customer.Reset();
                    //  Customer.SetRange("No.", "Sell-to Customer No.");
                    if Customer.FindFirst() then begin
                        CustEmail := Customer."E-Mail";
                        CustFax := Customer."Fax No.";
                    end;

                    if User.Get("Sales Header".SystemCreatedBy) then
                        UserName := User."User Name";
                end;

            }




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

    var
        Description2: Text[2048];
        EmptyDesc: Text[100];
        CommentBool: Boolean;
        Comments: text[150];
        LongDesc: text[2048];
        g_recCustomer: Record Customer;
        Contact: Record Contact;
        User: Record User;
        Customer: Record Customer;
        CustEmail: Text[100];
        CustFax: Text[30];
        UserName: Text[100];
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
        ComName: Text[200];
        ComAddress: Text[100];
        ComTelFax: Text[100];
        Email: Text[30];
        HomePage: Text[200];
        BankName: Text[200];
        BankAddress: Text[100];
        SwiftCode: Text[30];
        g_recCompany: Record "Company Information";
        ACNo: Text[100];
        g_recBankAcc: Record "Vendor Bank Account";
        comFax: Code[20];
        comTel: Code[20];
        g_ShowProformaInvoice: Boolean;
        g_txtheader: Text[200];
        ACNo2: Text[100];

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
                                // g_intDescCounter+=1;
                                //g_txtDescArray[g_intDescCounter+1] := ;
                                l_intCharCounter += 1;
                                //IF l_intCharCounter2 <> 1 THEN
                                //  l_booNextLine := TRUE;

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

