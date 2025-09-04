pageextension 50072 "Purchase Order List Extension" extends "Purchase Order List"
{
    layout
    {
        // Add changes to page layout here
        addafter("Amount Including VAT")
        {
            field(Closed; rec.Closed)
            {
                ApplicationArea = all;
                Editable = true;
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
