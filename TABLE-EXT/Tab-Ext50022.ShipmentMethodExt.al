tableextension 50022 ShipmentMethodExt extends "Shipment Method"
{
    fields
    {
        field(50000; "Is Incoterm"; Boolean)
        {
            Caption = 'Is Incoterm';
            DataClassification = ToBeClassified;
        }
        field(50001; "Insurance Premium Applicable"; Boolean)
        {
            DataClassification = ToBeClassified;
        }
    }
}
