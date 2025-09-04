report 50201 "Daily Inventory Aging  Report"
{
    Caption = 'Daily Inventory Aging  Report';
    ApplicationArea = all;
    UsageCategory = ReportsAndAnalysis;
    RDLCLayout = './Report/Report 50201 Daily Inventory Aging  Report.rdl';
    dataset
    {
        dataitem(Item; Item)
        {
            RequestFilterFields = "No.";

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
            column(ItemNo; "No.")
            {
            }
            column(Description; Description) { }
            column(PACKED_ITEM; "PACKED ITEM") { }
            column(Base_Unit_of_Measure; "Base Unit of Measure") { }
            column(POC_Unit_of_Measure; "POC Unit of Measure") { }
            column(Unit_Price; "Unit Cost") { }
            column(BUSINESSAREA; BUSINESSAREA) { }
            column(EndingDate; Format(EndingDate, 0, '<Day,2>.<Month,2>.<Year4>')) { }
            column(totalDrum_Bag_Ctn; totalDrum_Bag_Ctn) { }
            column(totalDrum_Unitprice; totalDrum_Unitprice) { }
            column(totalTransQty_KG; totalTransQty_KG) { }
            column(TotalSumofUnitPrice; TotalSumofUnitPrice) { }
            column(PackInv1; PackInv[1]) { }
            column(PackInv2; PackInv[2]) { }
            column(PackInv3; PackInv[3]) { }
            column(PackInv4; PackInv[4]) { }
            column(PackInv5; PackInv[5]) { }
            column(PackInv6; PackInv[6]) { }
            column(PackInv7; PackInv[7]) { }
            column(BulkInv1; BulkInv[1]) { }
            column(BulkInv2; BulkInv[2]) { }
            column(BulkInv3; BulkInv[3]) { }
            column(BulkInv4; BulkInv[4]) { }
            column(BulkInv5; BulkInv[5]) { }
            column(BulkInv6; BulkInv[6]) { }
            column(BulkInv7; BulkInv[7]) { }
            column(POCPackInv1; POCPackInv[1]) { }
            column(POCPackInv2; POCPackInv[2]) { }
            column(POCPackInv3; POCPackInv[3]) { }
            column(POCPackInv4; POCPackInv[4]) { }
            column(POCPackInv5; POCPackInv[5]) { }
            column(POCPackInv6; POCPackInv[6]) { }
            column(POCPackInv7; POCPackInv[7]) { }
            column(POCBulkInv1; POCBulkInv[1]) { }
            column(POCBulkInv2; POCBulkInv[2]) { }
            column(POCBulkInv3; POCBulkInv[3]) { }
            column(POCBulkInv4; POCBulkInv[4]) { }
            column(POCBulkInv5; POCBulkInv[5]) { }
            column(POCBulkInv6; POCBulkInv[6]) { }
            column(POCBulkInv7; POCBulkInv[7]) { }
            column(UnitPricePackInv1; UnitPricePackInv[1]) { }
            column(UnitPricePackInv2; UnitPricePackInv[2]) { }
            column(UnitPricePackInv3; UnitPricePackInv[3]) { }
            column(UnitPricePackInv4; UnitPricePackInv[4]) { }
            column(UnitPricePackInv5; UnitPricePackInv[5]) { }
            column(UnitPricePackInv6; UnitPricePackInv[6]) { }
            column(UnitPricePackInv7; UnitPricePackInv[7]) { }
            column(UnitPriceBulkInv1; UnitPriceBulkInv[1]) { }
            column(UnitPriceBulkInv2; UnitPriceBulkInv[2]) { }
            column(UnitPriceBulkInv3; UnitPriceBulkInv[3]) { }
            column(UnitPriceBulkInv4; UnitPriceBulkInv[4]) { }
            column(UnitPriceBulkInv5; UnitPriceBulkInv[5]) { }
            column(UnitPriceBulkInv6; UnitPriceBulkInv[6]) { }
            column(UnitPriceBulkInv7; UnitPriceBulkInv[7]) { }
            column(AvgUnitPriceBulkInv1; AvgUnitPriceBulkInv[1]) { }
            column(AvgUnitPriceBulkInv2; AvgUnitPriceBulkInv[2]) { }
            column(AvgUnitPriceBulkInv3; AvgUnitPriceBulkInv[3]) { }
            column(AvgUnitPriceBulkInv4; AvgUnitPriceBulkInv[4]) { }
            column(AvgUnitPriceBulkInv5; AvgUnitPriceBulkInv[5]) { }
            column(AvgUnitPriceBulkInv6; AvgUnitPriceBulkInv[6]) { }
            column(AvgUnitPriceBulkInv7; AvgUnitPriceBulkInv[7]) { }
            column(AvgUnitPricePackInv1; AvgUnitPricePackInv[1]) { }
            column(AvgUnitPricePackInv2; AvgUnitPricePackInv[2]) { }
            column(AvgUnitPricePackInv3; AvgUnitPricePackInv[3]) { }
            column(AvgUnitPricePackInv4; AvgUnitPricePackInv[4]) { }
            column(AvgUnitPricePackInv5; AvgUnitPricePackInv[5]) { }
            column(AvgUnitPricePackInv6; AvgUnitPricePackInv[6]) { }
            column(AvgUnitPricePackInv7; AvgUnitPricePackInv[7]) { }
            column(UnitMeasure; UnitMeasure) { }

            trigger OnAfterGetRecord()
            var
                itemRec: Record "Item";
                ItemUOM: Record "Item Unit of Measure";
                i: Integer;
            begin
                CalcFields(Inventory);
                if Inventory = 0 then
                    CurrReport.Skip();

                Clear(UnitPriceBulkInv);
                Clear(UnitPricePackInv);
                Clear(totalDrum_Bag_Ctn);
                Clear(totalDrum_Unitprice);
                Clear(TotalSumofUnitPrice);
                Clear(totalTransQty_KG);
                Clear(AvgUnitPriceBulkInv);
                Clear(AvgUnitPricePackInv);
                Clear(PackInv);
                Clear(BulkInv);
                Clear(POCPackInv);
                Clear(POCBulkInv);
                ItemUOM.Reset();
                ItemUOM.SetRange("Item No.", "No.");
                ItemUOM.SetRange(Code, "POC Unit of Measure");
                if ItemUOM.FindFirst() then
                    UnitMeasure := ItemUOM."Qty. per Unit of Measure"
                else
                    UnitMeasure := 1;
                i := 1;
                while i <= ArrayLen(PeriodEndDate) do begin
                    itemRec.Reset();
                    ItemRec.SetRange("No.", "No.");
                    ItemRec.SetRange("Date Filter", PeriodStartDate[i], PeriodEndDate[i]);
                    if ItemRec.FindSet() then begin
                        ItemRec.CalcFields(RemainingInventoryByDate);
                        if ItemRec."PACKED ITEM" = 'PAK' then begin
                            PackInv[i] := ItemRec.RemainingInventoryByDate;
                            POCPackInv[i] := ItemRec.RemainingInventoryByDate / UnitMeasure;
                            UnitPricePackInv[i] := PackInv[i] * "Unit Cost"; //POCPackInv[i]
                            if ItemRec.RemainingInventoryByDate <> 0 then
                                AvgUnitPricePackInv[i] := "Unit Cost";
                        end else begin
                            BulkInv[i] := ItemRec.RemainingInventoryByDate;
                            POCBulkInv[i] := ItemRec.RemainingInventoryByDate / UnitMeasure;
                            UnitPriceBulkInv[i] := BulkInv[i] * "Unit Cost";
                            if ItemRec.RemainingInventoryByDate <> 0 then
                                AvgUnitPriceBulkInv[i] := "Unit Cost";
                        end;
                        totalTransQty_KG += PackInv[i] + BulkInv[i];
                        totalDrum_Bag_Ctn += POCPackInv[i]; //+ POCBulkInv[i]
                        TotalSumofUnitPrice += UnitPricePackInv[i] + UnitPriceBulkInv[i];
                    end;
                    i := i + 1;
                end;
                totalDrum_Unitprice := "Unit Cost";
            end;

            trigger OnPreDataItem()
            begin
                if BUSINESSAREA <> '' then
                    Setfilter("BUSINESS AREA", BUSINESSAREA);
            end;
        }
    }
    requestpage
    {
        layout
        {
            area(Content)
            {
                group(option)
                {
                    field(BUSINESSAREA; BUSINESSAREA)
                    {
                        Caption = 'BUSINESS AREA';
                        ApplicationArea = all;

                        trigger OnLookup(var Text: Text): Boolean
                        var
                            GLS: Record "General Ledger Setup";
                            DV: Record "Dimension Value";
                        begin
                            GLS.Get();
                            DV.Reset();
                            DV.SetRange("Dimension Code", GLS."Shortcut Dimension 3 Code");
                            if DV.FindSet() then begin
                                if Page.RunModal(Page::"Dimension Values", DV) = Action::LookupOK then
                                    BUSINESSAREA := DV.Code;
                            end;
                        end;
                    }
                    field(EndingDate; EndingDate)
                    {
                        Caption = 'Refresh Date';
                        ApplicationArea = all;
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
        BUSINESSAREA: Text;
        UnitMeasure: Decimal;
        PeriodLength: DateFormula;
        PeriodStartDate: array[7] of Date;
        PeriodEndDate: array[7] of Date;
        HeaderText: array[7] of Text[30];
        BulkInv: array[7] of Decimal;
        PackInv: array[7] of Decimal;
        POCBulkInv: array[7] of Decimal;
        POCPackInv: array[7] of Decimal;
        UnitPriceBulkInv: array[7] of Decimal;
        UnitPricePackInv: array[7] of Decimal;
        AvgUnitPriceBulkInv: array[7] of Decimal;
        AvgUnitPricePackInv: array[7] of Decimal;
        totalTransQty_KG: Decimal;
        totalDrum_Bag_Ctn: Decimal;
        TotalSumofUnitPrice: Decimal;
        totalDrum_Unitprice: Decimal;
        CompanyDisplayName: Text;
        AfterTok: Label '>';
        Text000: Label '180';
        Text002: Label 'Days';


    local procedure CalcDates()
    var
        i: Integer;
        PeriodLength2: DateFormula;
    begin
        Evaluate(PeriodLength2, '-30D');
        PeriodEndDate[1] := EndingDate - 1;//DMY2Date(31, 12, 9999);
        PeriodStartDate[1] := CalcDate(PeriodLength2, PeriodEndDate[1]);//EndingDate + 1;
        for i := 2 to ArrayLen(PeriodEndDate) - 1 do begin
            PeriodEndDate[i] := PeriodStartDate[i - 1] - 1;
            PeriodStartDate[i] := CalcDate(PeriodLength2, PeriodEndDate[i] + 1);
        end;
        i += 1;
        PeriodEndDate[i] := PeriodStartDate[i - 1] - 1;
        PeriodStartDate[i] := 0D;
    end;

    local procedure CreateHeadings()
    var
        i: Integer;
    begin
        // HeaderText[1] := Text000;
        i := 1;
        while i <= ArrayLen(PeriodEndDate) - 1 do begin

            HeaderText[i] :=
              StrSubstNo('%1%2 %3', '<', (EndingDate - 1) - PeriodStartDate[i], Text002);
            i := i + 1;
        end;
        HeaderText[i] := StrSubstNo('%1%2 %3', AfterTok, (EndingDate - 1) - PeriodStartDate[i - 1], Text002);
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
