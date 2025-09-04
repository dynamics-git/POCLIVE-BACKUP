pageextension 50100 "Purch. Invoice Subform Ext" extends "Purch. Invoice Subform"
{
    layout
    {
        // TMY // ADARSH 18-2-25// Make this filed visible to the user
        modify("VAT Prod. Posting Group")
        {
            Visible = true;
        }
        // TMY // ADARSH  18-2-25// Make this filed visible to the user

        addafter(Description)
        {
            field(Comment; Rec.Comment)
            {
                ApplicationArea = all;
            }
            field("Reference 1"; Rec."Reference 1")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the value of the CUS/SUPP field.', Comment = '%';
            }
            field("Reference 2"; Rec."Reference 2")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the value of the SKU/ITEM field.', Comment = '%';
            }
            field("Reference 3"; Rec."Reference 3")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the value of the EVC field.', Comment = '%';
            }
        }
    }
}
