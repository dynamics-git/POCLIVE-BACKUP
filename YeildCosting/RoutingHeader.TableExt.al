tableextension 50010 "Routing Header Ext" extends "Routing Header"
{
    fields
    {
        // Add changes to table fields here
        field(50000; "Quantity per Hour"; Decimal)
        {
            DataClassification = ToBeClassified;
            Caption = 'Quantity per Hour';
        }
    }

    var
        myInt: Integer;
}