pageextension 50008 "purhase line list page ext" extends "Purchase Lines"
{
    layout
    {
        addafter(Quantity)
        {
            field("PR No."; rec."PR No.")
            {
                ApplicationArea = all;
            }
        }
    }
}
