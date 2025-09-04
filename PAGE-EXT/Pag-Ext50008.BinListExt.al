pageextension 50017 "Bin List Ext" extends "Bin List"
{
    layout
    {
        addafter(Dedicated)
        {
            field("Diversion Applicable"; "Diversion Applicable")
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
