report 50002 "Update Sales Price"
{
    UsageCategory = ReportsAndAnalysis;
    ApplicationArea = All;
    ProcessingOnly = true;
    // DefaultRenderingLayout = LayoutName;

    dataset
    {
        dataitem(CostSheetLine; "Monthly Cost Sheet Line")
        {
            trigger OnPreDataItem()
            begin
                Cnt := 0;
                If ItemNo = '' then
                    Error('Item No must have a value');
                CostSheetLine.SetRange("Item No.", ItemNo);
                if StrCode <> '' then
                    CostSheetLine.SetRange("Document No.", StrCode);
            end;

            trigger OnAfterGetRecord()
            begin
                CostSheetLine.Validate("Sales Price", SalesPrice);
                if CostSheetLine.Modify() then
                    Cnt := Cnt + 1;

            end;

            trigger OnPostDataItem()
            begin
                Message('Sales Price for Item No %1 and %2 line updated', ItemNo, cnt);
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
                    field(ItemNo; ItemNo)
                    {
                        Caption = 'Item No.';
                        ApplicationArea = All;

                    }
                    field(StrCode; StrCode)
                    {
                        Caption = 'Structure No.';
                        ApplicationArea = All;
                        TableRelation = "BOM Structure";

                    }
                    field(SalesPrice; SalesPrice)
                    {
                        Caption = 'Sales Price';
                        ApplicationArea = All;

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
    }

    var
        ItemNo: Code[20];
        SalesPrice: Decimal;
        Cnt: Integer;
        StrCode: Code[20];
}