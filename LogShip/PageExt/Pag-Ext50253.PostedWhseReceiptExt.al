pageextension 50253 "Posted Whse. Receipt Ext" extends "Posted Whse. Receipt"
{
    layout
    {
        addafter("Assignment Time")
        {
            //PMS 40
            //TMY/Samia//030123
            field(References; Rec.References)
            {
                ApplicationArea = all;
                Editable = false;
            }
            //
        }
    }
}
