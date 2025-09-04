pageextension 50252 "Warehouse Receipt Ext" extends "Warehouse Receipt"
{
    layout
    {
        addafter("Sorting Method")
        {
            //PMS 40
            //TMY/Samia//030123
            field(References; Rec.References)
            {
                ApplicationArea = all;
            }
            //
        }
    }
    
}
