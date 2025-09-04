report 60120 "Shipment Instruction"
{
    Caption = 'Shipment Instruction';
    DefaultLayout = RDLC;
    RDLCLayout = './src/RDLC/Shipment Instruction.rdlc';
    //PreviewMode = PrintLayout;
    ApplicationArea = All;
    UsageCategory = ReportsAndAnalysis;


    dataset
    {
        dataitem("Company Information"; "Company Information")
        {
            DataItemTableView = sorting("Primary Key");
            column(COMPANYNAME; COMPANYNAME) { }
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
                column(Booking_No_; "Booking No.") { }
                column(BookingOthr; BookingOthr) { }
                column(BookingStuf; BookingStuf) { }
                // column(CargoCalloff; CargoCalloff) { }

                column(Shipping_Method; ShippingDesc) { }
                column(Shipping_Method_Code; "Shipping Method") { }
                column(Dangerous_Goods; "Dangerous Goods") { }
                column(Carrier_; "Carrier ") { }
                column(Agent_; "Agent ") { }
                column(Carrier_Booking_No_; "Carrier Booking No.") { }
                column(Agent_Booking_No_; "Agent Booking No.") { }
                column(Haulage_Company_Description; "Haulage Company Description") { }
                column(Surveyor_Description; "Surveyor Description") { }
                column(Fumigator; Fumigator) { }
                column(Stuffer; "Stuffer Description") { }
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
                column(forwCurr; forwCurr) { }

                column(ForWbChar; ForWbChar) { }
                column(ForWBCurr; ForWBCurr) { }
                column(ForVgmChar; ForVgmChar) { }
                column(ForVGMCurr; ForVGMCurr) { }
                column(SurvCharges; SurvCharges) { }
                column(SurvCurr; SurvCurr) { }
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
                column(Included_Local_Charges; "Include Local Charges") { }
                column(Other_Charges_Editable; "Other Charges Editable") { }
                column(Number_of_Equipment; "Number of Equipment") { }
                column(Ship_to_Party; "Ship to Party") { }




                // column(totalQty; newTotal) { }
                dataitem("SalesCall-offHdr_POC-Log_Shp"; "SalesCall-offHdr_POC-Log_Shp")
                {
                    DataItemLink = "Booking No." = field("Booking No.");
                    // column(Description; Description) { }
                    column(Contract_Blanket_Order_No_; "Contract/Blanket Order No.") { }
                    column(Sales_Order_No_; "Sales Order No.") { }
                    column(Call_off_ID; "Call-off ID") { }
                    column(ContractDate; ContractDate) { }
                    column(Customer_PO; "Customer PO") { }
                    column(Incoterm_Destination; incoDesc) { }
                    column(Incoterm_Year; "Incoterm Year") { }
                    column(IncotermCode; IncotermCode) { }
                    column(Equipment_Type; "Equipment Type") { }
                    column(totalQty; totalQty) { }
                    column(Customer_Name; "Customer Name") { }
                    column(newTotal; newTotal) { }
                    column(BlanketCurr; BlanketCurr) { }
                    column(THCBool; THCBool) { }
                    column(DOXBool; DOXBool) { }
                    column(FRTBool; FRTBool) { }
                    column(SEALBool; SEALBool) { }
                    column(TELEXBool; TELEXBool) { }
                    column(FWDGBool; FWDGBool) { }
                    column(SURVEYORBool; SURVEYORBool) { }
                    column(TRUCKBool; TRUCKBool) { }
                    column(InsurancePremiumBool; InsurancePremiumBool) { }
                    column(DGCBool; DGCBool) { }
                    column(DiversionChargesBool; DiversionChargesBool) { }
                    column(StuffingChargesBool; StuffingChargesBool) { }
                    column(OtherChargesBool; OtherChargesBool) { }
                    column(WeigBridgeCharges; WeigBridgeCharges) { }
                    column(VGMCharges; VGMCharges) { }
                    column(Part_of; "Part of ") { }
                    column(BookingDiv; BookingDiv) { }


                    dataitem("Sales_Trip_Planner_POC-Log_Shp"; "Sales_Trip_Planner_POC-Log_Shp")
                    {
                        DataItemLink = "Call-Off No." = field("Call-off ID");
                        column(Vehicle_Equipment_No_; "Vehicle/Equipment No.") { }
                        column(Seal_No_; "Seal No.") { }
                        // column(totalQty; totalQty) { }
                    }
                    dataitem("Other Charges"; "Other Charges")
                    {
                        DataItemLink = "Call Off ID" = field("Call-off ID");
                        column(Other_Chargesnew; "Other Charges") { }
                        column(Chargesnew; Charges) { }
                        column(Currency_Code; "Currency Code") { }
                        column(Calc_Unit; Calc_Unit) { }
                    }
                    dataitem(DepotList; Depot)
                    {
                        DataItemLink = "Sales Call off" = field("Call-off ID");
                        column(Charges; Charges2) { }
                        column(Sales_Call_off2; "Sales Call off") { }

                        column(Currency_CodeDGC; "Currency Code") { }
                        trigger OnAfterGetRecord()
                        var
                            DepotOpt: Record "Depot Options";
                        begin
                            Charges2 := 0;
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
                            column(Currecny_CodeDIV; "Currecny Code") { }
                            trigger OnAfterGetRecord()
                            begin
                                DivChar := 0;
                                SetRange("Bin Code", Cargo."Cargo Location");
                                if FindSet() then
                                    DivChar := Charges;
                            end;
                        }
                    }
                    trigger OnAfterGetRecord()
                    var
                        BlankOrd: Record "Sales Header";
                        Calloff: Record "SalesCall-offHdr_POC-Log_Shp";
                        salestrip: Record "Sales_Trip_Planner_POC-Log_Shp";
                        packing: Record "Packings";
                        shipment: Record "Shipment Method";
                        book: Record "Booking Header_POC-Log_Shp";
                        Blanket: Record "Sales Header";
                        Container: Record "Container Boolean";
                        Cargo2: Record Cargo;
                        DivCharge: Record "Diversion Charges";
                        Depot: Record Depot;
                        depotoption: Record "Depot Options";

                    begin
                        DepotCharges := 0;
                        BookingDiv := 0;
                        newTotal := 0;
                        totalQty := 0;
                        THCBool := false;
                        DOXBool := false;
                        FRTBool := false;
                        SEALBool := false;
                        TELEXBool := false;
                        FWDGBool := false;
                        SURVEYORBool := false;
                        TRUCKBool := false;
                        InsurancePremiumBool := false;
                        DGCBool := false;
                        DiversionChargesBool := false;
                        StuffingChargesBool := false;
                        OtherChargesBool := false;
                        WeigBridgeCharges := false;
                        VGMCharges := false;
                        // Part_of := false;

                        Container.Reset();
                        Container.SetRange("Call off ID", "Call-off ID");
                        if Container.FindFirst() then begin
                            THCBool := Container.THC;
                            DOXBool := Container.DOX;
                            FRTBool := Container.FRT;
                            SEALBool := Container.SEAL;
                            TELEXBool := Container.TELEX;
                            FWDGBool := Container.FWDG;
                            SURVEYORBool := Container.SURVEYOR;
                            TRUCKBool := Container.TRUCK;
                            InsurancePremiumBool := Container."INSURANCE PREMIUM";
                            DGCBool := Container.DGC;
                            DiversionChargesBool := Container."DIVERSION CHARGES";
                            StuffingChargesBool := Container."STUFFING CHARGES";
                            OtherChargesBool := Container."OTHER CHARGES";
                            WeigBridgeCharges := Container."Weighbridge Charges";
                            VGMCharges := Container."VGM Charges";
                        end;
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
                            salestrip.Reset();
                        salestrip.SetRange("Call-Off No.", "Call-off ID");
                        if salestrip.FindFirst() then begin
                            Blanket.Reset();
                            Blanket.SetRange("Document Type", Blanket."Document Type"::"Blanket Order");
                            Blanket.SetRange("No.", "Contract/Blanket Order No.");
                            if Blanket.FindFirst() then
                                BlanketCurr := Blanket."Currency Code";
                            NewUnit := salestrip."Unit Cost";
                            repeat
                                totalQty += salestrip."Quantity Loaded";
                            until salestrip.Next() = 0;
                        end;
                        if shipment."Insurance Premium Applicable" = true then begin
                            packing.Reset();
                            packing.SetRange(Code, "Packing Types");
                            if packing.FindFirst() then
                                newTotal := totalQty * 0.011 * packing."Insurance %" * newUnit;
                            // end;
                        end;
                        cargo2.Reset();
                        // Cargo2.SetRange("Booking No.", "Booking No.");
                        Cargo2.SetRange("Sales Call off", "Call-off ID");
                        if Cargo2.FindFirst() then begin
                            DivCharge.Reset();
                            DivCharge.SetRange("Cargo Location", Cargo2."Location Code");
                            DivCharge.SetRange("Bin Code", Cargo2."Cargo Location");
                            if DivCharge.FindFirst() then begin
                                BookingDiv := DivCharge.Charges;
                            end;
                        end;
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
                    OthrCHarges: Record "Other Charges";
                    Stuffing: Record "Stuffing Charges";
                    Stuffer: Record "Stuffing Charges";
                    Shipment: Record "Shipment Method";
                    PortList: Record "Port_POC-Log_Shp";

                begin
                    // BookingDiv := 0;
                    CargoCalloff := '';
                    shipment.SetRange(Code, "Shipping Method");
                    if shipment.FindFirst() then
                        ShippingDesc := shipment.Description;
                    PortList.Reset();
                    PortList.SetRange(code, "Incoterm Destination");
                    if PortList.FindFirst() then
                        incoDesc := PortList.Description;
                    OthrCHarges.Reset();
                    OthrCHarges.SetRange("Booking No.", "Booking No.");
                    if OthrCHarges.FindFirst() then begin
                        BookingOthr := OthrCHarges."Other Charges";
                    end;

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
                    if "Include Local Charges" = false then begin //TMY // ADARSH//condtion has been changes by client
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
                    end;
                    ForwAgnt.Reset();
                    ForwAgnt.SetRange("Forwarding Agent", "Forwarding Agent");
                    ForwAgnt.SetRange("Port of Loading", "Port of Loading");
                    if ForwAgnt.FindFirst() then
                        ForwCharges := ForwAgnt.Charges;
                    ForWbChar := ForwAgnt."Weighbridge Charges";
                    ForWBCurr := ForwAgnt."Weighbridge Currency Code";
                    ForVgmChar := ForwAgnt."VGM Charges";
                    ForVGMCurr := ForwAgnt."VGM Currency Code";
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
                    Stuffing.Reset();
                    Stuffer.SetRange(Stuffer, "Stuffer Description");
                    Stuffer.SetRange("Equipment Type", "Equipment Type");
                    if Stuffer.FindFirst() then
                        BookingStuf := Stuffer.Amount;
                end;

            }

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
                group("Prepared By")
                {

                    field(Prepared; Prepared)
                    {
                        Caption = 'Prepared By';
                        TableRelation = User."User Name";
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
        WeigBridgeCharges: Boolean;
        VGMCharges: Boolean;
        ForWbChar: Decimal;
        ForWBCurr: code[10];
        ForVgmChar: Decimal;
        ForVGMCurr: code[10];

        DepotCharges: Decimal;
        CargoCalloff: code[20];
        incoDesc: Text[100];
        ShippingDesc: Text[100];
        InsurancePremiumBool: Boolean;
        DGCBool: Boolean;
        DiversionChargesBool: Boolean;
        StuffingChargesBool: Boolean;
        OtherChargesBool: Boolean;
        THCBool: boolean;
        DOXBool: boolean;
        FRTBool: boolean;
        SEALBool: boolean;
        TELEXBool: boolean;
        FWDGBool: boolean;
        SURVEYORBool: boolean;
        TRUCKBool: boolean;
        Part_of: boolean;
        BookingDiv: Decimal;
        BookingStuf: Decimal;
        BookingOthr: Text[20];
        BlanketCurr: code[10];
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