report 50005 "Copy Cost Structure"
{
    UsageCategory = ReportsAndAnalysis;
    ApplicationArea = All;
    ProcessingOnly = true;

    dataset
    {
        dataitem("Cost Sheet Structure"; "Cost Sheet Structure")
        {
            DataItemTableView = sorting("Structure Code", "Item No.") where(Certified = filter(true));
            RequestFilterFields = "Structure Code";
            trigger OnPreDataItem()
            begin
                StrCode2 := GetFilter("Structure Code");
                /*   if GetFilter("Document No.") = '' then
                      Error('Document No. must not be blank');
                  if GetFilter(Month) = '' then
                      Error('Month must not be blank'); 
                if CopyToMonth = CopyToMonth::" " then
                    Error('Copy to must not be blank');*/
            end;

            trigger OnPostDataItem()
            begin
                for i := 0 to NoOfPeriods do begin
                    FiscalYearStartDate := CalcDate(PeriodLength, FiscalYearStartDate);
                    //FiscalYearStartDate := CalcDate(PeriodLength, Today);
                    // CopyStructureLine("Cost Sheet Structure", "Structure Code", i, FiscalYearStartDate);
                    CopyStructureLine("Cost Sheet Structure", i, FiscalYearStartDate, StrCode2);
                    FiscalYearStartDate := GetNextMonthStartDate(FiscalYearStartDate);

                end
            end;

        }
    }

    requestpage
    {
        layout
        {
            area(Content)
            {
                group(Options)
                {
                    Caption = 'Options';

                    field(StartingDate; FiscalYearStartDate)
                    {
                        ApplicationArea = Basic, Suite;
                        Caption = 'Starting Date';
                        ToolTip = 'Specifies the date from which the report or batch job processes information.';
                    }
                    field(NoOfPeriods; NoOfPeriods)
                    {
                        ApplicationArea = Basic, Suite;
                        Caption = 'No. of Periods';
                        ToolTip = 'Specifies how many accounting periods to include.';
                    }
                    field(PeriodLength; PeriodLength)
                    {
                        ApplicationArea = Basic, Suite;
                        Caption = 'Period Length';
                        ToolTip = 'Specifies the period for which data is shown in the report. For example, enter "1M" for one month, "30D" for thirty days, "3Q" for three quarters, or "5Y" for five years.';
                    }
                }
            }
        }

        actions
        {
            area(processing)
            {
                action(ActionName)
                {
                    ApplicationArea = All;

                }
            }
        }
        trigger OnOpenPage()
        begin
            if NoOfPeriods = 0 then begin
                NoOfPeriods := 12;
                Evaluate(PeriodLength, '<1M-1M>');
            end;
            /*  if AccountingPeriod.Find('+') then
                 FiscalYearStartDate := AccountingPeriod."Starting Date"; */
            FiscalYearStartDate := Today;
        end;
    }
    procedure InitializeRequest(NewNoOfPeriods: Integer; NewPeriodLength: DateFormula; StartingDate: Date)
    begin
        NoOfPeriods := NewNoOfPeriods;
        PeriodLength := NewPeriodLength;
        if AccountingPeriod.FindLast() then
            FiscalYearStartDate := AccountingPeriod."Starting Date"
        else
            FiscalYearStartDate := StartingDate;
    end;

    procedure GetNextMonthStartDate(TodayDate: Date): Date
    var
        CurrentMonth: Integer;
        CurrentYear: Integer;
        NextMonth: Integer;
        NextYear: Integer;
    begin
        CurrentMonth := DATE2DMY(TodayDate, 2); // 2 corresponds to month
        CurrentYear := DATE2DMY(TodayDate, 3); // 3 corresponds to year

        NextMonth := CurrentMonth + 1;
        NextYear := CurrentYear;

        // Check if next month is in the next year
        if NextMonth > 12 then begin
            NextMonth := 1;
            NextYear := NextYear + 1;
        end;

        // Return the first day of the next month
        exit(DMY2DATE(1, NextMonth, NextYear));
    end;

    protected var
        FiscalYearStartDate: Date;

    var
        CopyFromStr: Code[20];
        CopyFromMonth: Enum Month;
        CopyToMonth: Enum Month;
        StrCode2: Code[20];
        vYear: Integer;
        AccountingPeriod: Record "Accounting Period";
        InvtSetup: Record "Inventory Setup";
        PeriodLength: DateFormula;
        NoOfPeriods: Integer;
        FiscalYearStartDate2: Date;
        FirstPeriodStartDate: Date;
        FirstPeriodLocked: Boolean;
        i: Integer;
        HideDialog: Boolean;
        CR: Report "Create Fiscal Year";
        CreateAndCloseQst: Label 'The new fiscal year begins before an existing fiscal year, so the new year will be closed automatically.\\Do you want to create and close the fiscal year?';
        CreateQst: Label 'After you create the new fiscal year, you cannot change its starting date.\\Do you want to create the fiscal year?';
}