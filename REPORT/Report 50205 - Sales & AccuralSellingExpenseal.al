report 50205 "Sales & AccuralSellingExpenses"
{
    UsageCategory = ReportsAndAnalysis;
    DefaultRenderingLayout = LayoutName;
    PreviewMode = PrintLayout;
    DataAccessIntent = ReadOnly;
    AllowScheduling = true;
    Caption = 'Sales Accrual Selling Expenses';
    ApplicationArea = All;
    dataset
    {
        dataitem("Sales Invoice Header"; "Sales Invoice Header")
        {
            DataItemTableView = sorting("No.");
            RequestFilterFields = "No.", "Posting Date";

            column(companyName; CompanyProperty.DisplayName()) { }
            column(Inv_No; "No.") { }
            column(Document_Date; "Document Date") { }
            column(Inv_Date; Format("Posting Date", 0, '<Year4>-<Month,2>-<Day,2>')) { }
            column(Acc_Date; Format("Posting Date", 0, '<Month,2>-<Year4>')) { }
            column(Month; Date2DMY("Posting Date", 2)) { }
            column(Year; Date2DMY("Posting Date", 3)) { }
            column(Cust_No; "Sell-to Customer No.") { }
            column(Cust_Name; "Sell-to Customer Name") { }
            column(Sell_to_Country_Region_Code; CountryName) { }
            column(Customer_Disc__Group; CustGroupDesc) { }
            column(AgrDate; AgrDate) { }
            column(PO_No; CustPONO) { }
            column(NewReg; NewReg) { }
            column(Currency_Code; CurrencyCode) { }
            column(Currency_Rate; Currencyrate) { }
            column(Currency_Factor; Currencyrate) { }
            column(Payment_Term; "Payment Terms Code") { }
            column(Port_of_Destination; "Ship-to Code") { }
            column(Sales_Person; SalesPersonName) { }
            column(StartDate; StartDate) { }
            column(EndDate; EndDate) { }
            column(Package_Tracking_No_; "Package Tracking No.") { }
            column(IncotermTerm; "Shipment Method Code")
            { }
            column(Curr_Code; "Currency Code") { }

            dataitem("Sales Invoice Line"; "Sales Invoice Line")
            {
                DataItemTableView = SORTING("Document No.", "Line No.");
                DataItemLink = "Document No." = field("No.");
                DataItemLinkReference = "Sales Invoice Header";
                column(Item_No; "No.") { }
                column(Line_No_; "Line No.") { }
                column(Agreement_No; "Blanket Order No.") { }
                column(Item_Description; Description) { }
                column(Item_Type_Description; ItemCategoryname) { }
                column(Order_No; "Order No.") { }
                column(Sell_to_Customer_No_; "Sell-to Customer No.") { }
                column(DocumentNo_SalesInvoiceLine; "Document No.") { }
                column(BlanketOrderNo_SalesInvoiceLine; "Blanket Order No.") { }
                column(Inv_DT; "Posting Date") { }
                column(Unit_Price; "Unit Price") { }
                column(Sum_of_Del_MT; "Quantity") { }
                column(Inv_Qty_MT; "Quantity") { }
                column(FOR_AMT; ForAmt) { }
                column(LOCAL_AMT; localAmt) { }
                column(IncotermDestination; IncotermDestination) { }
                column(PortofDestination; PortofDestination) { }
                column(IncoYear; IncoYear) { }
                column(PackingDesc; PackingDesc) { }
                column(Unit_of_Measure_Code; "Unit of Measure Code") { }
                column(Quantity; Quantity) { }
                column(AgentName; AgentName) { }
                column(BizArea; BizArea) { }
                column(CommissionAmt; CommissionAmt) { }
                column(Unit_Cost__LCY_; "Unit Cost (LCY)") { }
                column(COSAmt; Abs(COSAmt)) { }
                column(ProductGroup; ProductGroup) { }
                column(Line_Amount; "Line Amount" - COSAmt) { }
                column(Project_Element; ProjectElementDesc)
                { }
                trigger OnAfterGetRecord()
                var
                    SalesBlanketOrder: Record "Sales Header";
                    CustomerRec: Record Customer;
                    ItemRec: Record item;
                    ItemCategoryRec: Record "Item Category";
                    SalesCallOff: Record "SalesCall-offHdr_POC-Log_Shp";
                    Booking: Record "Booking Header_POC-Log_Shp";
                    DimSetEntry: Record "Dimension Set Entry";
                    ValueEntry: Record "Value Entry";
                    ProjectElement: Record "Project Element";
                    DefaultDim: Record "Default Dimension";
                    CurrExch: Decimal;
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
                    Clear(AgentName);
                    Clear(BizArea);
                    Clear(COSAmt);
                    Clear(ProductGroup);
                    Clear(ProjectElementDesc);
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
                    end;
                    SalesBlanketOrder.Reset();
                    SalesBlanketOrder.SetRange("Document Type", SalesBlanketOrder."Document Type"::"Blanket Order");
                    SalesBlanketOrder.SetRange("No.", "Blanket Order No.");
                    if SalesBlanketOrder.FindFirst() then begin
                        AgrDate := SalesBlanketOrder."Document Date";
                        CustPONO := SalesBlanketOrder."Your Reference";
                        if CustomerRec.get(SalesBlanketOrder."Agent Name") then
                            AgentName := CustomerRec.Name;

                        if "Sales Invoice Header"."Currency Factor" <> 0 then
                            CurrExch := "Sales Invoice Header"."Currency Factor"
                        else
                            CurrExch := 1;
                        // TMY / ADARSH / 28-5-25 have to move up becuase it is calculated with projectelement
                        if ItemCategoryRec.Get("Item Category Code") then
                            ItemCategoryname := ItemCategoryRec.Description;

                        FORAmt := "Unit Price" * Quantity;
                        if "Sales Invoice Header"."Currency Factor" = 0 then
                            LocalAmt := FORAmt
                        else
                            LocalAmt := FORAmt / "Sales Invoice Header"."Currency Factor";
                        // TMY / ADARSH / 28-5-25 have to move up becuase it is calculated with projectelement
                        if SalesBlanketOrder."Project Element" <> '' then
                            if ProjectElement.Get(SalesBlanketOrder."Project Element") then begin
                                ProjectElementDesc := ProjectElement.Description;
                                if ProjectElement."% Value" <> 0 then
                                    // CommissionAmt := ("Line Amount" * ProjectElement."% Value") / 100
                                    CommissionAmt := ProjectElement."% Value" / 100 * LocalAmt
                                else if ProjectElement."Rate Per MT" <> 0 then
                                    CommissionAmt := ProjectElement."Rate Per MT" * Quantity * 1/CurrExch;
                                    
                            end;
                    end;
                    // TMY / ADARSH / 28-5-25


                    // tmy / Adarsh /28-5-25 meed to move this up
                    // DimSetEntry.Reset();
                    // DimSetEntry.SetRange("Dimension Set ID", "Dimension Set ID");
                    // DimSetEntry.SetRange("Dimension Code", GLsetup."Shortcut Dimension 3 Code");
                    // if DimSetEntry.FindFirst() then
                    // BizArea := DimSetEntry."Dimension Value Code";
                    if ItemRec.Get("No.") then
                        BizArea := ItemRec."BUSINESS AREA";

                    ValueEntry.SetRange("Document No.", "Document No.");
                    ValueEntry.SetRange("Posting Date", "Posting Date");
                    ValueEntry.SetRange("Item No.", "No.");
                    ValueEntry.SetRange("Document Line No.", "Line No.");
                    if ValueEntry.FindSet() then
                        COSAmt := ValueEntry."Cost Posted to G/L";

                    DefaultDim.Reset();
                    DefaultDim.SetRange("Table ID", Database::Item);
                    DefaultDim.SetRange("No.", "No.");
                    DefaultDim.SetRange("Dimension Code", 'PRODUCTGRP');
                    if DefaultDim.FindSet() then
                        ProductGroup := DefaultDim."Dimension Value Code";
                end;
            }
            trigger OnAfterGetRecord()
            var
                CustPostingGroup: Record "Customer Posting Group";
                SalespersonRec: Record "Salesperson/Purchaser";
                countryReg: Record "Country/Region";
                SaleTrip: Record "Sales_Trip_Planner_POC-Log_Shp";
                SalesCallOff: Record "SalesCall-offHdr_POC-Log_Shp";
            begin
                Clear(SalesPersonName);
                Clear(NewReg);
                Clear(CountryName);
                Clear(CustGroupDesc);
                if SalespersonRec.Get("Salesperson Code") then
                    SalesPersonName := SalespersonRec.Name;
                if countryReg.Get("Sell-to Country/Region Code") then begin
                    NewReg := countryReg."EU Country/Region Code";
                    CountryName := countryReg.Name;
                end;

                if "Currency Code" = '' then begin
                    CurrencyCode := GLSetup."LCY Code";
                    Currencyrate := 1;
                end else begin
                    CurrencyCode := "Currency Code";
                    Currencyrate := 1 / "Currency Factor";
                end;

                if CustPostingGroup.Get("Customer Posting Group") then
                    CustGroupDesc := CustPostingGroup."Customer group Description";
            end;
        }
    }

    requestpage
    {
        layout
        {
            area(content)
            {

            }
        }


        trigger OnInit()
        begin
            StartDate := Today;
            EndDate := Today;
        end;
    }
    rendering
    {
        layout(LayoutName)
        {
            Type = RDLC;
            LayoutFile = './Report/Report 50205 - Sales & AccuralSellingExpenseal.rdl';
        }
    }
    labels
    {
        SalesReportCaptionLbl = 'Sum of Selling Expenses';
        StartDateCaptionLbl = 'Start Date :';
        EndDateCaptionLbl = 'End Date :';
        Grand_Total = 'Grand Total ';
    }
    trigger OnPreReport()
    begin
        GLsetup.Get();
    end;

    var
        GLsetup: Record "General Ledger Setup";
        GLAccount: Code[20];
        StartDate: Date;
        EndDate: Date;
        IncotermDestination, IncoYear, ItemCategoryname, SalesPersonName, PackingDesc, AgentName, ProductGroup : text;
        PortofDestination: Code[20];
        CustPONO: Code[50];
        AgrDate: Date;
        NewReg, portofDischarge, BizArea, CurrencyCode : Code[20];
        LocalAmt, FORAmt, COSAmt, CommissionAmt, Commissionper, ProjElementAMt, CurrencyRate : Decimal;
        CountryName, CustGroupDesc, ProjectElementDesc : Text;
}
