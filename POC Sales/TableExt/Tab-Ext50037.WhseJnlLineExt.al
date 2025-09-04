tableextension 50037 "Whse Jnl Line Ext" extends "Warehouse Journal Line"
{
    fields
    {
        //TMY / AYAN / 200225 / adding boolean fields for report
        field(60118; "GMP+"; Boolean)
        {
            Caption = 'GMP +';
            DataClassification = ToBeClassified;
        }
    }
}
