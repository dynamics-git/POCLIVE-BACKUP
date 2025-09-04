pageextension 50200 "Fixed Asset Card Ext" extends "Fixed Asset Card"
{
    layout
    {
        addafter("Last Date Modified")
        {
            field("Equipment"; Rec.Equipment)
            {
                ApplicationArea = All;
                Caption = 'Equipment';
            }
        }
    }
}
