pageextension 50154 "Firm Planned Prod. Order Ext" extends "Firm Planned Prod. Order"
{
    layout
    {
        addafter("Source No.")
        {
            field("Packing Description"; Rec."Packing Description")
            {
                ApplicationArea = all;
                Editable = false;
            }
        }
    }
}
