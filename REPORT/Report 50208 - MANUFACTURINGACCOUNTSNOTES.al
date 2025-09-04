report 50208 "MANUFACTURING ACCOUNTS NOTES"
{

    DefaultLayout = RDLC;
    RDLCLayout = './Report/Report 50208 - MANUFACTURINGACCOUNTSNOTES.rdl';
    // AdditionalSearchTerms = 'year closing,close accounting period,close fiscal year';
    ApplicationArea = Basic, Suite;
    Caption = 'Manufacturing Accounts Notes';
    PreviewMode = PrintLayout;
    UsageCategory = ReportsAndAnalysis;
    DataAccessIntent = ReadOnly;

    dataset
    {
        dataitem("G/L Account"; "G/L Account")
        {
            DataItemTableView = sorting("No.");
            RequestFilterFields = "No.", "Account Type", "Date Filter", "Date Filter 2", "Date Filter 3", "Date Filter 4", "Date Filter 5";
            column(STRSUBSTNO_Text000_PeriodText_; StrSubstNo(Text000, PeriodText))
            {
            }
            column(COMPANYNAME; COMPANYPROPERTY.DisplayName())
            {
            }
            column(PeriodText; PeriodText)
            {
            }
            column(G_L_Account__TABLECAPTION__________GLFilter; TableCaption + ': ' + GLFilter)
            {
            }
            column(GLFilter; GLFilter)
            {
            }
            column(G_L_Account_No_; "No.")
            {
            }
            column(Trial_BalanceCaption; Trial_BalanceCaptionLbl)
            {
            }
            column(CurrReport_PAGENOCaption; CurrReport_PAGENOCaptionLbl)
            {
            }
            column(Net_ChangeCaption; Net_ChangeCaptionLbl)
            {
            }
            column(BalanceCaption; BalanceCaptionLbl)
            {
            }
            column(G_L_Account___No__Caption; FieldCaption("No."))
            {
            }
            column(PADSTR_____G_L_Account__Indentation___2___G_L_Account__NameCaption; PADSTR_____G_L_Account__Indentation___2___G_L_Account__NameCaptionLbl)
            {
            }
            column(G_L_Account___Net_Change_Caption; G_L_Account___Net_Change_CaptionLbl)
            {
            }
            column(G_L_Account___Net_Change__Control22Caption; G_L_Account___Net_Change__Control22CaptionLbl)
            {
            }
            column(G_L_Account___Balance_at_Date_Caption; G_L_Account___Balance_at_Date_CaptionLbl)
            {
            }
            column(G_L_Account___Balance_at_Date__Control24Caption; G_L_Account___Balance_at_Date__Control24CaptionLbl)
            {
            }
            column(PageGroupNo; PageGroupNo)
            {
            }
            column(PeriodText2; PeriodText2) { }
            column(PeriodText3; PeriodText3) { }
            column(PeriodText4; PeriodText4) { }
            column(PeriodText5; PeriodText5) { }
            dataitem("Integer"; "Integer")
            {
                DataItemTableView = sorting(Number) where(Number = const(1));
                column(G_L_Account___No__; "G/L Account"."No.")
                {
                }
                column(PADSTR_____G_L_Account__Indentation___2___G_L_Account__Name; PadStr('', "G/L Account".Indentation * 2) + "G/L Account".Name)
                {
                }
                column(G_L_Account___Net_Change_; "G/L Account"."Net Change")
                {
                }
                column(G_L_Account___Net_Change__Control22; -"G/L Account"."Net Change")
                {
                    AutoFormatType = 1;
                }
                column(G_L_Account___Balance_at_Date_; "G/L Account"."Balance at Date")
                {
                }
                column(G_L_Account___Balance_at_Date__Control24; -"G/L Account"."Balance at Date")
                {
                    AutoFormatType = 1;
                }
                column(G_L_Account___Account_Type_; Format("G/L Account"."Account Type", 0, 2))
                {
                }
                column(No__of_Blank_Lines; "G/L Account"."No. of Blank Lines")
                {
                }
                column(netAmount1; netAmount[1])
                { }
                column(netAmount2; netAmount[2])
                { }
                column(netAmount3; netAmount[3])
                { }
                column(netAmount4; netAmount[4])
                { }
                column(netAmount5; netAmount[5])
                { }
                column(netAmount6; netAmount[6])
                { }
                column(netpercent1; netpercent[1]) { }
                column(netpercent2; netpercent[2]) { }
                column(netpercent3; netpercent[3]) { }
                column(netpercent4; netpercent[4]) { }
                column(netpercent5; netpercent[5]) { }
                column(netpercent6; netpercent[6]) { }
                column(Grandtotal1; Grandtotal[1]) { }
                column(Grandtotal2; Grandtotal[2]) { }
                column(Grandtotal3; Grandtotal[3]) { }
                column(Grandtotal4; Grandtotal[4]) { }
                column(Grandtotal5; Grandtotal[5]) { }
                column(Grandtotal6; Grandtotal[6]) { }
                column(varianceTotalPer; varianceTotalPer) { }
                dataitem(BlankLineRepeater; "Integer")
                {
                    DataItemTableView = sorting(Number);
                    column(BlankLineNo; BlankLineNo)
                    {
                    }

                    trigger OnAfterGetRecord()
                    begin
                        if BlankLineNo = 0 then
                            CurrReport.Break();

                        BlankLineNo -= 1;
                    end;
                }

                trigger OnAfterGetRecord()
                begin
                    BlankLineNo := "G/L Account"."No. of Blank Lines" + 1;
                end;
            }

            trigger OnAfterGetRecord()
            begin
                Clear(netAmount);
                Clear(netpercent);
                CalcFields("Net Change", "Balance at Date");
                netAmount[1] := "Net Change";
                if (Amtdivideby) and (netAmount[1] <> 0) then
                    netAmount[1] := netAmount[1] / 1000;
                if "Account Type" = "Account Type"::"End-Total" then begin
                    if (netAmount[1] <> 0) and (Grandtotal[1] <> 0) then
                        netpercent[1] := (netAmount[1] * 100) / Grandtotal[1];
                end;

                // i := 2;
                for i := 2 to ArrayLen(PeriodStartDate) do begin
                    GLAccount.Reset();
                    GLAccount.SetRange("No.", "No.");
                    GLAccount.SetRange("Date Filter", PeriodStartDate[i], PeriodEndDate[i]);
                    if GLAccount.FindSet() then
                        repeat
                            GLAccount.CalcFields("Net Change");
                            netAmount[i] += GLAccount."Net Change";
                            if (Amtdivideby) and (netAmount[i] <> 0) then
                                netAmount[i] := netAmount[i] / 1000;
                            if GLAccount."Account Type" = GLAccount."Account Type"::"End-Total" then begin
                                if (netAmount[i] <> 0) and (Grandtotal[i] <> 0) then
                                    netpercent[i] := (netAmount[i] * 100) / Grandtotal[i];
                            end;
                        until GLAccount.Next() = 0;
                    // i += 1;
                end;
                //Variance
                netAmount[6] := netAmount[3] - netAmount[4];
                if netAmount[6] <> 0 then begin
                    if (netAmount[3] = 0) and (netAmount[4] = 0) then
                        netpercent[6] := 0
                    else
                        if (netAmount[3] = 0) then
                            netpercent[6] := -100
                        else if (netAmount[4] = 0) then
                            netpercent[6] := 100
                        else
                            netpercent[6] := Round(((netAmount[3] - netAmount[4]) * 100) / netAmount[4], 1, '=');
                end;
                if ChangeGroupNo then begin
                    PageGroupNo += 1;
                    ChangeGroupNo := false;
                end;

                ChangeGroupNo := "New Page";
            end;

            trigger OnPreDataItem()
            begin
                PageGroupNo := 0;
                ChangeGroupNo := false;
                ManuSetup.Get();
                ManuSetup.TestField("Manufacturing Account");
                SetFilter("No.", ManuSetup."Manufacturing Account");

                i := 1;
                for i := 1 to ArrayLen(PeriodStartDate) do begin
                    GLAccount.Reset();
                    GLAccount.SetFilter("No.", ManuSetup."Manufacturing Account");
                    GLAccount.SetRange("Date Filter", PeriodStartDate[i], PeriodEndDate[i]);
                    GLAccount.SetRange("Account Type", GLAccount."Account Type"::"End-Total");
                    if GLAccount.FindSet() then
                        repeat
                            GLAccount.CalcFields("Net Change");
                            Grandtotal[i] += GLAccount."Net Change";
                        until GLAccount.Next() = 0;
                    if (Amtdivideby) and (Grandtotal[i] <> 0) then
                        Grandtotal[i] := Grandtotal[i] / 1000;
                    // i += 1;
                end;
                //Variance
                Grandtotal[6] := Grandtotal[3] - Grandtotal[4];
                if Grandtotal[6] <> 0 then begin
                    if (Grandtotal[3] = 0) and (Grandtotal[4] = 0) then
                        varianceTotalPer := 0
                    else
                        if (Grandtotal[3] = 0) then
                            varianceTotalPer := 100
                        else if (Grandtotal[4] = 0) then
                            varianceTotalPer := -100
                        else
                            varianceTotalPer := Round(((Grandtotal[3] - Grandtotal[4]) * 100) / Grandtotal[4], 1, '=');
                end;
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
                group(Option)
                {
                    field(Amtdivideby; Amtdivideby)
                    {
                        Caption = 'Amount divide by 1000';
                        ApplicationArea = all;
                    }
                }
            }
        }

        actions
        {
        }
    }

    labels
    {
    }

    trigger OnPreReport()
    begin
        "G/L Account".SecurityFiltering(SecurityFilter::Filtered);
        GLFilter := "G/L Account".GetFilters();
        PeriodStartDate[1] := "G/L Account".GetRangeMin("Date Filter");
        PeriodEndDate[1] := "G/L Account".GetRangeMax("Date Filter");
        PeriodStartDate[2] := "G/L Account".GetRangeMin("Date Filter 2");
        PeriodEndDate[2] := "G/L Account".GetRangeMax("Date Filter 2");
        PeriodStartDate[3] := "G/L Account".GetRangeMin("Date Filter 3");
        PeriodEndDate[3] := "G/L Account".GetRangeMax("Date Filter 3");
        PeriodStartDate[4] := "G/L Account".GetRangeMin("Date Filter 4");
        PeriodEndDate[4] := "G/L Account".GetRangeMax("Date Filter 4");
        PeriodStartDate[5] := "G/L Account".GetRangeMin("Date Filter 5");
        PeriodEndDate[5] := "G/L Account".GetRangeMax("Date Filter 5");
        PeriodText := "G/L Account".GetFilter("Date Filter");
        PeriodText2 := "G/L Account".GetFilter("Date Filter 2");
        PeriodText3 := "G/L Account".GetFilter("Date Filter 3");
        PeriodText4 := "G/L Account".GetFilter("Date Filter 4");
        PeriodText5 := "G/L Account".GetFilter("Date Filter 5");
    end;

    var
        GLAccount: Record "G/L Account";
        ManuSetup: Record "Manufacturing Setup";
        i: Integer;
        Amtdivideby: boolean;
        Text000: Label 'Period: %1';
        Trial_BalanceCaptionLbl: Label 'Trial Balance';
        CurrReport_PAGENOCaptionLbl: Label 'Page';
        Net_ChangeCaptionLbl: Label 'Net Change';
        BalanceCaptionLbl: Label 'Balance';
        PADSTR_____G_L_Account__Indentation___2___G_L_Account__NameCaptionLbl: Label 'Name';
        G_L_Account___Net_Change_CaptionLbl: Label 'Debit';
        G_L_Account___Net_Change__Control22CaptionLbl: Label 'Credit';
        G_L_Account___Balance_at_Date_CaptionLbl: Label 'Debit';
        G_L_Account___Balance_at_Date__Control24CaptionLbl: Label 'Credit';

    protected var
        GLFilter: Text;
        PeriodText: Text[30];
        PageGroupNo: Integer;
        ChangeGroupNo: Boolean;
        BlankLineNo: Integer;
        netAmount: array[6] of Decimal;
        PeriodText2: Text[30];
        PeriodText3: Text[30];
        PeriodText4: Text[30];
        PeriodText5: Text[30];
        netpercent: array[6] of Decimal;
        Grandtotal: array[6] of Decimal;
        PeriodStartDate: array[5] of Date;
        PeriodEndDate: array[5] of Date;
        varianceTotalPer: Decimal;

}

