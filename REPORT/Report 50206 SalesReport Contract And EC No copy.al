report 50206 "Sales_Report_Contract_EC_No"
{
    ApplicationArea = All;
    Caption = 'Sales Report Contract EC No';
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
            column(Document_Date;"Document Date"){}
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
             column(Sales_Person; SalesPersonName) { }
             column(StartDate; StartDate) { }
            column(EndDate; EndDate) { }
            column(Package_Tracking_No_;"Package Tracking No."){}
            column(IncotermTerm;"Shipment Method Code")        
            {}
            column(Posting_Date;"Posting Date"){}
            column(RSPOtext;RSPOtext){}
          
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
                column(PackingDesc;PackingDesc){}
                column(Unit_of_Measure_Code;"Unit of Measure Code"){}
                column(Quantity;Quantity){}                
               
                dataitem("Sales_Trip_Planner_POC-Log_Shp"; "Sales_Trip_Planner_POC-Log_Shp")
                {
                    DataItemLinkReference = "Sales Invoice Line";
                    DataItemLink = "Sales Order No." = field("Order No."), "Sales Order Line No." =field( "Order Line No." ), "Item no." =field("No.");

                column(WbTicketNo; "WB Ticket No.")
                {}
                column(Equipment_Type;"Equipment Type")
                {}
                column(VehichleNo; "Vehicle/Equipment No.")
                {}
                column(Quantity_Loaded;"Quantity Loaded"){}
                column(Original_Quantity;"Original Quantity"){}
                column(Port_Of_Loading;PortOfLoadingDesc)
                {}
                column(Booking_No_;"Booking No.")
                {} 
                column(Call_Off_No_;calloffno){}
                column(portofDischarge;portofDischarge){}
                
                trigger OnAfterGetRecord()
                var
                Booking: record "Booking Header_POC-Log_Shp";
                begin
                    // Clear(portofDischarge);
                    Clear(PortOfLoadingDesc);
                    // Clear(calloffno);
                    // if Port_POCLog_Shp.Get("Port Of Loading") then
                    //     PortOfLoadingDesc := Port_POCLog_Shp.Description;

                    Booking.Reset();
                    Booking.SetRange("Booking No." ,"Booking No.");
                    // Booking.SetRange("Sales Order No.", "Sales Order No.");
                    // Booking.SetRange("Sales Line No.","Sales Order Line No.");
                    if Booking.FindFirst() then begin
                          CallOffNo := Booking."Call-Off ID";
                        CallOffNo := Booking."Call-Off ID";
                       Port_POCLog_Shp.Reset();
                       Port_POCLog_Shp.SetRange(Code,Booking."Port of Discharge");
                       if Port_POCLog_Shp.FindFirst() then
                       portofDischarge := Port_POCLog_Shp.Description;

                       Port_POCLog_Shp2.Reset();
                       Port_POCLog_Shp2.SetRange(Code,Booking."Port of Loading");
                       if Port_POCLog_Shp2.FindFirst() then
                        PortOfLoadingDesc := Port_POCLog_Shp2.Description;
                    end;
                end;
                }  

                trigger OnAfterGetRecord()
                var
                    ItemCategoryRec :Record "Item Category";
                    SalesCallOff: Record "SalesCall-offHdr_POC-Log_Shp";
                    Booking:Record "Booking Header_POC-Log_Shp";
                    CurrExch :Decimal;
                begin
                    Clear(IncoYear);
                    Clear(IncotermDestination);
                    Clear(PortofDestination);
                    Clear(AgrDate);
                    Clear(CustPONO);
                    Clear(ItemCategoryname);
                    Clear(PackingDesc);
                    Clear(FORAmt);
                    Clear(LocalAmt);
                    Clear(calloffno);
                    Clear(portofDischarge);
                    SalesCallOff.Reset();
                    SalesCallOff.SetRange("Sales Order No.", "Order No.");
                    if SalesCallOff.FindFirst() then begin
                        IncotermDestination := SalesCallOff."Incoterm Destination";
                        if SalesCallOff.Type = SalesCallOff.Type::Export then begin
                            IncoYear := SalesCallOff."Incoterm Year";
                        end;
                    end;
                     Booking.Reset();
                    Booking.SetRange("Sales Order No.", "Order No.");
                    if Booking.FindFirst() then begin
                        PortofDestination := Booking."Final Destination";
                        // calloffno := Booking."Call-Off ID";
                        //  portofDischarge := Booking."Port of Discharge Description";
                    end;
                    SalesBlanketOrder.Reset();
                    SalesBlanketOrder.SetRange("Document Type",SalesBlanketOrder."Document Type"::"Blanket Order");
                    SalesBlanketOrder.SetRange("No.","Blanket Order No.");
                    if SalesBlanketOrder.FindFirst() then begin
                        AgrDate := SalesBlanketOrder."Document Date";
                        CustPONO := SalesBlanketOrder."Your Reference";
                    end;
                    if ItemCategoryRec.Get("Item Category Code") then
                        ItemCategoryname := ItemCategoryRec.Description;

                        FORAmt := "Unit Price" * Quantity;
                        if "Sales Invoice Header"."Currency Factor" = 0 then
                        LocalAmt := FORAmt
                        else
                        LocalAmt := FORAmt / "Sales Invoice Header"."Currency Factor";
                end;
            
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
                if SalespersonRec.Get("Salesperson Code") then
                    SalesPersonName := SalespersonRec.Name;
                if countryReg.Get("Sell-to Country/Region Code") then begin
                    NewReg := countryReg."EU Country/Region Code";  
                    CountryName := countryReg.Name;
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
                        Currencyrate := 1/ "Currency Factor";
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
            LayoutFile = './Report/Report 50206 SalesReport Contract And EC No.rdl';
        }
    } 
     labels
    {
        SalesReportCaptionLbl='Sales Report with Contract and EC No';
        StartDateCaptionLbl='Start Date :' ;
        EndDateCaptionLbl='End Date :';
        Grand_Total = 'Grand Total ';
    }
    trigger OnPreReport()
        begin
           GLSetup.Get();
        end;
    var
    Port_POCLog_Shp2 : Record "Port_POC-Log_Shp";
        SalesBlanketOrder:Record "Sales Header";
        GLSetup :Record "General Ledger Setup";
        Port_POCLog_Shp : Record "Port_POC-Log_Shp";
        CountryName:Text;
        StartDate: Date;
        EndDate: Date;
        SumNetPrice,SumDelMT,SumInvQtyMT, FORAmt,LocalAmt,Currencyrate: Decimal;
      IncotermDestination,IncoYear,ItemCategoryname,SalesPersonName,PackingDesc,RSPOtext,
       CurrencyCode,PortOfLoadingDesc,PortOfDiscDesc,portofDischarge :text;
      PortofDestination,calloffno:Code[20];
      CustPONO :Code[50];
      AgrDate :Date;
      NewReg:Code[20];
      
}

      
        
    


            

   
