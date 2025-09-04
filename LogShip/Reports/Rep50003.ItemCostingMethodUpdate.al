report 50011 "Item Costing Method Update"
{
    ApplicationArea = All;
    Caption = 'Item Costing Method Update';
    UsageCategory = Administration;
    ProcessingOnly = true;
    dataset
    {
        dataitem(Company; Company)
        {
            trigger OnAfterGetRecord()
            var
                Item: Record Item;
            begin
                Item.Reset();
                Item.ChangeCompany(Company.Name);
                if Item.FindSet() then
                    repeat
                        Item."Costing Method" := CostingMethod;
                        Item.Modify();
                    until Item.Next() = 0;
            end;
        }
    }
    requestpage
    {
        layout
        {
            area(content)
            {
                group(GroupName)
                {
                    field(CostingMethod; CostingMethod)
                    {
                        Caption = 'Caption Method';
                    }
                }
            }
        }
        actions
        {
            area(processing)
            {
            }
        }
    }
    var
        CostingMethod: Enum "Costing Method";
}
