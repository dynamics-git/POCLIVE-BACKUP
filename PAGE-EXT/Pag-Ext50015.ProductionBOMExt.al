pageextension 50015 "Production BOM Ext" extends "Production BOM"
{
    layout
    {
        addafter("Last Date Modified")
        {
            field("Structure Code"; Rec."Structure Code")
            {
                ApplicationArea = ALL;
            }
        }
    }
}
