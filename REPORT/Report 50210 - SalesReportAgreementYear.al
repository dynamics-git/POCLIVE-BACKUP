report 50210 "Sales Report Agreement Year"
{
    ApplicationArea = All;
    Caption = 'Sales Report Agreement Year';
    UsageCategory = ReportsAndAnalysis;
    RDLCLayout = './Report/Report 50210 - Sales Report Agreement Year.rdl';
    dataset
    {
        dataitem(SalesHeader; "Sales Header")
        {
            DataItemTableView = where("Document Type" = filter("Blanket Order"));
            RequestFilterFields = Type, "Document Date", "Sell-to County", "Product Grouping", "Sell-to Country/Region Code";

            column(TypeFilter; SalesHeader.GetFilter(Type)) { }
            column(DocDateFilter; SalesHeader.GetFilter("Document Date")) { }
            column(ProductGroupingFilter; SalesHeader.GetFilter("Product Grouping")) { }
            column(CountryRegionCodeFilter; SalesHeader.GetFilter("Sell-to Country/Region Code")) { }
            column(No; "No.")
            {
            }
            column(SelltoCustomerNo; "Sell-to Customer No.")
            {
            }
            column(SelltoCustomerName; "Sell-to Customer Name")
            {
            }
            column(DocumentDate; Format("Document Date", 0, '<Year4><Month,2><Day,2>'))
            {
            }
            column(ContractMonth; Format("Document Date", 0, '<Year4><Month,2>'))
            {
            }
            column(Year; Date2DMY("Document Date", 3)) { }
            column(SalespersonCode; "Salesperson Code")
            {
            }
            column(CurrencyCode; "Currency Code")
            {
            }
            column(PaymentTermsCode; "Payment Terms Code")
            {
            }
            column(ProductGrouping; "Product Grouping") { }
            column("Packing"; "Packing") { }
            column(Salesperson; Salesperson) { }
            column(Shipment_Method_Code; "Shipment Method Code") { }

            dataitem("Sales Line"; "Sales Line")
            {
                DataItemLinkReference = SalesHeader;
                DataItemLink = "Document No." = field("No."), "Document Type" = field("Document Type");

                column(No_; "No.") { }
                column(Description; ItemDesc) { }
                column(Description_2; ItemDesc2) { }
                column(Unit_of_Measure_Code; "Unit of Measure Code") { }
                column(Unit_Cost; "Unit Cost")
                { }
                column(Quantity; Quantity) { }
                column(Outstanding_Quantity; OutstandingQty) { }
                column(Quantity_Invoiced; QtyInvoiced) { }
                column(Quantity_Shipped; QtyShipped) { }
                column(itemCatgoryCode; itemCatgoryCode) { }
                column(itemCatgoryDesc; itemCatgoryDesc) { }

                trigger OnAfterGetRecord()
                var
                    Item: Record Item;
                    UOM: Record "Item Unit of Measure";
                begin
                    Clear(ItemDesc);
                    Clear(itemDesc2);
                    Clear(itemCatgoryCode);
                    Clear(itemCatgoryDesc);
                    clear(OutstandingQty);
                    Clear(QtyShipped);
                    clear(QtyInvoiced);

                    UOM.Reset();
                    UOM.SetRange("Item No.", "No.");
                    uom.SetFilter(Code, '=%1', 'KGS');
                    if uom.FindFirst() then begin
                        OutstandingQty := "Outstanding Quantity" / 1000;
                        QtyShipped := "Quantity Shipped" / 1000;
                        QtyInvoiced := "Quantity Invoiced" / 1000;
                    end;
                    if not uom.FindFirst() then begin
                        OutstandingQty := "Outstanding Quantity";
                        QtyShipped := "Quantity Shipped";
                        QtyInvoiced := "Quantity Invoiced";
                    end;

                    if RecItem.Get("No.") then begin
                        ItemDesc := RecItem.Description;
                        itemDesc2 := RecItem."Description 2";

                        If RecitemCatgoryCode.Get(RecItem."Item Category Code") then begin
                            itemCatgoryCode := RecitemCatgoryCode.Code;
                            itemCatgoryDesc := RecitemCatgoryCode.Description;
                        end;
                    end;
                end;

            }

            trigger OnAfterGetRecord()
            begin
                if SalespersonRec.Get("Salesperson Code") then
                    Salesperson := SalespersonRec.Name
                else
                    Salesperson := '';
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
        actions
        {
            area(Processing)
            {
            }
        }
    }
    var
        QtyInvoiced: Decimal;
        QtyShipped: Decimal;
        OutstandingQty: Decimal;
        SalespersonRec: Record "Salesperson/Purchaser";
        RecItem: Record Item;
        RecitemCatgoryCode: Record "Item Category";
        itemCatgoryCode: Code[20];
        ItemDesc, itemDesc2, itemCatgoryDesc : Text;
        Salesperson: Text;
}
