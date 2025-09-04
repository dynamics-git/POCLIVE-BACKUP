report 60114 "Do Unbilled"
{
    Caption = 'Do Unbilled';
    DefaultLayout = RDLC;
    RDLCLayout = './src/RDLC/Do Unbilled.rdlc';
    ApplicationArea = All;
    UsageCategory = ReportsAndAnalysis;

    dataset
    {
        dataitem("Company Information"; "Company Information")
        {
            DataItemTableView = sorting("Primary Key");
            column(COMPANYNAME; COMPANYNAME)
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
            column(Picutre; "Company Information".Picture)
            {
            }
            dataitem("Sales Line"; "Sales Line")
            {
                DataItemTableView = sorting("Document No.") where(Type = filter('Item'), "Document Type" = filter('Order'));
                column(Gross_Weight; "Gross Weight") { }
                column(Document_No_; "Document No.") { }
                column(Requested_Delivery_Date; "Requested Delivery Date") { }
                column(Blanket_Order_No_; "Blanket Order No.") { }
                column(No_; "No.") { }
                column(Description; Description) { }
                column(Qty__Shipped__Base_; Qtyshipped) { }
                column(CustName; CustName) { }
                column(Unit_Price; "Unit Price") { }
                column(Shipment_Method_Code; "Shipment Method Code") { }
                column(IncoDest; IncoDest) { }
                column(IncoYear; IncoYear) { }
                column(Currency_Code; "Currency Code") { }
                column(CurrRate; CurrRate) { }
                column(SobDate; SobDate) { }
                column(Start_Date; "Start Date") { }
                column(End_Date; "End Date") { }
                column(IncoCode; IncoCode) { }
                column(Quantity_Invoiced; "Quantity Invoiced") { }

                column(TicketNo; TicketNo) { }
                column(ExtDocNo; ExtDocNo) { }
                trigger OnPreDataItem()
                begin
                    "Sales Line".SetRange("Posting Date", "Start Date", "End Date");
                end;

                trigger OnAfterGetRecord()
                var
                    CompInfo: Record "Company Information";
                    Customer: Record Customer;
                    Country3: Record "Country/Region";
                    Sheader: Record "Sales Header";
                    booking: Record "Booking Header_POC-Log_Shp";
                    StpLine: Record "Sales_Trip_Planner_POC-Log_Shp";
                    UOMtable: Record "Item Unit of Measure";

                begin
                    CurrRate := 0;
                    Qtyshipped := 0;
                    TicketNo := '';
                    StpLine.Reset();
                    StpLine.SetRange("Sales Order No.", "Document No.");
                    StpLine.SetRange("Sales Order Line No.", "Line No.");
                    if StpLine.FindFirst() then begin
                        TicketNo := StpLine."WB Ticket No.";
                    end;

                    UOMtable.Reset();
                    UOMtable.SetRange("Item No.", "No.");
                    if UOMtable.FindFirst() then begin
                        repeat
                            if UOMtable.Code = 'MT' then
                                Qtyshipped := "Qty. Shipped (Base)" / UOMtable."Qty. per Unit of Measure";
                        until UOMtable.Next() = 0;
                    end;

                    booking.Reset();
                    booking.SetRange("Sales Order No.", "Document No.");
                    booking.SetRange("Blanket Sales Order No.", "Blanket Order No.");
                    if booking.FindFirst() then begin
                        SobDate := booking."Ship On Board (SOB) Date";
                    end;
                    Sheader.Reset();
                    Sheader.SetRange("No.", "Document No.");
                    if Sheader.FindFirst() then begin
                        IncoDest := Sheader."Incoterm Destination";
                        IncoYear := Sheader."Incoterm Year";
                        IncoCode := Sheader."Shipment Method Code";
                        ExtDocNo := Sheader."External Document No.";
                        if Sheader."Currency Code" = '' then
                            CurrRate := 1;
                        if Sheader."Currency Code" <> '' then
                            CurrRate := 1 / Sheader."Currency Factor";

                    end;
                    Customer.Reset();
                    Customer.SetRange("No.", "Sell-to Customer No.");
                    if Customer.FindFirst() then begin
                        CustName := Customer.Name;
                        Custadd1 := Customer.Address;
                        CustAdd2 := Customer."Address 2";
                        Custpost := Customer."Post Code";
                        custtel := Customer."Phone No.";
                        Custfax := customer."Fax No.";
                        custCity := Customer.City;
                        country3.Reset();
                        Country3.SetRange(Code, Customer."Country/Region Code");
                        if country3.FindFirst() then
                            CustCountry := country3.Name;
                    end;
                end;
            }
        }
    }

    requestpage
    {
        AboutTitle = 'Teaching tip title';
        AboutText = 'Teaching tip content';
        SaveValues = true;
        layout
        {
            area(Content)
            {
                group("Date Filter")
                {

                    field("Start Date"; "Start Date")
                    {
                        ApplicationArea = all;
                        ShowMandatory = true;
                        // ClosingDates = true;
                    }
                    field("End Date"; "End Date")
                    {
                        ApplicationArea = all;
                        ShowMandatory = true;
                        Visible = true;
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
        ExtDocNo: code[35];
        IncoCode: code[10];
        Qtyshipped: Decimal;
        TicketNo: code[20];
        SobDate: Date;
        CurrRate: Decimal;
        IncoDest: code[50];
        IncoYear: Text[50];
        QtyLoaded: Decimal;
        CustName: Text[100];
        custcity: text[30];
        CustCountry: Text[50];
        NewValueShpmt: Decimal;
        PortDiscDesc: text[50];
        PortDiscCount: text[50];
        PortLoadCount: text[50];
        PortLoadDesc: Text[50];
        Custadd1: text[100];
        CustAdd2: text[50];
        Custpost: code[20];
        custtel: text[30];
        Custfax: text[30];
        vendName: Text[100];
        AmtOrdExl: Decimal;
        RecDesc: Text[100];
        RecUom: Text[50];
        RecPoPrice: Decimal;
        RecQty: Decimal;
        SuppName: Text[100];
        BusDim: code[20];
        ProdDim: code[20];
        "Start Date": Date;
        "End Date": Date;

}