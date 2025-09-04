report 50006 "Item Price Update"
{
    UsageCategory = ReportsAndAnalysis;
    ApplicationArea = All;
    ProcessingOnly = true;
    Caption = 'De mere bal';

    dataset
    {
        dataitem(Item; Item)
        {
            trigger OnAfterGetRecord()
            begin
                "Costing Method" := Item."Costing Method"::Average;
                Item.Modify();
            end;

        }
    }
}
