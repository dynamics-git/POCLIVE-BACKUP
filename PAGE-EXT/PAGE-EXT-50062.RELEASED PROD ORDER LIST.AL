pageextension 50062 "Released Prod Order List" extends "Released Production Orders"
{

    layout
    {
        addafter("Search Description")
        {
            field("Batch No."; "Batch No.")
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