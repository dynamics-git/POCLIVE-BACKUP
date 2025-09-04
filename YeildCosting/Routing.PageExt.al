pageextension 52003 "Routing Ext" extends Routing
{
    layout
    {
        addafter(Status)
        {
            field("Quantity per Hour"; Rec."Quantity per Hour")
            {
                ApplicationArea = All;
                Caption = 'Quantity per Hour';
            }
        }
        // Add changes to page layout here
    }

    actions
    {
        // Add changes to page actions here
    }

    var
        myInt: Integer;
}