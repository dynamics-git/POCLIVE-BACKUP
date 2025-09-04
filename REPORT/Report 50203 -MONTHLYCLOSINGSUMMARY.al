report 50203 "MONTHLY CLOSING SUMMARY"
{
    ApplicationArea = All;
    Caption = 'Monthly Closing Summary';
    UsageCategory = ReportsAndAnalysis;
    RDLCLayout = './Report/Report 50203 Monthly Closing Summary.rdl';
    dataset
    {
        dataitem(Item; Item)
        {
            RequestFilterFields = "No.";
            column(No; "No.")
            {
            }
            column(Description; Description)
            {
            }
            column(Description2; "Description 2")
            {
            }
            column(ItemCategoryCode; "Item Category Code")
            {
            }
            column(ItemCateDesc; ItemCateDesc) { }
            column(POCUnitofMeasure; "POC Unit of Measure")
            {
            }
            column(summry; summry)
            { }
            column(PackInv1; PackInv[1]) { }
            column(PackInv2; PackInv[2]) { }
            column(PackInv3; PackInv[3]) { }
            column(PackInv4; PackInv[4]) { }
            column(PackInv5; PackInv[5]) { }
            column(BulkInv1; BulkInv[1]) { }
            column(BulkInv2; BulkInv[2]) { }
            column(BulkInv3; BulkInv[3]) { }
            column(BulkInv4; BulkInv[4]) { }
            column(BulkInv5; BulkInv[5]) { }

            trigger OnAfterGetRecord()
            var
                itemRec: Record "Item";
                ItemUOM: Record "Item Unit of Measure";
                i: Integer;
            begin
                Clear(PackInv);
                Clear(BulkInv);
                Clear(ItemCateDesc);
                MTUnitMeasure := 0;
                CalcFields(InventoryByDate);
                if not WithQty then
                    if InventoryByDate = 0 then
                        CurrReport.Skip();
                ItemUOM.Reset();
                ItemUOM.SetRange("Item No.", "No.");
                ItemUOM.SetRange(Code, "POC Unit of Measure");
                if ItemUOM.FindFirst() then
                    UnitMeasure := ItemUOM."Qty. per Unit of Measure"
                else
                    UnitMeasure := 1;

                ItemUOM.Reset();
                ItemUOM.SetRange("Item No.", "No.");
                ItemUOM.SetRange(Code, 'MT');
                if ItemUOM.FindFirst() then
                    MTUnitMeasure := ItemUOM."Qty. per Unit of Measure";

                ItemCostManagement.CalculateAverageCost(Item, AverageCost, AverageCostACY);
                AverageCost := Round(AverageCost, GeneralLedgerSetup."Unit-Amount Rounding Precision");

                if "PACKED ITEM" = 'PAK' then begin
                    PackInv[1] := InventoryByDate;
                    if MTUnitMeasure <> 0 then
                        PackInv[2] := PackInv[1] / MTUnitMeasure;
                    PackInv[3] := PackInv[2] * (AverageCost * 1000);
                    PackInv[4] := AverageCost * 1000;
                end else begin
                    BulkInv[1] := InventoryByDate;
                    if MTUnitMeasure <> 0 then
                        BulkInv[2] := BulkInv[1] / MTUnitMeasure;
                    BulkInv[3] := BulkInv[2] * (AverageCost * 1000);
                    BulkInv[4] := AverageCost * 1000;
                end;

                if Rec_itemCategory.Get("Item Category Code") then
                    ItemCateDesc := Rec_itemCategory.Description;
            end;

            trigger OnPreDataItem()
            begin
                SetRange("Date Filter", 0D, EndingDate);
                GeneralLedgerSetup.Get();
            end;
        }
    }
    requestpage
    {
        layout
        {
            area(Content)
            {
                field(EndingDate; EndingDate)
                {
                    Caption = 'Refresh Date';
                    ApplicationArea = all;
                }
                field(WithQty; WithQty)
                {
                    Caption = 'With Qty';
                }
                field(summry; summry)
                {
                    Caption = 'Summry';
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

    var
        GeneralLedgerSetup: Record "General Ledger Setup";
        Rec_itemCategory: Record "Item Category";
        ItemCostManagement: Codeunit ItemCostManagement;
        ItemCateDesc: Text;
        AverageCost: Decimal;
        AverageCostACY: Decimal;
        EndingDate: Date;
        WithQty: Boolean;
        summry: Boolean;
        UnitMeasure: Decimal;
        MTUnitMeasure: Decimal;
        StartDate: Date;
        BulkInv: array[7] of Decimal;
        PackInv: array[7] of Decimal;
}
