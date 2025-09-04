pageextension 50010 "Sales Comment Sheet Ext" extends "Sales Comment Sheet"
{
    layout
    {
        addafter(Comment)
        {
            field("User ID"; Rec."User ID")
            {
                ApplicationArea = all;
            }
        }
    }
}
