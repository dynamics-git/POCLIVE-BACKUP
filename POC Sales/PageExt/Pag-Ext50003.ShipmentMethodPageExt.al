pageextension 50502 ShipmentMethodPageExt extends "Shipment Methods"
{
    layout
    {
        // Add changes to page layout here
        addafter(Description)
        {
            field("Is Incoterm"; rec."Is Incoterm")
            {
                ApplicationArea = all;
                Caption = 'Incoterm not Applicable';
            }
            field("Insurance Premium Applicable"; "Insurance Premium Applicable")
            {
                ApplicationArea = all;
            }
        }
    }

    actions
    {
        // Add changes to page actions here
    }

    var
        myInt: Integer;
}

