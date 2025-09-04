pageextension 50706 "Posted Purch receipt List" extends "Posted Purchase Receipts"
{
    layout
    {
        // Add changes to page layout here
        addafter("No.")
        {
            field("Order No."; "Order No.")
            {
                ApplicationArea = all;
                Visible = true;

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