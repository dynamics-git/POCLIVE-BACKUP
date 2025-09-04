report 60302 "Manual Physical Inventory"
{
    Caption = 'Manual Physical Inventory';
    DefaultLayout = RDLC;
    RDLCLayout = '.vscode/ReportLayout/ManualPhysInventory.rdlc';

    dataset
    {
        dataitem(PageLoop; "Integer")
        {
            DataItemTableView = sorting(Number) where(Number = const(1));
            column(CompanyName; COMPANYPROPERTY.DisplayName())
            {
            }
            column(UserName; USERID)
            {
            }
            column(Date; workdate)
            {
            }
            column(CutOffDate; CutOffDate) { }

            dataitem("Manual Item Journal Line"; "Manual Item Journal Line")
            {
                DataItemTableView = sorting("Item No.", "Location Code", "Bin Code");
                column(Posting_Date; "Posting Date")
                {
                }
                column(Journal_Batch_Name; "Journal Batch Name") { }
                column(Item_No; "Item No.")
                {
                    IncludeCaption = true;
                }
                column(Item_Ref_No; "Item Ref. No.")
                {
                }
                column(Description; Description)
                {
                    IncludeCaption = true;
                }
                column(Location_Code; "Location Code")
                {
                    IncludeCaption = true;
                }
                column(Bin_Code; "Bin Code")
                {
                    IncludeCaption = true;
                }
                column(Amount; Cost)
                {
                }
                column(Unit_Cost;"Unit Cost"){}
                column(SumQty; SumQty) { }
                column(Qty_Calculated; "Qty. (Calculated)")
                {
                    IncludeCaption = true;
                }
                column(Cost_Avg_Calculated; "Cost Avg. (Calculated)")
                {
                }
                column(Qty_PhysInventory; "Qty. (Phys. Inventory)")
                {
                }
                column(Cost_Avg_PhysInventory; "Cost Avg. (Phys. Inventory)")
                {
                }
                column(DiffAmount; Quantity)
                {
                }
                column(DiffQty; "Qty. (Phys. Inventory)" - "Qty. (Calculated)") { }
                column(DiffCostAvg; "Cost Avg. (Phys. Inventory)" - "Cost Avg. (Calculated)") { }

                trigger OnAfterGetRecord()
                var
                    ILE: Record "Item Ledger Entry";
                begin
                    Clear(Cost);
                    Clear(SumQty);
                    CutOffDate := "Posting Date";
                    ILE.Reset();
                    ILE.SetCurrentKey(ILE."Item No.", ILE."Posting Date");
                    ILE.SetAscending("Posting Date", false);
                    ILE.SetRange(ILE."Item No.", "Item No.");
                    ILE.SetFilter(ILE."Posting Date", '..%1', CutOffDate);
                    if ILE.FindFirst() then begin
                        repeat
                            ILE.CalcFields(ILE."Cost Amount (Actual)");
                            Cost += ILE."Cost Amount (Actual)";
                            SumQty += ILE.Quantity;
                        until ile.Next() = 0;
                    end;
                end;

            }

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

        actions
        {
        }
    }

    labels
    {
    }


    var
        SumQty: Decimal;
        CutOffDate: Date;
        Cost: Decimal;
}
