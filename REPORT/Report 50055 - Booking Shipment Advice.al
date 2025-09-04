report 50055 "Shipment Advice"
{
    UsageCategory = Administration;
    ApplicationArea = All;
    DefaultLayout = RDLC;
    RDLCLayout = './src/RDLC/ShipmentAdvice.rdl';

    PreviewMode = PrintLayout;
    UseRequestPage = true;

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
            dataitem("Booking Header_POC-Log_Shp"; "Booking Header_POC-Log_Shp")
            {
                column(Customer_Name1; "Customer Name")
                {

                }
                column(CustName; CustName)
                {

                }
                column(Doc__Credit_Number; "Doc. Credit Number")
                {

                }
                column(Feeder_Vessel; "Feeder Vessel")
                {

                }
                column(Port_of_Discharge; "Port of Discharge")
                {

                }
                column(Port_of_Loading; "Port of Loading")
                {

                }
                column(Mother_Vessel; "Mother Vessel")
                {

                }
                column(Booking_No_; "Booking No.")
                {

                }
                column(DateToday; DateToday)
                {

                }
                column(Ship_On_Board__SOB__Date; "Ship On Board (SOB) Date")
                {

                }
                column(Vessle_ETA_at_POD; "Vessle ETA at POD")
                {

                }
                column(UserName; UserName)
                {

                }
                column(Bill_of_Lading_Number; "Bill of Lading Number")
                {

                }
                column(Number_of_Equipment; "Number of Equipment")
                {

                }
                column(Equipment_Type; "Equipment Type")
                {

                }

                column(Carrier_Booking_No_; "Carrier Booking No.")
                {

                }
                column(Agent_Booking_No_; "Agent Booking No.")
                {

                }
                column(Carrier_; "Carrier ")
                {

                }
                column(Agent_; "Agent ")
                {

                }
                column(Customer_PO; "Customer PO")
                {

                }
                column(Final_Destination; "Final Destination")
                {

                }

                column(Vessel_Closing; "Vessel Closing")
                {

                }
                column(SI_Cut_off; "SI Cut-off")
                {

                }
                column(BL_AMS_ENS_Cut_off; "BL/AMS/ENS Cut-off")
                {

                }
                column(VGM_Cut_off; "VGM Cut-off")
                {

                }
                column(DG; DG)
                {

                }
                column(PaymentCaption; PaymentCaption)
                {

                }
                column(CalloffNo; CalloffNo)
                {

                }
                column(SorderNo; SorderNo)
                {

                }
                column(EXP; EXP)
                {

                }
                column(LSD; LSD)
                {

                }
                column(LSDValue; LSDValue)
                {

                }

                column(Custadd1; Custadd1)
                {

                }
                column(CustAdd2; CustAdd2)
                {

                }
                column(Custpost; Custpost)
                {

                }
                column(custtel; custtel)
                {

                }
                column(Custfax; Custfax)
                {

                }
                column(custcity; custcity)
                {

                }
                column(CustCountry; CustCountry)
                {

                }
                column(PortDiscCount; PortDiscCount)
                {

                }
                column(PortDiscDesc; PortDiscDesc)
                {

                }
                column(PortLoadCount; PortLoadCount)
                {

                }
                column(PortLoadDesc; PortLoadDesc)
                {

                }
                // column(UserName; UserName) { }

                dataitem("SalesCall-offHdr_POC-Log_Shp"; "SalesCall-offHdr_POC-Log_Shp")
                {
                    DataItemLink = "Booking No." = field("Booking No.");


                    column(Sales_Order_No_; "Sales Order No.")
                    {

                    }
                    column(Contract_Blanket_Order_No_; "Contract/Blanket Order No.")
                    {

                    }
                    column(Call_off_IDNew; "Call-off ID")
                    {

                    }
                    column(Call_off_ID; "Call-off ID")
                    {

                    }
                    column(Quantity; Quantity)
                    {

                    }
                    column(Description; Description)
                    {

                    }
                    column(Packing_Description; "Packing Description")
                    {

                    }
                    column(Customer_Name; "Customer Name")
                    {

                    }
                    column(Shipment_Method_Code; "Shipment Method Code")
                    {

                    }
                    column(Incoterm_Destination; "Incoterm Destination")
                    {

                    }
                    column(Payment_Terms; "Payment Terms")
                    {

                    }
                    column(Contract_No_; "Contract No.")
                    {

                    }
                    column(Weight; Weight) { }
                    column(ValueOfShipment; ValueOfShipment) { }
                    column(NewValueShpmt; NewValueShpmt)
                    {

                    }
                    column(UOM; UOM) { }
                    column(CurrCode; CurrCode) { }
                    column(RSPO_Certification_No_; "RSPO Certification No.")
                    {

                    }
                    column(RSPO_Expiry_Date; "RSPO Expiry Date")
                    {

                    }
                    column(Rspo; Rspo)
                    {

                    }

                    dataitem("Sales_Trip_Planner_POC-Log_Shp"; "Sales_Trip_Planner_POC-Log_Shp")
                    {
                        DataItemLink = "Call-Off No." = field("Call-off ID");

                        column(Entry_No_; "Entry No.") { }
                        column(Call_Off_No_; "Call-Off No.")
                        {
                        }

                        column(Quantity_to_Load; "Quantity to Load")
                        {

                        }
                        column(Seal_No_; "Seal No.")
                        {

                        }
                        column(VehicleEquipmentNo; "Vehicle/Equipment No.")
                        {

                        }
                        column(Unit_Cost; "Unit Cost")
                        {

                        }

                        trigger OnAfterGetRecord()
                        begin

                        end;
                    }

                    dataitem("Description of Goods"; "Description of Goods")
                    {
                        DataItemLink = "Call off ID" = field("Call-off ID");


                        column(Call_off_ID2; "Call off ID")
                        {

                        }
                        column(Details; Details)
                        {

                        }
                        column(Details_Value; "Details Value")
                        {

                        }
                        column(DOG_line_No_; "line No.") { }

                    }

                    dataitem("Packing Description"; "Packing Description")
                    {
                        DataItemLink = "Call off ID" = field("Call-off ID");

                        column(Call_off_ID3; "Call off ID")
                        {

                        }
                        column(DetailsPacking; Details)
                        {

                        }
                        column(PD_line_No_; "line No.")
                        { }
                    }

                    trigger OnAfterGetRecord()
                    var
                        SalesTripPlannerPOCLogShp: Record "Sales_Trip_Planner_POC-Log_Shp";
                        GenLedSetup: Record "General Ledger Setup";
                    begin
                        ValueOfShipment := 0;
                        NewValueShpmt := 0;
                        Weight := 0;
                        UOM := '';
                        CurrCode := '';
                        SalesTripPlannerPOCLogShp.Reset();
                        SalesTripPlannerPOCLogShp.SetRange("Call-Off No.", "Call-off ID");
                        if SalesTripPlannerPOCLogShp.FindSet() then
                            CurrCode := SalesTripPlannerPOCLogShp."Currency Code";
                        // TMY ADARSH 21-11-24 if blank take from gen led setup
                        if CurrCode = '' then begin
                            GenLedSetup.get();
                            CurrCode := GenLedSetup."Local Currency Symbol";
                            // TMY ADARSH 21-11-24 if blank take from gen led setup

                        end;
                        repeat

                            UOM := SalesTripPlannerPOCLogShp."Unit of Measure Code";
                            Weight += SalesTripPlannerPOCLogShp."Quantity Loaded";
                            ValueOfShipment += SalesTripPlannerPOCLogShp."Quantity Loaded" * SalesTripPlannerPOCLogShp."Unit Cost";
                        // NewValueShpmt += ValueOfShipment;
                        until SalesTripPlannerPOCLogShp.Next() = 0;
                    end;

                }
                trigger OnAfterGetRecord()
                var
                    SalesCalloff: Record "SalesCall-offHdr_POC-Log_Shp";
                    Customer: Record Customer;
                    PortPoc: Record "Port_POC-Log_Shp";
                    Country: Record "Country/Region";
                    PortPoc2: Record "Port_POC-Log_Shp";
                    Country2: Record "Country/Region";
                    country3: Record "Country/Region";


                begin
                    UserName := UserId();
                    DateToday := Today;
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
                        country3.Reset();
                        Country3.SetRange(Code, Customer."Country/Region Code");
                        if country3.FindFirst() then
                            CustCountry := country3.Name;
                    end;

                    //Port Of loading
                    IF "LC POL & POD ENTRY REQUIRED" = false THEN BEGIN
                        PortPoc.Reset();
                        PortPoc.SetRange(Code, "Port of Loading");
                        if PortPoc.FindFirst() then
                            PortLoadDesc := PortPoc.Description;

                        Country.Reset();
                        Country.SetRange(Code, PortPoc.Country);
                        if Country.FindFirst() then begin
                            PortLoadCount := Country.Name;
                        end;

                        // Port of discharge 
                        portpoc2.Reset();
                        portpoc2.SetRange(Code, "Final Destination");
                        if portpoc2.FindFirst() then begin
                            PortDiscDesc := portpoc2.Description;

                            country2.Reset();
                            country2.SetRange(Code, portpoc2.Country);
                            if country2.FindFirst() then begin
                                PortDiscCount := country2.Name;
                            end;
                        end;
                    END
                    ELSE begin
                        PortDiscDesc := "LC PORT OF DISCHARGE";
                        PortLoadDesc := "LC PORT OF LOADING";
                    end;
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
        AboutTitle = 'Teaching tip title';
        AboutText = 'Teaching tip content';
        layout
        {
            area(Content)
            {
                group(GroupName)
                {
                    // field(Name; SourceExpression)
                    // {
                    //     ApplicationArea = All;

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
                    ApplicationArea = All;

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
        CountryName: Text[50];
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
        DateToday: date;
        UserName: text;
        LSDValue: Boolean;
        CalloffNo: code[1024];
        PrevCall: code[20];
        SorderNo: code[1024];
        PrevOrder: code[20];
        PaymentCaption: Text[30];
        DG: Text[5];
        Weight: Decimal;
        ValueOfShipment: Decimal;
        UOM: Code[10];
        CurrCode: Code[10];
}