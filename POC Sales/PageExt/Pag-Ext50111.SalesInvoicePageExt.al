pageextension 50024 "sales Inv Ext" extends "Sales Invoice"
{
    layout
    {
        // Add changes to page layout here
        addafter(Status)
        {
            field("LC Details"; rec."LC Details")
            {
                ApplicationArea = all;
                MultiLine = true;
            }
            field(Type; rec.Type) //TMY ADARSH / 10-06-25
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
