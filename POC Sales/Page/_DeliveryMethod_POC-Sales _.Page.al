page 50006 "DeliveryMethod_POC-Sales "
{
    PageType = List;
    ApplicationArea = All;
    UsageCategory = Administration;
    SourceTable = "Delivery Method_POC-Sales ";
    Caption = 'Delivery Method List';

    //CardPageID = "";
    layout
    {
        area(Content)
        {
            repeater(List)
            {
                field("Delivery Method No"; Rec."Delivery Method No")
                {
                    ApplicationArea = All;
                }
                field(Description; Rec.Description)
                {
                    ApplicationArea = All;
                }
            }
        }
    }
}
