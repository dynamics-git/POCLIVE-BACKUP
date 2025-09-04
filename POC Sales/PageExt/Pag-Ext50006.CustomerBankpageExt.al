pageextension 50006 "Customer Bank page Ext" extends "Customer Bank Account Card"
{
    layout
    {
        addafter(IBAN)
        {
            field(Others; Others)
            {
                ApplicationArea = all;
            }
        }
    }
}
