pageextension 50012 "Sales Lines Ext" extends "Sales Lines"
{
    layout
    {
        addafter("Location Code")
        {
            field("Blanket Order No."; Rec."Blanket Order No.")
            {
                ApplicationArea = all;
            }
            field("Blanket Order Line No."; Rec."Blanket Order Line No.")
            {
                ApplicationArea = all;
            }
        }
    }
}
