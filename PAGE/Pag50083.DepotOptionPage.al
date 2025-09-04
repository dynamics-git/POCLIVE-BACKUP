page 50083 "Depot Option Page"
{
    ApplicationArea = All;
    Caption = 'Depot Option Page';
    PageType = List;
    SourceTable = "Depot Options";
    UsageCategory = Administration;

    layout
    {
        area(Content)
        {
            repeater(General)
            {
                field(Depot; Rec.Depot)
                {
                    ToolTip = 'Specifies the value of the Depot field.', Comment = '%';
                }
                field(Charges; Charges) { }
                field("Depot Location"; "Depot Location") { }
                field("Currency Code"; "Currency Code") { }
            }
        }
    }
}
