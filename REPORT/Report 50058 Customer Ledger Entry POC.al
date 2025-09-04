report 60131 "Customer Ledger Entry POC"
{
    UsageCategory = ReportsAndAnalysis;
    ApplicationArea = All;
    DefaultLayout = RDLC;
    RDLCLayout = './src/RDLC/Customer Ledger POC.rdlc';

    dataset
    {
        dataitem("Cust. Ledger Entry"; "Cust. Ledger Entry")
        {
            RequestFilterFields = "Currency Code", "Customer No.", "Document Type";
            DataItemTableView = sorting("Customer No.") where("Remaining Amt. (LCY)" = filter(<> 0), "Remaining Amount" = filter(<> 0));
            column(Posting_Date; "Posting Date")
            {
            }

            column(Document_Date; "Document Date")
            {

            }
            column(Document_Type; "Document Type")
            {

            }
            column(Document_No_; "Document No.")
            {

            }
            column(Customer_No_; "Customer No.")
            {

            }
            column(Customer_Name; "Customer Name")
            {

            }
            column(Salesperson_Code; "Salesperson Code")
            {

            }
            column(Description; Description)
            {

            }
            column(Payment_Terms_Code; "Payment Terms Code")
            {

            }
            column(Currency_Code; "Currency Code")
            {

            }
            column(Blanket_Order_No_; "Blanket Order No.")
            {

            }
            column(Due_Date; "Due Date")
            {

            }
            column(Amount; Amount)
            { //INV AMt

            }
            column(Amount__LCY_; "Amount (LCY)") //INV amt(RM)
            {

            }
            column(Remaining_Amt___LCY_; "Remaining Amt. (LCY)") //Remaining Amt. (RM)
            {

            }
            column(CurrRate; CurrRate)
            {

            }
            column(DueDays; DueDays)
            {

            }
            column(Remaining_Amount; "Remaining Amount")
            {

            }
            column(HDate; HDate)
            {

            }
            column(HID; HID)
            {

            }
            column(sum_rem; sum_rem)
            {

            }
            column(CompName; CompName)
            {

            }
            trigger OnAfterGetRecord()
            var
                CompInfo: Record "Company Information";
            begin
                CompInfo.get();
                if CompInfo.FindFirst() then begin
                    CompName := CompInfo.Name;
                end;
                sum_rem += "Remaining Amount";
                DueDays := WorkDate() - "Due Date"; // 7-14 = -7
                HDate := WorkDate();
                HID := UserId;
                if (StartDate <> 0D) OR (EndDate <> 0D) then
                    "Cust. Ledger Entry".SetRange("Posting Date", StartDate, EndDate);
            end;

            trigger OnPreDataItem()
            begin
                if (StartDate <> 0D) OR (EndDate <> 0D) then
                    "Cust. Ledger Entry".SetRange("Posting Date", StartDate, EndDate)

            end;
        }
    }


    requestpage
    {
        AboutTitle = 'Customer Ledgetr Entry PO';
        AboutText = 'Date Filter';
        layout
        {
            area(Content)
            {
                group("Date Filter")
                {

                    field(StartDate; StartDate)
                    {
                        ApplicationArea = all;
                    }
                    field(EndDate; EndDate)
                    {
                        ApplicationArea = all;
                    }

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
        CompName: Text[100];
        sum_rem: Decimal;
        HDate: date;
        HID: code[40];
        StartDate: Date;
        EndDate: Date;
        myInt: Integer;
        CurrRate: Decimal;
        "DueDays": Integer;
}