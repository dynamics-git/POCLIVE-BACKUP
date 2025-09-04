pageextension 50025 "Location Card Ext" extends "Location Card"
{
    layout
    {
        // Add changes to page layout here
        addafter("Use As In-Transit")
        {
            field("shelf = Bin"; rec."shelf = Bin")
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