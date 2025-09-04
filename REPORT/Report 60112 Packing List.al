report 60112 "Packing List"
{
    Caption = 'Packing List';
    DefaultLayout = RDLC;
    RDLCLayout = './src/RDLC/Packing List.rdlc';
    //PreviewMode = PrintLayout;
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
            column(Post_Code; "Post Code") { }
            column(CustEmail; CustEmail) { }
            column(Industrial_Classification; "Industrial Classification") { }
            column(Registration_No_; "Registration No.") { }
            column(CountryName; CountryName) { }

            // column(RSPO_Certificate_Number; "RSPO Certificate Number") { }
            // column(RSPO_Certificate_Expiry_Date; "RSPO Certificate Expiry Date") { }

            // column(Home_Page; "Home Page")
            // { }

            column(Picutre; "Company Information".Picture)
            {
            }
            dataitem("Booking Header_POC-Log_Shp"; "Booking Header_POC-Log_Shp")
            {
                column(Vessel_Name; "Vessel Name")
                {
                }
                column(TotalGross; TotalGross) { }
                column(TotalNet; TotalNet) { }
                column(TotalTare; TotalTare) { }
                column(Customer_No_; "Customer No.") { }
                column(Feeder_Vessel; "Feeder Vessel") { }
                column(Mother_Vessel; "Mother Vessel") { }
                column(Bill_of_Lading_Number; "Bill of Lading Number") { }
                column(CustName; CustName) { }
                column(Custadd1; Custadd1) { }
                column(CustAdd2; CustAdd2) { }
                column(Custpost; Custpost) { }
                column(custtel; custtel) { }
                column(Custfax; Custfax) { }
                column(custcity; custcity) { }
                column(CustCountry; CustCountry) { }
                column(Number_of_Equipment; "Number of Equipment") { }
                column(Equipment_Type; "Equipment Type") { }
                column(Ship_On_Board__SOB__Date; "Ship On Board (SOB) Date") { }
                column(Person_In_charge; "Person In-charge") { }
                column(Gross_Weight2; "Gross Weight") { }
                column(ShowNetTareGross; ShowNetTareGross) { }
                column(ShowPackPallet; ShowPackPallet) { }
                column(TotalPackages; TotalPackages) { }
                column(TotalPallets; TotalPallets) { }
                column(Notify_Party;"Notify Party"){}
                column(Notify_Party_for_COA_PL;"Notify Party for COA/PL"){}

                dataitem("SalesCall-offHdr_POC-Log_Shp"; "SalesCall-offHdr_POC-Log_Shp")
                {
                    DataItemLink = "Booking No." = field("Booking No.");
                    column(QtyLoaded; QtyLoaded) { }
                    column(QtyLoadedSum; QtyLoadedSum) { }
                    column(Call_off_ID; "Call-off ID") { }
                    column(Contract_Blanket_Order_No_; "Contract/Blanket Order No.") { }
                    column(Description; Description) { }
                    column(Packaging_Description_; "Packing Description") { }
                    column(Packing_Types; "Packing Types") { }
                    column(Customer_PO; "Customer PO") { }
                    column(RSPO_Certification_No_; "RSPO Certification No.") { }
                    column(RSPO_Expiry_Date; "RSPO Expiry Date") { }
                    column(heading; heading) { }
                    dataitem("Sales_Trip_Planner_POC-Log_Shp"; "Sales_Trip_Planner_POC-Log_Shp")
                    {
                        DataItemLink = "Call-Off No." = field("Call-off ID");
                        column(Call_Off_No_;
                        "Call-Off No.")
                        { }
                        column(Line_No_; "Line No.") { }
                        column(Vehicle_Equipment_No_; "Vehicle/Equipment No.") { }
                        column(Contract_No_; "Contract No.") { }
                        column(Seal_No_; "Seal No.") { }
                        column(No__of_Packages; "No. of Packages") { }
                        column(No__of_Pallets; "No. of Pallets") { }
                        column(sumPackages; sumPackages) { }
                        column(Net_Weight; "Net Weight") { }
                        column(Tare_Weight; "Equipment Tare Weight(kg)") { }
                        column(Gross_Weight; "Equipment Tare Weight(kg)" + "Net Weight") { }
                        // column()

                        column(BatchNo; BatchNo) { }
                        column(Equipment_Type2; "Equipment Type") { }
                        column(packingheading; packingheading) { }

                        dataitem("Inspection Datasheet Header"; "Inspection Datasheet Header")
                        {
                            DataItemLink = "Sales Call-Off ID " = field("Call-Off No."), "Sales Trip Line no" = field("Line No.");
                            // DataItemTableView = sorting() where("Source Type" = filter('Out Bound'));

                            dataitem("Add Batch No Table";
                            "Add Batch No Table")
                            {
                                DataItemLink = "Document No." = field("No.");

                                column(Batch_No_; "Batch No.")
                                {

                                }
                            }
                        }

                    }
                    trigger OnAfterGetRecord()
                    var
                        TripPlan: Record "Sales_Trip_Planner_POC-Log_Shp";
                        BlanketSales: Record "Sales Header";
                        salescalloff: Record "SalesCall-offHdr_POC-Log_Shp";
                    begin
                        // ShowPackPallet := false;
                        // ShowNetTareGross := false;
                        newPack := "Packing Types";
                        salescalloff.Reset();
                        salescalloff.SetRange("Booking No.", "Booking No.");
                        if salescalloff.FindFirst() then begin
                            repeat
                                if newPack = salescalloff."Packing Types" then
                                    packingheading := salescalloff."Packing Types"
                                else
                                    packingheading := 'Packages';
                                if packingheading = 'Packages' then break;
                            until salescalloff.Next() = 0;
                        end;

                        QtyLoaded := 0;
                        QtyLoadedSum := 0;
                        TripPlan.Reset();
                        TripPlan.SetRange("Call-Off No.", "Call-off ID");
                        if TripPlan.FindFirst() then begin
                            repeat
                                QtyLoaded += TripPlan."Quantity Loaded";

                            until TripPlan.Next() = 0;
                        end;
                        TripPlan.Reset();
                        TripPlan.SetRange("Booking No.", "Booking No.");
                        if TripPlan.FindFirst() then begin
                            repeat
                                QtyLoadedSum += TripPlan."Quantity Loaded";
                            until TripPlan.Next() = 0;
                        end;
                    end;
                }
                trigger OnAfterGetRecord()
                var
                    TripPlan: Record "Sales_Trip_Planner_POC-Log_Shp";
                    Customer: Record Customer;
                    Country3: Record "Country/Region";
                begin
                    if ("Equipment Type" = "Equipment Type"::"20ft Isotank") OR
                       ("Equipment Type" = "Equipment Type"::"20ft Isotank by road") OR
                       ("Equipment Type" = "Equipment Type"::"20ft Flexibag")
                   then begin
                        ShowNetTareGross := true;
                        ShowPackPallet := false;
                    end else begin
                        ShowNetTareGross := false;
                        ShowPackPallet := true;
                    end;
                    if ("Equipment Type" = "Equipment Type"::"20ft Isotank") OR ("Equipment Type" = "Equipment Type"::"20ft Isotank by road") then begin
                        heading := 'Isotank';
                    end
                    else
                        heading := 'Container';

                    Customer.Reset();
                    Customer.SetRange("No.", "Customer No.");
                    if Customer.FindFirst() then begin
                        CustName := Customer.Name;
                        Custadd1 := Customer.Address;
                        CustAdd2 := Customer."Address 2";
                        Custpost := Customer."Post Code";
                        custtel := Customer."Phone No.";
                        Custfax := customer."Fax No.";
                        custCity := Customer.City;
                        CustEmail := Customer."E-Mail";
                        country3.Reset();
                        Country3.SetRange(Code, Customer."Country/Region Code");
                        if country3.FindFirst() then
                            CustCountry := country3.Name;
                    end;
                    TripPlan.Reset();
                    TripPlan.SetRange("Booking No.", "Booking No.");
                    if TripPlan.FindFirst() then begin
                        repeat
                            TotalNet += TripPlan."Net Weight";
                            TotalTare += TripPlan."Equipment Tare Weight(kg)";
                            TotalGross += TripPlan."Net Weight" + TripPlan."Equipment Tare Weight(kg)";
                            TotalPackages += TripPlan."No. of Packages";
                            TotalPallets += TripPlan."No. of Pallets";
                        until TripPlan.Next() = 0;
                    end;
                end;




            }





            trigger OnAfterGetRecord()
            var
                CompInfo: Record "Company Information";
                Customer: Record Customer;
                Country3: Record "Country/Region";

            begin
                // CompInfo.get();
                // if CompInfo.FindFirst() then begin
                //     pictures := CompInfo.Picture;
                // end;
                // Customer.Reset();
                // Customer.SetRange("No.", "Customer No.");
                // if Customer.FindFirst() then begin
                //     CustName := Customer.Name;
                //     Custadd1 := Customer.Address;
                //     CustAdd2 := Customer."Address 2";
                //     Custpost := Customer."Post Code";
                //     custtel := Customer."Phone No.";
                //     Custfax := customer."Fax No.";
                //     custCity := Customer.City;
                country3.Reset();
                Country3.SetRange(Code, "Country/Region Code");
                if country3.FindFirst() then
                    CountryName := country3.Name;
            end;
            // end;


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
                group("Date Filter")
                {

                    // field(Name; SourceExpression)
                    // {

                    // }
                    // field("Start Date"; "Start Date")
                    // {
                    //     ApplicationArea = all;
                    //     ShowMandatory = true;
                    //     // ClosingDates = true;
                    // }
                    // field("End Date"; "End Date")
                    // {
                    //     ApplicationArea = all;
                    //     ShowMandatory = true;
                    //     Visible = false;
                    // }

                    // field(PackedItemFilter; PackedItemFilter)
                    // {
                    //     ApplicationArea = all;
                    // }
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

    // rendering
    // {
    //     layout(LayoutName)
    //     {
    //         Type = Excel;
    //         LayoutFile = 'mySpreadsheet.xlsx';
    //     }
    // }


    var
        TotalPallets: Decimal;
        TotalPackages: Decimal;
        ShowPackPallet: Boolean;
        ShowNetTareGross: Boolean;

        TotalTare: Decimal;
        TotalGross: Decimal;
        TotalNet: Decimal;
        newPack: code[50];
        sumPackages: Decimal;

        packingheading: Text[100];
        QtyLoadedSum: Decimal;
        heading: Text[20];
        BatchNo: Text[50];
        CustEmail: Text[80];
        CountryName: Text[100];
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