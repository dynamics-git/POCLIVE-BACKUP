tableextension 50035 "Warehouse Shipment Header Ext" extends "Warehouse Shipment Header"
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
