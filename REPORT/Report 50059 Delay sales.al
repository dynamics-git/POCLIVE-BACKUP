report 60132 "Delay Sales"
{
    Caption = 'Delay Sales Contract';
    DefaultLayout = RDLC;
    RDLCLayout = './src/RDLC/Delay Sales.rdlc';
    //PreviewMode = PrintLayout;
    ApplicationArea = All;
    UsageCategory = ReportsAndAnalysis;

    dataset
    {
        dataitem("Sales Header"; "Sales Header")
        {
            DataItemTableView = sorting("No.", "Document Type") where("Document Type" = filter('Order'), "No." = filter(<> ''));
            RequestFilterFields = "Currency Code", "Sell-to Customer Name","Gen. Bus. Posting Group";
            column(Document_Date; "Document Date")
            {
            }
            // column(Blanket_Order_No_; "Blanket Order No.")
            // {
            // }
            column(Order_Date; "Order Date")
            {
            }
            column(Start_Date; "Start Date")
            {
            }
            // this is the new comment
            column(Valid_To; "Valid To")
            {
            }
            column(Due_Date; "Due Date")
            {
            }
            column(Sell_to_Customer_No_; "Sell-to Customer No.")
            {
            }
            column(Sell_to_Customer_Name; "Sell-to Customer Name")
            {
            }
            column(Payment_Terms_Code; "Payment Terms Code")
            {
            }
            column(Salesperson_Code; "Salesperson Code")
            {
            }
            column(CompName; CompName)
            {
            }
            dataitem("Sales Line"; "Sales Line")
            {
                DataItemLink = "Document No." = field("No.");
                DataItemTableView = sorting("Document Type", "Document No.", "Line No.") where("Blanket Order No." = filter(<> ''), "Outstanding Quantity" = filter(<> 0), "Document Type" = filter('Order'));
                column(Blanket_Order_No_2;
                "Blanket Order No.")
                {
                }
                column(Document_No_; "Document No.")
                {
                }
                column(Blanket_Order_No_; "Blanket Order No.") { }
                column(Description; Description)
                {
                }
                column(Unit_Price; "Unit Price")
                {

                }
                column(Quantity; Quantity)
                {

                }
                column(Unit_of_Measure; "Unit of Measure")
                {

                }
                column(Qty__Shipped__Base_; "Qty. Shipped (Base)")
                {

                }
                column(Quantity_Shipped; "Quantity Shipped")
                {

                }
                column(Currency_Code; NewCurr) { }

                // column(Outstanding_Amount__LCY_;"Outstanding Amount (LCY)"){}
                // column(Line_Amount;"Line Amount"){}

                column(CurrRate; CurrRate)
                {

                }
                column(BasePrice; BasePrice)
                {


                }
                column(TotalOsAmt; TotalOsAmt)
                {

                }
                column(TotalOSQty; TotalOSQty)
                {

                }
                column(Outstanding_Amount; "Outstanding Amount") { }



                trigger OnAfterGetRecord()
                var
                    Currency: Record Currency;
                    salesline: Record "Sales Line";
                    generalLedger: Record "General Ledger Setup";
                begin
                    if ("Blanket Order No." <> '') AND ("Document Type" = "Document Type"::Order) then begin
                        if "Currency Code" = '' then
                            generalLedger.get();
                        if generalLedger.FindFirst() then
                            NewCurr := generalLedger."LCY Code";
                        if "Currency Code" <> ''
                        then
                            NewCurr := "Currency Code";
                        CurrRate := 0;
                        TotalOSQty := "Outstanding Quantity"; //10-12 = -2
                        TotalQsAmount := "Unit Price" * TotalOSQty; //100 *-2 = -200
                        Currency.Reset();
                        Currency.SetRange(Code, "Currency Code");
                        if Currency.FindFirst() then begin
                            // Currency.CalcFields(cust)
                            // currExcRate := Currency.

                            salesline.Reset();
                            salesline.SetRange("Document No.", "Document No.");
                            if salesline.FindFirst() then begin
                                OutAmt := "Outstanding Amount";
                                OutAmtLcy := "Outstanding Amount (LCY)";
                            end;

                        end;
                        if ("Line Amount" <> 0) then begin //AND ("Outstanding Amount (LCY)" <> 0) and ("Outstanding Amount" <> 0) AND ("Currency Code" = '') then begin
                            if ("Currency Code" <> '') and ("Outstanding Amount" = 0) then
                                CurrRate := 0;
                            if "Currency Code" = '' then
                                CurrRate := 1;
                            if ("Currency Code" <> '') and ("Outstanding Amount" <> 0) then
                                CurrRate := "Outstanding Amount (LCY)" / "Outstanding Amount";
                        end;
                        BasePrice := "Unit Price" * CurrRate;
                        //**Total OS Amount (RM):** Total OS Qty * Curr_Rate
                        TotalOsAmt := TotalOSQty * BasePrice;
                    end;
                end;

            }
            trigger OnAfterGetRecord()
            var
                CompanyInfo: Record "Company Information";
            begin
                if ("No." <> '') AND ("Document Type" = "Document Type"::Order) then begin
                    CompanyInfo.get();
                    if CompanyInfo.FindFirst() then begin
                        CompName := CompanyInfo.Name;
                    end;
                end;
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
        NewCurr: code[10];
        OutAmtLcy: Decimal;
        OutAmt: Decimal;

        CompName: text[100];
        TotalOsAmt: Decimal;
        BasePrice: Decimal;
        CurrRate: Decimal;
        TotalQsAmount: Decimal;
        TotalOSQty: Decimal;
        myInt: Integer;
}