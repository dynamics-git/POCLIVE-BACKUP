pageextension 50014 "Chart of account Ext" extends "Chart of Accounts"
{
    layout
    {
        // modify(MATRIX_ColumnSet)
        // {
        //     Editable = true; 
        // }
    }
    actions
    {
        addlast("&Balance")
        {
            action("Dimension Custom")
            {
                ApplicationArea = all;
                Caption = 'Dimension Custom';
                Image = Filed;
                RunObject = Page "G/L Balance Dimension Custom";
                ToolTip = 'View a summary of the debit and credit balances by dimensions for the current account.';
            }
        }

    }
}
