pageextension 50105 "Posted Sales Inv Subform Ext" extends "Posted Sales Invoice Subform"
{
    layout
    {
        addafter(Description)
        {
            field(Comment; Rec.Comment)
            {
                ApplicationArea = all;
            }
            field("LC Details"; rec."LC Details")
            {
                ApplicationArea = all;
            }
        }

    }
}
