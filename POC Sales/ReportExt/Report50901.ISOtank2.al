report 50901 "Isotank 2"
{
    Caption = 'Isotank 2';
    DefaultLayout = RDLC;
    RDLCLayout = './src/RDLC/Isotank2.rdlc';
    PreviewMode = PrintLayout;
    ApplicationArea = All;
    UsageCategory = ReportsAndAnalysis;

    //04-06-25 TDD signed by the client // TMY / ADARSH

    dataset
    {
        dataitem("Company Information"; "Company Information")
        {
            DataItemTableView = SORTING("Primary Key");

            column(Picture_CompanyInformation; "Company Information".Picture)
            {
            }
            column(EXEMPTION_CERTIFICATE_NO; "EXEMPTION CERTIFICATE NO")
            {

            }
            column(RSPO_Certificate_Expiry_Date; "RSPO Certificate Expiry Date")
            {

            }
            column(Post_Code; "Post Code") { }
            column(RSPO_Certificate_Name; "RSPO Certificate Name")
            {

            }
            column(RSPO_Certificate_Number; "RSPO Certificate Number")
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
            column(Industrial_Classification; "Industrial Classification") { }
            column(Registration_No_; "Registration No.") { }
            column(CountryName; CountryName) { }
            column(Home_Page; "Home Page")
            { }
            column(InsuranceNew; InsuranceNew) { }

            dataitem("Sales Header"; "Booking Header_POC-Log_Shp")
            {
                // DataItemTableView = SORTING("Document Type", "No.") ORDER(Ascending) WHERE("Document Type" = CONST(Order));
                RequestFilterFields = "Booking No.";
                column(No_SalesHeader; "Sales Header"."Booking No.")
                {
                }
                column(Shipping_Method; "Shipping Method")
                {

                }
                column(Ship_To; "Ship To") { }
                column(Ship_to_Address_2; "Ship to (Address 2)") { }
                column(Ship_to_post; "Ship to post") { }
                column(Ship_to_City; "Ship to City") { }
                column(Ship_to_country; "Ship to country") { }
                column(OrderDate_SalesHeader; "Sales Header"."Booking Date")
                {
                }
                column(Total_No__of_Equipments_Trips; "Total No. of Equipments/Trips") { }

                column(Incoterm_Destination; "Incoterm Destination")
                {

                }
                // TMY Adarsh // 9-5-24
                column(Carrier_Booking_No_; "Carrier Booking No.")
                {

                }
                column(Agent_Booking_No_; "Agent Booking No.")
                {

                }

                // TMY Adarsh // 9-5-24



                column(Port_of_Loading; "Port of Loading")
                { }
                column(Port_of_Discharge; PortOfDischarge2)
                { }
                // column(Port_of_Discharge_2; "Port of Discharge 2")
                // { }
                column(Final_Destination; "Final Destination")
                { }
                column(Vessel_Closing_Rmks__ETD_date_; "Vessel Closing Rmks (ETD date)")
                { }
                column(Feeder_Vessel; "Feeder Vessel")
                { }
                column(DueDate_SalesHeader; Cust_PostCode)
                {
                }
                column(Vessel_Closing__Port_System_; "Vessel Closing (Port System)")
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
                column(newTotal; newTotal)
                {

                }
                column(Ship_to_Party; ShipToName)
                {

                }

                column(Insurance; Insurance)
                {

                }
                column(FinaDestCounty2; FinaDestCounty2)
                {

                }
                column(FinaDestCounty; FinaDestCounty)
                {

                }
                column(PortCountry; PortCountry)
                {

                }
                column(PortDiscCountry; PortDiscCountry)
                {

                }
                column(IncotermCountry2; IncotermCountry2)
                {

                }
                column(PortOfLoading2; PortOfLoading2)
                {

                }
                column(OceanFreight; "Ocean Freight" * "Total No. of Equipments/Trips")
                {

                }
                column(qtyloaded; StpTotal) { }
                dataitem("Sales_Trip_Planner_POC-Log_Shp"; "Sales_Trip_Planner_POC-Log_Shp")
                {
                    DataItemLink = "Booking No." = field("Booking No.");
                    // DataItemLinkReference = "Sales Header";
                    column(Booking_No_; "Booking No.") { }
                    column(Call_Off_No_; "Call-Off No.") { }

                    column(No__of_Pallets; "No. of Pallets")
                    {

                    }
                    column(Equipment_Type2; "Equipment Type") { }
                    column(Seal_No_; "Seal No.")
                    {

                    }
                    column(Vehicle_Equipment_No_; "Vehicle/Equipment No.")
                    {

                    }
                    column(Equipment_Type; "Equipment Type")
                    {

                    }
                    column(No__of_Packages; "No. of Packages")
                    {

                    }
                    column(Gross_Weight; GrossW)
                    {

                    }
                    column(GrossTotal; GrossTotal) { }
                    column(PalletTotal; PalletTotal) { }
                    column(PackTotal; PackTotal) { }
                    column(TripEquip; TripEquip) { }
                    column(NewtotalNew; NewtotalNew) { }
                    column(newpack; newpack) { }
                    column(newPalet; newPalet) { }
                    column(CurrencyCode; CurrencyCode) { }
                    column(NetW; "Quantity Loaded" * UOMQTY) { }
                    column(netWtotal; netWtotal) { }

                    trigger OnAfterGetRecord()
                    var
                        salestrip: Record "Sales_Trip_Planner_POC-Log_Shp";
                        salestrip2: Record "Sales_Trip_Planner_POC-Log_Shp";
                        Uom: Record "Item Unit of Measure";

                    begin
                        if "Currency Code" = '' then
                            CurrencyCode := 'MYR'
                        else
                            CurrencyCode := "Currency Code";
                        GrossW := 0;
                        Pack := 0;
                        Pallet := 0;
                        newpack := 0;
                        newPalet := 0;
                        NetW := 0;
                        // qtyloaded := 0;
                        // StpTotal := 0;
                        GrossTotal := 0;
                        // PackTotal := 0;
                        // PalletTotal := 0;
                        if Uom.Get("Item no.", "Unit of Measure Code") then
                            UOMQTY := UOM."Qty. per Unit of Measure";
                        case "Equipment Type" of
                            "Equipment Type"::"20ft GP",
                            "Equipment Type"::"40ft GP",
                            "Equipment Type"::"40ft HC":
                                GrossW += "PPD Est Gross Weight";

                            "Equipment Type"::"20ft Isotank",
                            "Equipment Type"::"20ft Isotank by road":
                                GrossW += "Quantity Loaded" * UOMQTY + "Equipment Tare Weight(kg)";

                            "Equipment Type"::"20ft Flexibag":
                                GrossW += "Quantity Loaded" * UOMQTY + "Flexibag Tare Weight";
                        end;
                        GrossTotal += GrossW;
                    end;

                    trigger OnPostDataItem()
                    begin

                    end;



                }
                dataitem("Sales Line"; "SalesCall-offHdr_POC-Log_Shp")
                {
                    DataItemLink = "Booking No." = FIELD("Booking No.");
                    // DataItemLinkReference = "Sales Header";
                    //  DataItemTableView = SORTING("Document Type", "Document No.", "Line No.") ORDER(Ascending);
                    column(Document_No_;
                    "Booking No.")
                    { }
                    column(Call_off_ID; "Call-off ID") { }
                    column(Contract_Blanket_Order_No_; "Contract/Blanket Order No.") { }
                    column(Sales_Order_No_; "Sales Order No.")
                    { }
                    column(Tariff_No__HS_Code; Description)
                    { }
                    column(Description_SalesLine; "Sales Line".Description)
                    {
                    }
                    column(Description2_SalesLine; "Sales Line"."Packing Description")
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
                    column(Quantity; Quantity)
                    {

                    }
                    column(UnitPrice_SalesLine; NewUnit)
                    {
                    }
                    column(Quantity_SalesLine; "Sales Line".Quantity)
                    {
                    }
                    column(insuranceValue; insuranceValue)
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

                    // TMY / ADARSH / 28-5-24

                    column(Address_Shipto; "Address 2")
                    {

                    }

                    column(CityShip; City)
                    {

                    }
                    column(Postcode; Postcode)
                    {

                    }




                    // TMY / ADARSH / 28-5-24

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
                    column(CertNo; CertNo)
                    {

                    }
                    column(certDate; certDate)
                    {

                    }
                    column(ShpMethCode; ShpMethCode)
                    {

                    }
                    column(PortOfLoading; PortOfLoading)
                    {

                    }

                    column(ItemDescription; ItemDescription)
                    {

                    }
                    column(IncotermCountry; IncotermCountry)
                    {

                    }

                    column(PortOfDischarge2; PortOfDischarge2)
                    {

                    }
                    column(Port_of_Discharge_2; "Port of Discharge 2")
                    {

                    }
                    column(Inco_Dest; "Inco Dest")
                    {

                    }
                    column(totalAmountNew; totalAmountNew)
                    {

                    }
                    column(NoInsurance; NoInsurance)
                    {

                    }
                    column(TotalSalesTripQty; TotalSalesTripQty)
                    {

                    }

                    column(NotTripPlan; NotTripPlan)
                    {

                    }
                    column(Rspo; Rspo) { }
                    // column(Insurance; Insurance)
                    // {

                    // }
                    column(EquipmentNo; EquipmentNo) { }
                    column(Number_of_Equipment; "Number of Equipment") { }
                    column(SealNo; SealNo) { }
                    column(packages; packages) { }
                    column(EqType; EqType) { }
                    column(Palets; Palets) { }
                    // column(GrossW; GrossW) { }
                    column(sameEquip; sameEquip) { }
                    column(BookingStp; BookingStp) { }
                    column(ItemDim; ItemDim) { }
                    column(NewUnit;NewUnit){}

                    dataitem(Packings; Packings)
                    {
                        DataItemLink = Code = field("Packing Types");
                        // DataItemLinkReference = "Sales_Trip_Planner_POC-Log_Shp";

                        column(Insurance__; "Insurance %")
                        {

                        }

                    }


                    trigger OnAfterGetRecord();
                    var
                        SalesLine: Record "Sales Line";
                        salesheader: Record "Sales Header";
                        Port_poc: Record "Port_POC-Log_Shp";
                        Itemreference: Record "Item Reference";
                        CountryRegion: Record "Country/Region";
                        FreightTable: Record "FreightComparison_POC-Log_Shp";
                        Shipmethod: Record "Shipment Method";
                        salestrip: Record "Sales_Trip_Planner_POC-Log_Shp";
                        STPLine: Record "Sales_Trip_Planner_POC-Log_Shp";
                        PackingList: Record Packings;
                        STP: Record "Sales_Trip_Planner_POC-Log_Shp";
                        newCall: Record "SalesCall-offHdr_POC-Log_Shp";
                        newstp: Record "Sales_Trip_Planner_POC-Log_Shp";
                        calloff: Record "SalesCall-offHdr_POC-Log_Shp";
                        book: Record "Booking Header_POC-Log_Shp";
                        Dimension: record "Default Dimension";
                        DimensionValue: Record "Dimension Value";
                        Items: Record Item;
                        shipment: Record "Shipment Method";
                    begin
                        sameEquip := false;
                        ItemDim := '';
                        // EquipmentNo := '';
                        NoInsurance := 'No Insurance';
                        today := System.Today();
                        NotTripPlan := false;
                        TotalSalesTripQty := 0;
                        Clear(Amount);
                        Clear(unitPrice);
                        Clear(insuranceValue);
                        Clear(PackingInsu);
                        // insurance calculation changed
                        PackingList.Reset();
                        PackingList.SetRange(Code, "Packing Types");
                        if PackingList.FindFirst() then
                            if PackingList."Insurance Applicable" = true then begin
                                PackingInsu := PackingList."Insurance %";
                                stp.Reset();
                                stp.SetRange("Call-Off No.", "Call-off ID");
                                if stp.FindFirst() then begin
                                    unitPrice := STP."Unit cost"; // take from salestrip "unit cost" findfirst
                                    insuranceValue := Round(unitPrice * TotalAmount) * (110 / 100) * (PackingInsu / 100);
                                    // repeat
                                    //     TotalSalesTripQty += STP."Quantity Loaded";
                                    // until STP.Next() = 0;
                                    // totalAmountNew := unitPrice * TotalSalesTripQty; // and quantity is the sum of all the quantity loaded from sales calloff.
                                    // NewtotalNew += totalAmountNew;

                                    Dimension.Reset();
                                    Dimension.SetRange("No.", "Item No. ");
                                    if Dimension.FindFirst() then begin
                                        repeat
                                            if Dimension."Dimension Code" = 'PRODUCTGRP' then begin
                                                DimensionValue.Reset();
                                                DimensionValue.SetRange(Code, Dimension."Dimension Value Code");
                                                if DimensionValue.FindFirst() then
                                                    ItemDim := DimensionValue.Name;
                                            end;
                                        until Dimension.next = 0;

                                    end;
                                end;
                                
                            end;
                            salestrip.Reset();
                                salestrip.setrange("Call-Off No.", "Call-Off ID");
                                if salestrip.FindFirst() then begin
                                    newUnit := salestrip."Unit Cost";
                                    repeat
                                        TotalSalesTripQty += salestrip."Quantity Loaded";
                                    until salestrip.Next() = 0;
                                    totalAmountNew := newUnit * TotalSalesTripQty; // and quantity is the sum of all the quantity loaded from sales calloff.
                                    NewtotalNew += totalAmountNew;
                                end;

                        SalesCalloffHdr_POCLog_Shp.Reset();
                        SalesCalloffHdr_POCLog_Shp.SetRange("Call-off ID", SalesLine."Call-Off No");
                        if SalesCalloffHdr_POCLog_Shp.FindFirst() then begin
                            ShipToAddr[1] := SalesCalloffHdr_POCLog_Shp."Ship To";
                            ShipToAddr[2] := "Address 2";
                            ShipToAddr[3] := City;
                            // ShipToAddr[4] := State; //blocked code
                            ShipToAddr[5] := Postcode;

                        end;

                        Port_poc.Reset();
                        Port_poc.SetRange(Code, "Incoterm Destination");
                        if Port_poc.FindFirst() then
                            "Inco Dest" := Port_poc.Description;

                        CountryRegion.Reset();
                        CountryRegion.SetRange(code, Port_poc.Country);
                        if CountryRegion.FindFirst() then begin
                            IncotermCountry := CountryRegion.Name;
                        end;
                        Itemreference.Reset();
                        Itemreference.SetRange("Item No.", "Item No. ");
                        if Itemreference.FindFirst() then begin
                            ItemDescription := Itemreference.Description;
                        end;
                        Shipmethod.Reset();
                        Shipmethod.SetRange(Code, "Shipment Method Code");
                        if Shipmethod.FindFirst() then begin
                            if Shipmethod."Is Incoterm" = true then
                                NoInsurance := '';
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
                var
                    salesheader: Record "Sales Header";
                    Bookingheader: record "Booking Header_POC-Log_Shp";
                    FreightTable: Record "FreightComparison_POC-Log_Shp";
                    Calender: record "Customized Calendar Change";
                    count: Integer;
                    salestrip: Record "Sales_Trip_Planner_POC-Log_Shp";
                    StpLine: Record "Sales_Trip_Planner_POC-Log_Shp";
                    SalesLine: Record "Sales Line";
                    // salesheader: Record "Sales Header";
                    Port_poc: Record "Port_POC-Log_Shp";
                    Itemreference: Record "Item Reference";
                    CountryRegion: Record "Country/Region";
                    PackingList: Record Packings;
                    shipment: Record "Shipment Method";
                    CallOFf: Record "SalesCall-offHdr_POC-Log_Shp";
                    packing: Record Packings;


                // BaseCalCode: code[20];
                begin
                    qtyXunit := 0;
                    qtyloadedtotal := 0;
                    if "Ship to Party" = '' then begin
                        ShipToName := "Customer Name";
                    end
                    else
                        ShipToName := "Ship to Party";
                    CallOFf.Reset();
                    CallOFf.SetRange("Booking No.", "Booking No.");
                    if CallOFf.Findfirst() then begin
                        repeat
                            Clear(totalQty);
                            shipment.Reset();
                            shipment.SetRange(Code, CallOFf."Shipment Method Code");
                            if shipment.FindFirst() then
                                if shipment."Insurance Premium Applicable" = true then begin
                                    salestrip.Reset();
                                    salestrip.SetRange("Call-Off No.", CallOFf."Call-off ID");
                                    if salestrip.FindFirst() then begin
                                        NewUnit := salestrip."Unit Cost";
                                        repeat
                                            totalQty += salestrip."Quantity Loaded";
                                        until salestrip.Next() = 0;
                                        packing.Reset();
                                        packing.SetRange(Code, CallOFf."Packing Types");
                                        if packing.FindFirst() then
                                            InsuranceNew += totalQty * 0.011 * packing."Insurance %" * newUnit;
                                    end;
                                end;
                        until CallOFf.Next() = 0;
                    end;

                    Port_poc.Reset();
                    Port_poc.SetRange(Code, "Incoterm Destination");
                    if Port_poc.FindFirst() then
                        IncotermCountry2 := Port_poc.Description;
                    Port_poc.Reset();
                    Port_poc.SetRange(Code, "Port of Loading");
                    if Port_poc.FindFirst() then
                        PortOfLoading2 := Port_poc.Description;
                    CountryRegion.Reset();
                    CountryRegion.SetRange(code, Port_poc.Country);
                    if CountryRegion.FindFirst() then begin
                        PortCountry := CountryRegion.Name;
                    end;
                    Port_poc.Reset();
                    Port_poc.SetRange(Code, "Port of Discharge");
                    if Port_poc.FindFirst() then
                        PortOfDischarge2 := Port_poc.Description;
                    CountryRegion.Reset();
                    CountryRegion.SetRange(code, Port_poc.Country);
                    if CountryRegion.FindFirst() then begin
                        PortDiscCountry := CountryRegion.Name;
                    end;
                    Port_poc.Reset();
                    Port_poc.SetRange(Code, "Final Destination");
                    if Port_poc.FindFirst() then
                        FinaDestCounty2 := Port_poc.Description;
                    CountryRegion.Reset();
                    CountryRegion.SetRange(code, Port_poc.Country);
                    if CountryRegion.FindFirst() then begin
                        FinaDestCounty := CountryRegion.Name;
                    end;
                    count := 0;
                    // VesselClosing := system.Today();
                    VesselClosing := "Vessel Closing (Port System)";
                    WorkDate := System.WorkDate();

                    Duration := (VesselClosing - WorkDate);
                    if Duration < -4 then Error('The vessel closing date exceeds the work date by 4 days : %1 - %2 = %3 days', VesselClosing, WorkDate, Duration);

                    Bookingheader.Reset();
                    Bookingheader.SetRange("Sales Order No.", "Sales Header"."Sales Order No.");
                    if Bookingheader.FindFirst() then
                        salesheader.Reset();
                    salesheader.SetRange("No.", Bookingheader."Sales Order No.");
                    if salesheader.FindFirst() then begin
                        CertNo := salesheader."RSPO Certification No.";
                        certDate := salesheader."RSPO Expiry Date";
                        if salesheader."Currency Code" = '' then begin
                            CurrencyCode := 'MYR';
                        end
                        else
                            CurrencyCode := salesheader."Currency Code";

                    end;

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
                    Palets := 0;
                    packages := 0;
                    GrossW := 0;
                end;

            }
            trigger OnAfterGetRecord()
            var
                CompInfo: Record "Company Information";
                Customer: Record Customer;
                Country3: Record "Country/Region";
            begin
                country3.Reset();
                Country3.SetRange(Code, "Country/Region Code");
                if country3.FindFirst() then
                    CountryName := country3.Name;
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
    trigger OnPostReport()
    var
        ISO: Report "Isotank 2";
    begin
        ISO.Run();
    end;

    var
        NewUnit: Decimal;
        totalQty: Decimal;
        ShipToName: Text[100];
        UOMQTY: Decimal;
        ItemDim: code[100];
        netWtotal: Decimal;
        StpQtyLoaded: Decimal;
        qtyXunit: Decimal;
        StpTotal: Decimal;
        totalFinal: Decimal;
        qtyloadedtotal: Decimal;
        qtyloaded: Decimal;
        newPalet: Integer;
        newpack: Integer;
        NewtotalNew: Decimal;
        CountryName: Text[50];
        TripEquip: Integer;
        PackingInsu: Decimal;
        GrossTotal: Decimal;
        PackTotal: Decimal;
        PalletTotal: Decimal;
        Pack: Decimal;
        Gross: Decimal;
        NetW: Decimal;
        Pallet: Decimal;
        BookingStp: Code[20];
        sameEquip: Boolean;
        EqType: Text;
        EquipmentNo: code[20];
        SealNo: Code[100];
        InsuranceNew: decimal;
        // Insurance: decimal;
        "Inco Dest": code[30];
        NotTripPlan: Boolean;

        TotalSalesTripQty: Decimal;
        FinalDate: Integer;
        NewStr: text[50];
        DurationStr: text[100];
        Days: text[20];
        Duration: Integer;
        WorkDate: Date;
        VesselClosing: Date;

        today: Date;

        Palets: Integer;
        packages: Integer;
        GrossW: Integer;
        newTotal: Decimal;

        NoInsurance: Text[20];
        totalAmountNew: Decimal;
        CurrencyCode: code[20];
        insuranceValue: Decimal;
        // OceanFreight: Decimal;
        IncotermCountry2: code[50];
        FinaDestCounty2: code[50];
        PortOfDischarge2: code[50];

        PortOfLoading2: code[50];


        IncotermCountry: code[50];
        ItemDescription: text[100];
        FinaDestCounty: code[50];
        PortDiscCountry: code[50];
        PortCountry: code[50];
        PortOfDischarge: code[50];
        PortOfLoading: code[50];
        ShpMethCode: code[50];
        CertNo: Code[50];
        certDate: Date;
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
        Cust_Country: Text[50];
        Cust_PostCode: Code[50];
        Cust_FaxCode: Code[10];
        Cust_FaxNo: Code[50];
        g_recCountryRegion: Record "Country/Region";
        Pos: Integer;
        g_rptCheck: Report Check;
        g_decAutoTotal: Decimal;
        g_recSaleLine: Record "Sales Line";
        g_recPostCode: Record "Post Code";
        County: Code[50];
        g_recItem: Record Item;
        RefNo: Code[20];
        i_Address: Text[250];
        g_recDefaultDimension: Record "Default Dimension";
        family: Text[50];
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
