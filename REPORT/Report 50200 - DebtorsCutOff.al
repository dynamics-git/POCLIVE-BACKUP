report 50200 "Debtors Cut Off"
{
    ApplicationArea = All;
    Caption = 'Debtors Cut Off';
    UsageCategory = ReportsAndAnalysis;
    RDLCLayout = './Report/Report 50200 Debtors Cut Off.rdl';
    dataset
    {
        dataitem(CustLedgerEntry; "Cust. Ledger Entry")
        {
            RequestFilterFields = "Customer No.", "Posting Date";
            CalcFields = "Remaining Amount", "Remaining Amt. (LCY)", Amount, "Amount (LCY)";
            DataItemTableView = where(Open = filter(true)); //"Document Type" = filter(invoice | "credit memo"),

            column(HeaderText7; HeaderText[7])
            {
            }
            column(HeaderText6; HeaderText[6])
            {
            }
            column(HeaderText5; HeaderText[5])
            {
            }
            column(HeaderText4; HeaderText[4])
            {
            }
            column(HeaderText3; HeaderText[3])
            {
            }
            column(HeaderText2; HeaderText[2])
            {
            }
            column(HeaderText1; HeaderText[1])
            {
            }
            column(companyName; CompanyDisplayName)
            { }
            column(CustomerNo; "Customer No.")
            {
            }
            column(CustomerName; "Customer Name")
            {
            }
            column(DocumentDate; "Document Date")
            {
            }
            column(PostingDate; "Posting Date")
            {
            }
            column(DocumentType; "Document Type")
            {
            }
            column(DocumentNo; "Document No.")
            {
            }
            column(DueDate; "Due Date")
            {
            }
            column(DueDays; DueDays)
            {
            }
            column(Description; Description)
            {
            }
            column(Amount; Amount)
            {
            }
            column(AmountLCY; "Amount (LCY)")
            {
            }
            column(CurrencyCode; "Currency Code")
            {
            }
            column(CurrentRate; "Current Rate")
            {
            }
            column(SalespersonCode; "Salesperson Code")
            {
            }
            column(PaymentTermsCode; "Payment Terms Code")
            {
            }
            column(BlanketOrderNo; "Blanket Order No.")
            {
            }
            column(RemainingAmount; "Remaining Amount")
            {
            }
            column(RemainingAmtLCY; "Remaining Amt. (LCY)")
            {
            }
            column(RemainingAmt1; RemainingAmt[1]) { }
            column(RemainingAmtLCY1; RemainingAmtLCY[1]) { }
            column(RemainingAmt2; RemainingAmt[2]) { }
            column(RemainingAmtLCY2; RemainingAmtLCY[2]) { }
            column(RemainingAmt3; RemainingAmt[3]) { }
            column(RemainingAmtLCY3; RemainingAmtLCY[3]) { }
            column(RemainingAmt4; RemainingAmt[4]) { }
            column(RemainingAmtLCY4; RemainingAmtLCY[4]) { }
            column(RemainingAmt5; RemainingAmt[5]) { }
            column(RemainingAmtLCY5; RemainingAmtLCY[5]) { }
            column(RemainingAmt6; RemainingAmt[6]) { }
            column(RemainingAmtLCY6; RemainingAmtLCY[6]) { }
            column(RemainingAmt7; RemainingAmt[7]) { }
            column(RemainingAmtLCY7; RemainingAmtLCY[7]) { }
            trigger OnAfterGetRecord()
            var
                PeriodIndex: Integer;
            begin
                if "Remaining Amount" = 0 then
                    CurrReport.Skip();
                Clear(RemainingAmt);
                Clear(RemainingAmtLCY);
                Clear(DueDays);
                PeriodIndex := GetPeriodIndex("Due Date");
                RemainingAmt[PeriodIndex] := "Remaining Amount";
                RemainingAmtLCY[PeriodIndex] := "Remaining Amt. (LCY)";
                DueDays := EndingDate - "Due Date"; //WorkDate()
            end;

            trigger OnPreDataItem()
            begin
                SetRange("Posting Date", 0D, EndingDate);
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
                    field(EndingDate; EndingDate)
                    {
                        Caption = 'As of Until';
                    }
                }
            }
        }
        actions
        {
            area(Processing)
            {
            }
        }
        trigger OnOpenPage()
        begin
            if EndingDate = 0D then
                EndingDate := WorkDate;
        end;
    }

    trigger OnPreReport()
    begin
        CalcDates;
        CreateHeadings;
        CompanyDisplayName := COMPANYPROPERTY.DisplayName;
    end;

    var
        EndingDate: Date;
        PeriodLength: DateFormula;
        PeriodStartDate: array[7] of Date;
        PeriodEndDate: array[7] of Date;
        HeaderText: array[7] of Text[30];
        RemainingAmt: array[7] of Decimal;
        RemainingAmtLCY: array[7] of Decimal;
        CompanyDisplayName: Text;
        DueDays: Integer;
        AfterTok: Label '>';
        Text000: Label 'Not Due';
        Text002: Label 'days';

    local procedure CalcDates()
    var
        i: Integer;
        PeriodLength2: DateFormula;
    begin
        Evaluate(PeriodLength2, '-30D');
        PeriodEndDate[1] := DMY2Date(31, 12, 9999);
        PeriodStartDate[1] := EndingDate + 1;
        for i := 2 to ArrayLen(PeriodEndDate) do begin
            PeriodEndDate[i] := PeriodStartDate[i - 1] - 1;
            PeriodStartDate[i] := CalcDate(PeriodLength2, PeriodEndDate[i] + 1);
        end;
        PeriodStartDate[i] := 0D;
    end;

    local procedure CreateHeadings()
    var
        i: Integer;
    begin
        HeaderText[1] := Text000;
        i := 2;

        while i < ArrayLen(PeriodEndDate) do begin

            HeaderText[i] :=
              StrSubstNo('%1 - %2 %3', EndingDate - PeriodEndDate[i] + 1, EndingDate - PeriodStartDate[i] + 1, Text002);
            i := i + 1;
        end;
        HeaderText[i] := StrSubstNo('%1 %2 %3', AfterTok, EndingDate - PeriodStartDate[i - 1] + 1, Text002);
    end;

    local procedure GetPeriodIndex(Date: Date): Integer
    var
        i: Integer;
    begin
        for i := 1 to ArrayLen(PeriodEndDate) do
            if Date in [PeriodStartDate[i] .. PeriodEndDate[i]] then
                exit(i);
    end;
}
