reportextension 60105 "Trial Balance Ext" extends "Trial Balance"
{
    dataset
    {
        add("G/L Account")
        {
            column(NewAmt; NewAmt) { }
        }
    }

    rendering
    {
        layout("Custom Trial Balance")
        {
            Type = RDLC;
            LayoutFile = './Report Ext Layouts/TrialBalanceExt.rdlc';

        }

    }
    var
        NewAmt: Decimal;
        "Start Date": Date;
        "End Date": Date;
}