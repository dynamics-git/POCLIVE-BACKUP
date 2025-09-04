
// New req add stuffing charges for the Shipment reports // TMY / ADARSH 30-5-25
page 50163 "Stuffing Charges List Page"
{
    PageType = List;
    Caption = 'Stuffer';
    SourceTable = "Stuffing Charges";
    DeleteAllowed = true;
    UsageCategory = Administration;

    layout
    {
        area(Content)
        {
            repeater(General)
            {
                field(Stuffer; Stuffer)
                {
                    ApplicationArea = all;
                }
                field("Equipment Type"; "Equipment Type")
                {
                    ApplicationArea = all;
                }
                field("Currency Code"; "Currency Code")
                {
                    ApplicationArea = all;
                }
                field(Amount; rec.Amount)
                {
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

}
