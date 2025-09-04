report 50804 "Proforma Invoice"
{
    Caption = 'Proforma Invoice';
    DefaultLayout = RDLC;
    RDLCLayout = './src/RDLC/Proforma Invoice.rdlc';
    PreviewMode = PrintLayout;
    ApplicationArea = All;
    UsageCategory = ReportsAndAnalysis;

    dataset
    {
        dataitem("Company Information"; "Company Information")
        {
            DataItemTableView = SORTING("Primary Key");

            column(Picture_CompanyInformation; "Company Information".Picture)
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
            dataitem("Sales Header"; "Booking Header_POC-Log_Shp")
            {
                // DataItemTableView = SORTING("Document Type", "No.") ORDER(Ascending) WHERE("Document Type" = CONST(Order));
                RequestFilterFields = "Booking No.";
                column(No_SalesHeader; "Sales Header"."Booking No.")
                {
                }
                column(OrderDate_SalesHeader; "Sales Header"."Booking Date")
                {
                }
                column(Incoterm_Destination; "Incoterm Destination")
                {

                }

                column(Port_of_Loading; "Port of Loading")
                { }
                column(Port_of_Discharge; "Port of Discharge")
                { }
                column(Port_of_Discharge_2; "Port of Discharge 2")
                { }
                column(Final_Destination; "Final Destination")
                { }
                column(Vessel_Closing_Rmks__ETD_date_; "Vessel Closing Rmks (ETD date)")
                { }
                column(Feeder_Vessel; "Feeder Vessel")
                { }
                column(DueDate_SalesHeader; Cust_PostCode)
                {
                }
                column(CurrencyCode_SalesHeader; Cust_PostCode)
                {
                }
                column(SelltoCustomerName_SalesHeader; Cust_PostCode)
                {
                }
                column(SelltoAddress_SalesHeader; Cust_PostCode)
                {
                }
                column(ShiptoName_SalesHeader; Cust_PostCode)
                {
                }
                column(ShiptoAddress_SalesHeader; Cust_PostCode)
                {
                }
                column(ShiptoName2_SalesHeader; Cust_PostCode)
                {
                }
                column(ShiptoAddress2_SalesHeader; Cust_PostCode)
                {
                }
                column(i_Address; i_Address)
                {
                }
                column(SelltoContact_SalesHeader; Cust_PostCode)
                {
                }
                column(PaymentTerm; PaymentTerm)
                {
                }
                column(l_txtgenComm; l_txtgenComm)
                {
                }
                column(l_txtRemarks; Cust_PostCode)
                {
                }
                column(Cust_City; Cust_City)
                {
                }
                column(SelltoCustomerNo_SalesHeader; Cust_PostCode)
                {
                }
                column(Cust_Country; Cust_Country)
                {
                }
                column(Cust_PostCode; Cust_PostCode)
                {
                }
                column(Cust_FaxCode; Cust_FaxCode)
                {
                }
                column(Cust_FaxNo; Cust_FaxNo)
                {
                }

                column(shopCode; shopCode)
                {
                }
                column(i_No; i_No)
                {
                }

                column(CurrencyText; CurrencyText)
                { }
                column(Ship_to_Party;"Ship to Party"){
                    
                }
                dataitem("Sales Line"; "SalesCall-offHdr_POC-Log_Shp")
                {
                    DataItemLink = "Booking No." = FIELD("Booking No.");
                    DataItemLinkReference = "Sales Header";
                    //  DataItemTableView = SORTING("Document Type", "Document No.", "Line No.") ORDER(Ascending);
                    column(Document_No_; "Booking No.")
                    { }
                    column(Sales_Order_No_; "Sales Order No.")
                    { }
                    column(Tariff_No__HS_Code; Description)
                    { }
                    column(Description_SalesLine; "Sales Line".Description)
                    {
                    }
                    column(Description2_SalesLine; "Sales Line"."Description 2")
                    {
                    }
                    column(HS_Code; "HS Code")
                    { }
                    column(Amount_SalesLine; (unitPrice * "Sales Line".Quantity))
                    {
                    }
                    column(Pos; Pos)
                    {
                    }
                    column(UnitPrice_SalesLine; unitPrice)
                    {
                    }
                    column(Quantity_SalesLine; "Sales Line".Quantity)
                    {
                    }
                    column(No_SalesLine; "Sales Line"."Sales Order No.")
                    {
                    }
                    column(RefNo; RefNo)
                    {
                    }
                    column(LineDiscount_SalesLine; "Sales Line".Quantity)
                    {
                    }
                    column(family; family)
                    {
                    }
                    column(TotalAmount; TotalAmount)
                    {
                    }
                    column(series; series)
                    {
                    }

                    column(CustPositionNo; '')
                    {
                    }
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
                    column(ItemReferenceDesc; ItemReferenceDesc)
                    {

                    }

                    trigger OnAfterGetRecord();
                    var
                        SalesLine: Record "Sales Line";
                        ItemReference: Record "Item Reference";
                    begin
                        Clear(Amount);
                        Clear(unitPrice);
                        SalesLine.Reset();
                        SalesLine.SetCurrentKey("Document Type", "Document No.", "Line No.");
                        SalesLine.SetRange("Document Type", SalesLine."Document Type"::Order);
                        SalesLine.SetRange("Document No.", "Sales Line"."Sales Order No.");
                        SalesLine.SetRange("Line No.", "Sales Line"."Sales Line No.");
                        if SalesLine.FindFirst() then
                            unitPrice := SalesLine."Unit Price";


                        SalesCalloffHdr_POCLog_Shp.Reset();
                        SalesCalloffHdr_POCLog_Shp.SetRange("Call-off ID", SalesLine."Call-Off No");
                        if SalesCalloffHdr_POCLog_Shp.FindFirst() then begin
                            ShipToAddr[1] := SalesCalloffHdr_POCLog_Shp."Ship To";
                            ShipToAddr[2] := "Address 2";
                            ShipToAddr[3] := City;
                            // ShipToAddr[4] := State; //blocked code
                            ShipToAddr[5] := Postcode;
                        end;

                        ItemReference.Reset();
                        ItemReference.SetRange("Item No.", "Item No. ");
                        if ItemReference.FindFirst() then begin
                            ItemReferenceDesc := ItemReference.Description;
                        end;


                        // TotalAmount := Quantity * "Unit Price";

                    end;

                    trigger OnPreDataItem();
                    begin
                        Pos := 0;
                        TotalAmount := 0;
                    end;
                }

                trigger OnAfterGetRecord();
                begin


                    CurrencyText := 'USD';




                    i_Address := '';
                    g_recCustomer.RESET;
                    // g_recCustomer.SETRANGE("No.", "Sell-to Customer No.");
                    if g_recCustomer.FIND('-') then begin
                        i_Address := g_recCustomer."Address";
                        shopCode := g_recCustomer."No.";
                        Cust_City := g_recCustomer.City;
                        //Cust_Country := g_recCustomer."Country";
                        Cust_PostCode := g_recCustomer."Post Code";
                        Cust_FaxCode := g_recCustomer."Fax No.";
                        Cust_FaxNo := g_recCustomer."Fax No.";
                        Cust_Country := '';

                    end;





                    //  FormatAddr.SalesHeaderShipTo(ShipToAddr, CustAddr, "Sales Header");
                end;

                trigger OnPreDataItem();
                begin
                    g_decAutoTotal := 0;
                end;
            }

            trigger OnAfterGetRecord();
            begin

            end;
        }
    }

    requestpage
    {

        layout
        {
            area(content)
            {
                field("Hide Company Logo"; title)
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
        ItemReferenceDesc: code[50];
        GLSetup: Record "General Ledger Setup";
        SalesCalloffHdr_POCLog_Shp: Record "SalesCall-offHdr_POC-Log_Shp";
        l_txtgenComm: Text[200];
        Amount: Decimal;
        unitPrice: Decimal;
        l_txtRemarks: Text[250];
        CurrencyText: Text[30];
        FormatAddr: Codeunit "Format Address";
        ShipToAddr: array[8] of Text[100];
        CustAddr: array[8] of Text[100];
        g_recPaymentTerms: Record "Payment Terms";
        PaymentTerm: Text[100];
        g_recCustomer: Record Customer;
        Cust_City: Code[50];
        Cust_Country: Text[20];
        Cust_PostCode: Code[20];
        Cust_FaxCode: Code[10];
        Cust_FaxNo: Code[20];
        g_recCountryRegion: Record "Country/Region";
        Pos: Integer;
        g_rptCheck: Report Check;
        g_decAutoTotal: Decimal;
        g_recSaleLine: Record "Sales Line";
        g_recPostCode: Record "Post Code";
        County: Code[20];
        g_recItem: Record Item;
        RefNo: Code[20];
        i_Address: Text[250];
        g_recDefaultDimension: Record "Default Dimension";
        family: Text[20];
        TotalAmount: Decimal;
        series: Text[50];
        shopCode: Code[10];
        g_recReservationEntry: Record "Reservation Entry";
        CaseNo: Code[20];
        g_recDimensionValue: Record "Dimension Value";
        i_No: Code[30];
        i: Integer;
        title: Boolean;


}

