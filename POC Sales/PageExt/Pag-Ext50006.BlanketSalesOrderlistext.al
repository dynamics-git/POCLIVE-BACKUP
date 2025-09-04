pageextension 50074 "Blanket Sales Order list ext" extends "Blanket Sales Orders"

{
    layout
    {
        // Add changes to page layout here
        addafter(Status)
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
