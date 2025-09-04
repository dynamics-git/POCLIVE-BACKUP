pageextension 50103 "Family Lines Ext" extends "Family Lines"
{
    layout
    {
        addafter(Quantity)
        {
            field("Rounting Code"; Rec."Rounting Code")
            {
                ApplicationArea = All;
                Visible = false;
            }
            field("Yield %"; Rec."Yield %")
            {
                ApplicationArea = All;
                Editable = false;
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