report 50204 "Sales Report"
{
    ApplicationArea = All;
    Caption = 'Sales Report';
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
            RequestFilterFields = Type;
           column(companyName; CompanyProperty.DisplayName()) { }
           column(Order_No_;"Order No."){}
            column(No_SalesInvoiceHeader; "No.") { }
            column(SelltoCustomerName_SalesInvoiceHeader; "Sell-to Customer Name"){}
            column(AgrDate; AgrDate) { }
            column(PO_No; "Your Reference") { } // need your referenec instead of cust po from blanket
            column(Country; "Sell-to Country/Region Code") { }
            column(Currency_Code; CurrencyCode) { }
             column(Currency_Rate; Currencyrate) { }
             column(Currency_Factor; Currencyrate ){}
            column(Payment_Term; "Payment Terms Code") { }
            column(Port_of_Destination; "Ship-to Code") { }
             column(Sales_Person; SalesPersonName) { }
             column(StartDate; StartDate) { }
            column(EndDate; EndDate) { }
            column(Package_Tracking_No_;"Package Tracking No."){}
            column(IncotermTerm;"Shipment Method Code")        
            {}
            column(Posting_Date;"Posting Date"){}
            column(Type;Type){}          
            // column(inco)
          
            dataitem("Sales Invoice Line"; "Sales Invoice Line")
            {
                 DataItemTableView = SORTING("Document No.", "Line No.");
                DataItemLink = "Document No." = field("No.");
                DataItemLinkReference="Sales Invoice Header";

                column(Item_No; "No.") {}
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
                column(SumDelMT;SumDelMT){}
                trigger OnAfterGetRecord()
                var
                    SalesShipmentLine:Record "Sales Shipment Line";
                    ItemCategoryRec :Record "Item Category";
                    SalesCallOff: Record "SalesCall-offHdr_POC-Log_Shp";
                    Booking:Record "Booking Header_POC-Log_Shp";
                    BookingLine:Record "SalesCall-offHdr_POC-Log_Shp";
                    CurrExch :Decimal;
                    PortPOC : Record "Port_POC-Log_Shp";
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
                    Clear(SumDelMT);
                    SalesShipmentLine.Reset();
                    SalesShipmentLine.SetRange("Order No.","Order No.");
                    SalesShipmentLine.SetRange("Order Line No.","Order Line No.");
                    if SalesShipmentLine.FindSet() then
                    begin
                        SalesShipmentLine.CalcSums(Quantity);
                        SumDelMT := SalesShipmentLine.Quantity;
                    end;
                    SalesCallOff.Reset();
                    SalesCallOff.SetRange("Sales Order No.", "Order No.");
                    if SalesCallOff.FindFirst() then begin
                        IncotermDestination := SalesCallOff."Incoterm Destination";
                        if SalesCallOff.Type = SalesCallOff.Type::Export then begin
                            IncoYear := SalesCallOff."Incoterm Year";
                        end;
                         BookingLine.Reset();
                        BookingLine.SetRange( "Call-off ID" ,SalesCallOff."Call-off ID");
                        BookingLine.SetRange( "Sales Order No.","Order No." );
                        // BookingLine.SetRange("Sales Line No.","Order Line No.");
                        if BookingLine.FindFirst() then
                            PortPOC.Reset();
                            PortPOC.SetRange(Code,BookingLine."Final Destination");
                            if PortPOC.FindFirst() then
                            PortofDestination := PortPOC.Description;
                    end;
                    //  Booking.Reset();
                    // Booking.SetRange("Sales Order No.", "Order No.");
                    // if Booking.FindFirst() then begin
                        // BookingLine.Reset();
                        // BookingLine.SetRange( "Booking No." ,Booking."Booking No.");
                        // BookingLine.SetRange( "Sales Order No.","Order No." );
                        // BookingLine.SetRange("Sales Line No.","Order Line No.");
                        // if BookingLine.FindFirst() then
                        //     PortofDestination := BookingLine."Final Destination";
                    // end;
                    SalesBlanketOrder.Reset();
                    SalesBlanketOrder.SetRange("Document Type",SalesBlanketOrder."Document Type"::"Blanket Order");
                    SalesBlanketOrder.SetRange("No.","Blanket Order No.");
                    if SalesBlanketOrder.FindFirst() then begin
                        AgrDate := SalesBlanketOrder."Document Date";
                        // CustPONO := SalesBlanketOrder."Your Reference";
                        PackingDesc := SalesBlanketOrder."Packing Description";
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
            begin
                GLSetup.Get();
                Clear(SalesPersonName);
                if SalespersonRec.Get("Salesperson Code") then
                    SalesPersonName := SalespersonRec.Name;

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
                SetRange("Posting Date",StartDate,EndDate);
            end;
        }
    }
    requestpage
    {
    SaveValues = true;

        layout
        {
            area(Content)
            {
                group(GroupName)
                {
                
                 field(StartDate; StartDate)
                {
                    Caption = 'Start Date';
                    ApplicationArea = All;
                }
                field(EndDate; EndDate)
                {
                    Caption = 'End Date';
                    ApplicationArea = All;
                }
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
            LayoutFile = './Report/Report 50204 SalesReport.rdl';
        }
    } 
     labels
    {
        SalesReportCaptionLbl='Sales Report';
        StartDateCaptionLbl='Start Date :' ;
        EndDateCaptionLbl='End Date :';
        Grand_Total = 'Grand Total ';
    }
trigger OnPreReport()
begin
    if StartDate = 0D then
    Error('Satrt Date must have a value');

    if EndDate = 0D then
    Error('End Date must have a value');
end;
trigger OnPostReport() 
Var 
SalesReport : Report "Sales Report";
begin
SalesReport.Run();
end;
    var
    GLSetup:Record "General Ledger Setup";
    SalesBlanketOrder:Record "Sales Header";
        StartDate: Date;
        EndDate: Date;
        SumNetPrice: Decimal;
        SumDelMT: Decimal;
        SumInvQtyMT: Decimal;
        FORAmt: Decimal;
        LocalAmt,Currencyrate: Decimal;
      IncotermDestination,IncoYear,ItemCategoryname,SalesPersonName,PackingDesc:text;
      PortofDestination, CurrencyCode:Code[20];
      CustPONO :Code[50];
      AgrDate :Date;
}

      
        
    


            

   
