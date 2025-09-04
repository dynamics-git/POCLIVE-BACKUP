pageextension 50102 "Sales Invoice Subform Ext" extends "Sales Invoice Subform"
{
    layout
    {
        addafter(Description)
        {
            field(Comment; Rec.Comment)
            {
                ApplicationArea = all;
            }
        }

    }
}
