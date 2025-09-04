report 60124 "SI Details"
{
    Caption = 'SI Details';
    DefaultLayout = RDLC;
    RDLCLayout = './src/RDLC/Shipment Details.rdlc';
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
            column(Picutre; "Company Information".Picture)
            {
            }
            dataitem("Booking Header_POC-Log_Shp"; "Booking Header_POC-Log_Shp")
            {
                RequestFilterFields = "Booking No.";
                column(Booking_No_; "Booking No.") { }
                column(Carrier_; "Carrier ") { }
                column(Agent_; "Agent ") { }
                column(Booking_Date; "Booking Date") { }
                column(SystemCreatedAt; SystemCreatedAt) { }
                column(Shipping_Agent; "Shipping Agent") { }

                column(Carrier_Booking_No_; "Carrier Booking No.") { }
                column(Agent_Booking_No_; "Agent Booking No.") { }
                column(Haulage_Company_Description; "Haulage Company Description") { }
                column(Surveyor_Description; "Surveyor Description") { }
                column(Fumigator; Fumigator) { }
                column(FRT_Charges; "Ocean Freight") { }
                column(Prepared; Prepared) { }
                column(THC; THC) { }
                column(DOX; DOX) { }
                column(SEAL; SEAL) { }
                column(ThcCurr; ThcCurr) { }
                column(SealCurr; SealCurr) { }
                column(DoxCurr; DoxCurr) { }
                column(TelexApplicable; TelexApplicable) { }
                column(Telex_Charges; TelexChar) { }
                column(Telex_Currency_Code; TelexCurr) { }
                column(CurrCode; CurrCode) { }
                column(ForwCharges; ForwCharges) { }
                column(SurvCharges; SurvCharges) { }
                column(Depot; Depot) { }
                column(Document_Remark; "Document Remark") { }
                column(Feeder_Vessel; "Feeder Vessel") { }
                column(Mother_Vessel; "Mother Vessel") { }
                column(Vessel_ETA; "Vessle ETA at POD") { }
                column(Ship_On_Board__SOB__Date; "Ship On Board (SOB) Date") { }
                column(Forwarding_Agent; "Forwarding Agent") { }
                column(NewDate; NewDate) { }
                column(Person_In_charge; "Person In-charge") { }
                column(HaulageCharge; HaulageCharge) { }
                column(HaulageCurr; HaulageCurr) { }
                column(forwCurr; forwCurr) { }
                column(SurvCurr; SurvCurr) { }



                // column(totalQty; newTotal) { }
                dataitem("SalesCall-offHdr_POC-Log_Shp"; "SalesCall-offHdr_POC-Log_Shp")
                {
                    DataItemLink = "Booking No." = field("Booking No.");
                    // column(Description; Description) { }
                    column(Booking_No_2; "Booking No.") { }
                    column(Contract_Blanket_Order_No_; "Contract/Blanket Order No.") { }
                    column(Sales_Order_No_; "Sales Order No.") { }
                    column(Call_off_ID; "Call-off ID") { }
                    column(ContractDate; ContractDate) { }
                    column(Customer_PO; "Customer PO") { }
                    column(Incoterm_Destination; "Incoterm Destination") { }
                    column(Incoterm_Year; "Incoterm Year") { }
                    column(IncotermCode; IncotermCode) { }
                    column(Number_of_Equipment; "Number of Equipment") { }
                    column(Equipment_Type; "Equipment Type") { }
                    column(totalQty; totalQty) { }
                    column(Customer_Name; "Customer Name") { }
                    column(newTotal; newTotal) { }
                    column(Combine_Refer_No_; "Combine Refer No.") { }

                    dataitem("Other Charges"; "Other Charges")
                    {
                        DataItemLink = "Booking No." = field("Booking No.");
                        column(Other_Chargesnew; "Other Charges") { }
                        column(Chargesnew; Charges) { }
                        column(Currency_Code; "Currency Code") { }
                    }
                    dataitem(DepotList; Depot)
                    {
                        DataItemLink = "Sales Call off" = field("Call-off ID");
                        column(Charges; Charges2) { }
                        column(Sales_Call_off2; "Sales Call off") { }
                        trigger OnAfterGetRecord()
                        var
                            DepotOpt: Record "Depot Options";
                        begin
                            DepotOpt.Reset();
                            DepotOpt.SetRange(Depot, Depot);
                            if DepotOpt.FindFirst() then
                                Charges2 := DepotOpt.Charges;
                        end;

                    }
                    dataitem("Description of Goods"; "Description of Goods")
                    {
                        DataItemLink = "Call off ID" = field("Call-off ID");
                        column(Description; Details)
                        {

                        }
                    }
                    dataitem(Cargo; Cargo)
                    {
                        DataItemLink = "Sales Call off" = field("Call-off ID");
                        column(Sales_Call_off; "Sales Call off") { }
                        dataitem("Diversion Charges"; "Diversion Charges")
                        {
                            DataItemLink = "Cargo location" = FIELD("Location Code");
                            column(DivChar; DivChar) { }
                            trigger OnAfterGetRecord()
                            begin
                                SetRange("Bin Code", Cargo."Cargo Location");
                                if FindSet() then
                                    DivChar := Charges;
                            end;
                        }
                    }

                    dataitem("Sales_Trip_Planner_POC-Log_Shp"; "Sales_Trip_Planner_POC-Log_Shp")
                    {
                        DataItemLink = "Call-Off No." = field("Call-off ID");
                        column(Vehicle_Equipment_No_; "Vehicle/Equipment No.") { }
                        column(Seal_No_; "Seal No.") { }
                        // column(totalQty; totalQty) { }
                    }
                    trigger OnAfterGetRecord()
                    var
                        BlankOrd: Record "Sales Header";
                        Calloff: Record "SalesCall-offHdr_POC-Log_Shp";
                        salestrip: Record "Sales_Trip_Planner_POC-Log_Shp";
                        packing: Record "Packings";
                        shipment: Record "Shipment Method";
                        book: Record "Booking Header_POC-Log_Shp";
                    begin
                        newTotal := 0;
                        totalQty := 0;
                        BlankOrd.Reset();
                        BlankOrd.SetRange("Document Type", BlankOrd."Document Type"::"Blanket Order");
                        BlankOrd.SetRange("No.", "Contract/Blanket Order No.");
                        if BlankOrd.FindFirst() then begin
                            ContractDate := BlankOrd."Document Date";
                        end;
                        IncotermCode := "Shipment Method Code";
                        book.Reset();
                        book.SetRange("Booking No.", "Booking No.");
                        if book.FindFirst() then
                            shipment.Reset();
                        shipment.SetRange(Code, book."Shipping Method");
                        if shipment.FindFirst() then
                            if shipment."Insurance Premium Applicable" = true then begin
                                salestrip.Reset();
                                salestrip.SetRange("Call-Off No.", "Call-off ID");
                                if salestrip.FindFirst() then begin
                                    NewUnit := salestrip."Unit Cost";
                                    repeat
                                        totalQty += salestrip."Quantity Loaded";
                                    until salestrip.Next() = 0;
                                    packing.Reset();
                                    packing.SetRange(Code, book."Packing Types");
                                    if packing.FindFirst() then
                                        newTotal := totalQty * 0.011 * packing."Insurance %" * newUnit;
                                end;
                                // newTotal := totalQty;
                            end;
                        // salestrip.Reset();
                        // salestrip.SetRange("Booking No.", "Booking No.");
                        // salestrip.SetRange("Call-Off No.", "Call-off ID");
                        // if salestrip.FindFirst() then begin
                        //     repeat
                        //         totalQty += salestrip."Quantity Loaded";
                        //     until salestrip.Next() = 0;
                        // end;
                    end;
                }
                trigger OnAfterGetRecord()
                var
                    LocalCharges: Record "Local Charges";
                    ForwAgnt: Record "Forwarding agent";
                    Surv: Record Surveyor;
                    Haulage: Record "Haulage table";
                    DescofGood: Record "Description of Goods";
                    DepotOpt: Record "Depot Options";
                    DepotList: Record Depot;
                    Packing: Record Packings;
                    Calloff: Record "SalesCall-offHdr_POC-Log_Shp";
                begin
                    NewDate := Today;
                    Calloff.Reset();
                    Calloff.SetRange("Booking No.", "Booking No.");
                    if Calloff.FindFirst() then begin
                        repeat
                            CallOffqty += Calloff.Quantity;
                        until Calloff.Next() = 0;
                    end;
                    if ("Shipping Method" = 'CIF') OR ("Shipping Method" = 'DPU') then begin
                        Packing.Reset();
                        Packing.SetRange(Code, "Packing Types");
                        if Packing.FindFirst() then
                            TotalAMt := CallOffqty * 110 * Packing."Insurance %";
                    end;
                    LocalCharges.Reset();
                    LocalCharges.SetRange(Agent, "Agent ");
                    LocalCharges.SetRange(Carier, "Carrier ");
                    LocalCharges.SetRange("Port of Loading", "Port of Loading");
                    LocalCharges.SetRange("Vehicle/Equipment Type", "Equipment Type");
                    LocalCharges.SetRange("DG(Yes/No)", "Dangerous Goods");
                    if LocalCharges.FindFirst() then begin
                        THC := LocalCharges.THC;
                        ThcCurr := LocalCharges."THC Currency Code";
                        DOX := LocalCharges.DOX;
                        DoxCurr := LocalCharges."DOX Currency Code";
                        SEAL := LocalCharges.Seal;
                        SealCurr := LocalCharges."SEAL Currency Code";
                        CurrCode := LocalCharges."Currency Code";
                        if "Telex Charges Applicable" = true then begin
                            TelexChar := LocalCharges."Telex Charges";
                        end;
                        TelexCurr := LocalCharges."Telex Currency Code";
                    end;
                    ForwAgnt.Reset();
                    ForwAgnt.SetRange("Forwarding Agent", "Forwarding Agent");
                    if ForwAgnt.FindFirst() then
                        ForwCharges := ForwAgnt.Charges;
                    forwCurr := ForwAgnt."Currency Code";

                    Surv.Reset();
                    Surv.SetRange(Surveyor, "Surveyor Description");
                    if Surv.FindFirst() then
                        SurvCharges := Surv.Charges;
                    SurvCurr := surv."Currency Code";


                    DepotList.Reset();
                    DepotList.SetRange("Booking No.", "Booking No.");
                    if DepotList.FindFirst() then begin
                        Haulage.Reset();
                        Haulage.SetRange("Port of Loading", "Port of Loading");
                        Haulage.SetRange("Equipment Type", "Equipment Type");
                        Haulage.SetRange(Haulage, "Haulage Company");
                        // Haulage.SetRange("Depot ", DepotList.Depot);
                        if Haulage.FindFirst() then begin
                            HaulageCharge := Haulage.Charges;
                            HaulageCurr := Haulage."Currency Code";
                        end;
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
                // group("Prepared By")
                // {

                //     field(Prepared; Prepared)
                //     {
                //         Caption = 'Prepared By';
                //         TableRelation = User."User Name";
                //     }
                // }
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
        forwCurr: code[10];
        SurvCurr: code[10];
        HaulageCurr: code[10];
        NewUnit: Decimal;
        Charges2: Decimal;
        DoxCurr: code[10];
        ThcCurr: code[10];
        SealCurr: code[10];
        DivChar: Decimal;
        TotalAMt: Decimal;
        CallOffqty: Decimal;
        CurrCode: code[10];
        TelexChar: Code[30];
        TelexCurr: code[30];
        NewDate: Date;
        newTotal: Decimal;
        totalQty: Decimal;
        HaulageCharge: Decimal;
        SurvCharges: Decimal;
        ForwCharges: Decimal;
        DOX: Decimal;
        SEAL: Decimal;
        TelexApplicable: Boolean;
        THC: Decimal;
        IncotermCode: code[20];
        ContractDate: Date;
        Prepared: Code[50];
}