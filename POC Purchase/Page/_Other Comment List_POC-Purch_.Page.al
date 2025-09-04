page 50700 "Other Comment List_POC-Purch"
{
    PageType = List;
    ApplicationArea = All;
    UsageCategory = Administration;
    SourceTable = "Other Comment Header_POC-Purch";
    Caption = 'Other Comment List POC-Purchase';
    CardPageID = "Other Comments_POC-Purch";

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
                field("Blanket Order No"; Rec."Blanket Order No")
                {
                    ApplicationArea = All;
                }
            }
        }
    }
}
