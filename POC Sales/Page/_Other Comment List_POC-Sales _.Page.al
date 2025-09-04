page 50003 "Other Comment List_POC-Sales "
{
    PageType = List;
    ApplicationArea = All;
    UsageCategory = Administration;
    SourceTable = "Other Comment Header_POC-Sales";
    Caption = 'Other Comment List';
    CardPageID = "Other Comments_POC-Sales";
    Editable = false;

    layout
    {
        area(Content)
        {
            repeater(List)
            {
                field("Other Comment No"; Rec."Other Comment No")
                {
                    ApplicationArea = All;
                }
                field(Description; Rec.Description)
                {
                    ApplicationArea = All;
                }
                // field("Blanket Order No"; Rec."Blanket Order No")
                // {
                //     ApplicationArea = All;
                // }
            }
        }
    }
}
