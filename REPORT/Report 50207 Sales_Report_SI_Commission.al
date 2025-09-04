report 50207 "Sales_Report_SI_Commission"
{
    ApplicationArea = All;
    Caption = 'Sales_Report_with_SI_and_Commission';
    UsageCategory = ReportsAndAnalysis;
    DefaultRenderingLayout = LayoutName;
    PreviewMode = PrintLayout;
    DataAccessIntent = ReadOnly;
    AllowScheduling = true;
    dataset
    {
        dataitem("Sales Invoice Header"; "Sales Invoice Header")
        {
           DataItemTableView = SORTING("No.","Posting Date");
            RequestFilterFields = "Posting Date",Type;
           column(companyName; CompanyProperty.DisplayName()) { }
           column(Order_No_;"Order No."){}
            column(No_SalesInvoiceHeader; "No.") { }
            column(SelltoCustomerName_SalesInvoiceHeader; "Sell-to Customer Name"){}
            column(Customer_Disc__Group; CustGroupCode) { }
            column(CustomerDiscDesc;CustGroupDesc){}
            column(Document_Date;"Document Date"){}
            column(Month;Date2DMY("Document Date",2)){}
            column(Year;Date2DMY("Document Date",3)){}
            column(Due_Date;"Due Date"){}
            column(AgrDate; AgrDate) { }
            column(PO_No; CustPONO) { }
            column(Country; CountryName) { }
            column(NewReg;NewReg){}
            column(Currency_Code; CurrencyCode ) { }
             column(Currency_Rate; Currencyrate ) { }
             column(Currency_Factor;"Currency Factor"){}
            column(Payment_Term; "Payment Terms Code") { }
            column(Port_of_Destination; "Ship-to Code") { }
             column(StartDate; StartDate) { }
            column(EndDate; EndDate) { }
            column(Package_Tracking_No_;"Package Tracking No."){}
            // column(IncotermTerm;"Shipment Method Code")        
            // {}
            column(Posting_Date;"Posting Date"){}
            column(RSPOtext;RSPOtext){}  
            column(Project_Element; ProjElement)
                { }
          
            dataitem("Sales Invoice Line"; "Sales Invoice Line")
            {
                 DataItemTableView = SORTING("Document No.", "Line No.");
                DataItemLink = "Document No." = field("No.");
                DataItemLinkReference="Sales Invoice Header";

                column(Item_No; "No.") {}
                column(Line_No_;"Line No."){}
                column(Agreement_No; "Blanket Order No.") {}
                column(Item_Description; Description) {}
                column(Item_Type_Description; ItemCategoryname) {}
                column(Order_No; "Order No.") {}
                column(Sell_to_Customer_No_;"Sell-to Customer No."){}      
                column(DocumentNo_SalesInvoiceLine; "Document No.") {} 
                column(BlanketOrderNo_SalesInvoiceLine; "Blanket Order No."){}
                column(Inv_DT; "Posting Date") {}
                column(Unit_Price;"Unit Price"){}
                column(Sum_of_Del_MT; "Quantity") { }
                column(Inv_Qty_MT; "Quantity") { }
                column(FOR_AMT; ForAmt) { }
                column(LOCAL_AMT; localAmt) { }
                column(IncotermDestination;IncotermDestination){}
                column(PortofDestination;PortofDestination){}
                column(IncoYear;IncoYear){}
                // column(incotermTerm;){}
                column(IncotermTerm;incotermTerm)        
            {}
                column(PackingDesc;PackingDesc){}
                column(Unit_of_Measure_Code;"Unit of Measure Code"){}
                column(Quantity;Quantity){}
                column(businessArea;businessArea){}              
                column(CommissionAmt; CommissionAmt) { }
                column(Agent;Agent){}
                column(AgentDesc;AgentDesc){}
                column(Sales_Person; SalesPersonName) { }
                column(bookingno;bookingno){}
                column(FRT_Charges; OceanFreight) { }           
                column(Telex_Charges; TelexChar) { }
                column(ForwCharges; ForwCharges) { }
                column(SurvCharges; SurvCharges) { }
                column(HaulageCharge; HaulageCharge) { }
                column(ContainerSize;ContainerSize){}
                column(CallOffNo;CallOffNo){}
                column(QtyContainer;QtyContainer){}
                column(CombineReferNo;CombineReferNo){}
                column(newTotal;newTotal){}
                column(DoxCurr;DoxCurr){}
                column(DOX;DOX){}
                column(ThcCurr;ThcCurr){}
                column(THC;THC){}
                column(SealCurr;SealCurr){}
                column(SEAL;SEAL){}
                column(Equipment_Type;"Equipment Type"){
                    
                }
                trigger OnAfterGetRecord()
                var
                    ItemCategoryRec :Record "Item Category";
                    CustomerRec:Record Customer;
                    SalesCallOff: Record "SalesCall-offHdr_POC-Log_Shp";
                    salestrip: Record "Sales_Trip_Planner_POC-Log_Shp";
                    ProjectElement: Record "Project Element";
                    SalespersonRec: Record "Salesperson/Purchaser";
                    Booking:Record "Booking Header_POC-Log_Shp";
                    ForwAgnt: Record "Forwarding agent";
                    Surv: Record Surveyor;
                    Haulage: Record "Haulage table";
                    DescofGood: Record "Description of Goods";
                    DepotOpt: Record "Depot Options";
                    DepotList: Record Depot;
                    packing: Record "Packings";
                    shipment: Record "Shipment Method";
                    CurrExch :Decimal;
                    LocalCharges: Record "Local Charges";
                    CallOff : Record "SalesCall-offHdr_POC-Log_Shp";
                    Calloff2 : Record "SalesCall-offHdr_POC-Log_Shp";

                begin
                     if "Sales Invoice Header"."Currency Factor" <> 0 then
                            CurrExch := "Sales Invoice Header"."Currency Factor"
                        else
                            CurrExch := 1;
                  clearvariable();
                    if itemRec.Get("No.") then
                    businessArea := ItemRec."BUSINESS AREA";
                    SalesCallOff.Reset();
                    SalesCallOff.SetRange("Sales Order No.", "Order No.");
                    if SalesCallOff.FindFirst() then begin
                        // IncotermDestination := SalesCallOff."Incoterm Destination";
                        // if SalesCallOff.Type = SalesCallOff.Type::Export then begin
                        //     IncoYear := SalesCallOff."Incoterm Year";
                        // end;
                        if SalespersonRec.Get(SalesCallOff."Sales PIC") then
                            SalesPersonName := SalespersonRec.Name;   
                            CombineReferNo := SalesCallOff."Combine Refer No.";                    
                    end;

                    CallOff.Reset();
                    CallOff.SetRange("Sales Order No.","Order No.");
                    CallOff.SetRange("Sales Line No.","Order Line No.");
                    if CallOff.FindFirst() then
                    CallOffNo := CallOff."Call-Off ID";
                    Booking.Reset();
                    Booking.SetRange("Booking No.",CallOff."Booking No.");
                    if Booking.FindFirst() then begin
                        "Equipment Type" := format(Booking."Equipment Type");
                        PortofDestination := Booking."Final Destination";
                        bookingno := Booking."Booking No.";
                        OceanFreight:= Booking."Ocean Freight";
                        QtyContainer := Booking."Number of Equipment";
                        if Booking."Number of Equipment" <> 0 then
                            ContainerSize := Format(Booking."Number of Equipment") +' X '+ format(Booking."Equipment Type");
                        ForwAgnt.Reset();
                        ForwAgnt.SetRange("Forwarding Agent", Booking."Forwarding Agent");
                        if ForwAgnt.FindFirst() then
                            ForwCharges := ForwAgnt.Charges;
                        Surv.Reset();
                        Surv.SetRange(Surveyor,Booking. "Surveyor Description");
                        if Surv.FindFirst() then
                            SurvCharges := Surv.Charges;

                        DepotList.Reset();
                        DepotList.SetRange("Booking No.", Booking."Booking No.");
                        if DepotList.FindFirst() then begin
                            Haulage.Reset();
                            Haulage.SetRange("Port of Loading", Booking."Port of Loading");
                            Haulage.SetRange("Equipment Type", Booking."Equipment Type");
                            Haulage.SetRange(Haulage, Booking."Haulage Company");
                            // Haulage.SetRange("Depot ", DepotList.Depot);
                            if Haulage.FindFirst() then begin
                                HaulageCharge := Haulage.Charges
                            end;   
                    LocalCharges.Reset();
                    LocalCharges.SetRange(Agent, Booking."Agent ");
                    LocalCharges.SetRange(Carier, Booking."Carrier ");
                    LocalCharges.SetRange("Port of Loading", Booking."Port of Loading");
                    LocalCharges.SetRange("Vehicle/Equipment Type", Booking."Equipment Type");
                    LocalCharges.SetRange("DG(Yes/No)", Booking."Dangerous Goods");
                    if LocalCharges.FindFirst() then begin
                        THC := LocalCharges.THC;
                        ThcCurr := LocalCharges."THC Currency Code";
                        DOX := LocalCharges.DOX;
                        DoxCurr := LocalCharges."DOX Currency Code";
                        SEAL := LocalCharges.Seal;
                        SealCurr := LocalCharges."SEAL Currency Code";
                        CurrCode := LocalCharges."Currency Code";
                        if booking."Telex Charges Applicable" = true then begin
                            TelexChar := LocalCharges."Telex Charges";
                        end;
                        TelexCurr := LocalCharges."Telex Currency Code";
                    end;
                   SalesCallOff.Reset();
                    SalesCallOff.SetRange("Sales Order No.", "Order No.");
                    SalesCallOff.SetRange("Booking No.",Booking."Booking No.");
                    if SalesCallOff.FindFirst() then begin                        
                        shipment.Reset();
                        shipment.SetRange(Code, SalesCallOff."Shipment Method Code");
                        if shipment.FindFirst() then
                            if shipment."Insurance Premium Applicable" = true then begin
                                salestrip.Reset();
                                salestrip.SetRange("Booking No.", SalesCallOff."Booking No.");
                                salestrip.SetRange("Call-Off No.",SalesCallOff. "Call-off ID");
                                if salestrip.FindFirst() then begin
                                    NewUnit := salestrip."Unit Cost";
                                    repeat
                                        totalQty += salestrip."Quantity Loaded";
                                    until salestrip.Next() = 0;
                                    packing.Reset();
                                    packing.SetRange(Code, SalesCallOff."Packing Types");
                                    if packing.FindFirst() then
                                        newTotal := totalQty * 0.011 * packing."Insurance %" * newUnit;
                                end;
                                // newTotal := totalQty;
                            end;
                    end;                     
                end;
            
            end;
                    SalesBlanketOrder.Reset();
                    SalesBlanketOrder.SetRange("Document Type",SalesBlanketOrder."Document Type"::"Blanket Order");
                    SalesBlanketOrder.SetRange("No.","Blanket Order No.");
                    if SalesBlanketOrder.FindFirst() then begin
                        AgrDate := SalesBlanketOrder."Document Date";
                        CustPONO := SalesBlanketOrder."Your Reference";
                        IncotermDestination := SalesBlanketOrder."Incoterm Destination";
                        IncoYear := SalesBlanketOrder."Incoterm Year";
                        incotermTerm := SalesBlanketOrder."Shipment Method Code";
                         if CustomerRec.get(SalesBlanketOrder."Agent Name") then
                            Agent := CustomerRec."No.";
                            AgentDesc := CustomerRec.Name;

                            if ItemCategoryRec.Get("Item Category Code") then
                            ItemCategoryname := ItemCategoryRec.Description;

                            FORAmt := "Unit Price" * Quantity;
                            if "Sales Invoice Header"."Currency Factor" = 0 then
                            LocalAmt := FORAmt
                            else
                            LocalAmt := FORAmt / "Sales Invoice Header"."Currency Factor";
                        
                         if SalesBlanketOrder."Project Element" <> '' then
                            if ProjectElement.Get(SalesBlanketOrder."Project Element") then begin
                                ProjElement := ProjectElement.Description;
                                if ProjectElement."% Value" <> 0 then
                                    // CommissionAmt := ("Line Amount" * ProjectElement."% Value") / 100
                                    CommissionAmt := ProjectElement."% Value" / 100 * LocalAmt
                                else if ProjectElement."Rate Per MT" <> 0 then
                                    CommissionAmt := ProjectElement."Rate Per MT" * Quantity * 1/CurrExch;
                            end;
                end;
            End;
            
            }
            trigger OnAfterGetRecord()
            var 
                SalespersonRec :Record "Salesperson/Purchaser";
                countryReg:Record "Country/Region";
                SaleTrip: Record "Sales_Trip_Planner_POC-Log_Shp";
                SalesCallOff:Record "SalesCall-offHdr_POC-Log_Shp";
            begin
                Clear(SalesPersonName);
                Clear(NewReg);
                Clear(RSPOtext);
                Clear(CountryName);
                Clear(CurrencyCode);
                Clear(Currencyrate);
                Clear(CustGroupCode);
                Clear(CustGroupDesc);
                Clear(ProjElement);
                if SalespersonRec.Get("Salesperson Code") then
                    SalesPersonName := SalespersonRec.Name;
                if countryReg.Get("Sell-to Country/Region Code") then begin
                    NewReg := countryReg."EU Country/Region Code";  
                    CountryName := countryReg.Name;
                end;
                if CustPostingGroup.Get("Customer Posting Group") then begin
                    CustGroupCode := CustPostingGroup."Customer Group Code";
                    CustGroupDesc := CustPostingGroup."Customer group Description";
                end;
                    SalesCallOff.Reset();
                    SalesCallOff.SetRange("Sales Order No.", "Order No.");
                    if SalesCallOff.FindFirst() then begin
                         if SalesCallOff."RSPO MB" = true then
                            RSPOtext:= 'RSPO MB-GRADE';
                        if SalesCallOff."RSPO SG" = true then
                            RSPOtext := 'RSPO SG-GRADE';
                    end;  
                    if "Currency Code" = '' then begin
                        CurrencyCode := GLSetup."LCY Code";
                        Currencyrate := 1;                       
                    end else begin
                        CurrencyCode := "Currency Code";
                        Currencyrate := 1/"Currency Factor";
                    end;
                         
            end;

            trigger OnPreDataItem()
            begin
                // SetRange("Posting Date",StartDate,EndDate);
            end;
        }
    }
    requestpage
    {
        layout
        {
            area(Content)
            {
                group(GroupName)
                {
                               
                }
            }
        }
    

        trigger OnOpenPage()
        begin
            // StartDate := Today;
            // EndDate := Today;
        end;
    } 
     rendering
    {
        layout(LayoutName)
        {
            Type = RDLC;
            LayoutFile = './Report/Report 50207 Sales_Report_SI_Commission.rdl';
        }
    } 
     labels
    {
        SalesReportCaptionLbl='Sales Report with SI and Commission';
        StartDateCaptionLbl='Start Date :' ;
        EndDateCaptionLbl='End Date :';
        Grand_Total = 'Grand Total ';
    }
    trigger OnPreReport()
        begin
           GLSetup.Get();
        end;
    var
    incotermTerm : code[10];
    "Equipment Type" : Text;
    NewUnit: Decimal;
SealCurr,DoxCurr,CurrCode : code[10];

        TelexCurr: code[30];
        THC: Decimal;
        ThcCurr : code[20];
    
        SalesBlanketOrder:Record "Sales Header";
        GLSetup :Record "General Ledger Setup";
        Port_POCLog_Shp : Record "Port_POC-Log_Shp";
        CustPostingGroup: Record "Customer Posting Group";
        ItemRec:Record Item;
        CountryName,CustGroupDesc:Text;
        StartDate,EndDate,AgrDate: Date;
        SumNetPrice,SumDelMT,SumInvQtyMT, FORAmt,LocalAmt,Currencyrate,CommissionAmt: Decimal;
        IncotermDestination,IncoYear,ItemCategoryname,SalesPersonName,PackingDesc,RSPOtext,
        CurrencyCode,Agent,AgentDesc,businessArea,CombineReferNo,ContainerSize,ProjElement:text;
        PortofDestination,bookingno,NewReg,CallOffNo,CustGroupCode:Code[20];
        CustPONO,AgentBookingNo,CarrierBookingNo :Code[50];
        HaulageCharge,SurvCharges,ForwCharges,OceanFreight, newTotal,totalQty,DOX,SEAL: Decimal;
        TelexChar : code[30];
        QtyContainer:Integer;
      

    procedure clearVariable()
    begin
        clear(incotermTerm);
        Clear(IncoYear);
        Clear(IncotermDestination);
        Clear(PortofDestination);
        Clear(AgrDate);
        Clear(CustPONO);
        Clear(ItemCategoryname);
        Clear(PackingDesc);
        Clear(FORAmt);
        Clear(LocalAmt);
        Clear(businessArea);
        Clear(Agent);
        Clear(AgentDesc);
        Clear(CommissionAmt);
        Clear(SalesPersonName);
        Clear(bookingno);
        Clear(CombineReferNo);
        Clear(ContainerSize);
        Clear(QtyContainer);
        Clear(newTotal);
        Clear(totalQty);
        Clear(HaulageCharge);
        Clear(SurvCharges);
        Clear(ForwCharges);
        Clear(TelexChar);
        Clear(OceanFreight);
        // Clear(NewReg);
        Clear(CallOffNo);
        Clear(ProjElement);
      end;
}

      
        
    


            

   
