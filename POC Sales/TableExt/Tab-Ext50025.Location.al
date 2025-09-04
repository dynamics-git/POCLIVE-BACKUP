tableextension 50025 "Location Ext" extends "Location"
{
    fields
    {
        // Add changes to table fields here
        field(50001; "shelf = Bin"; Boolean)
        {
            DataClassification = ToBeClassified;
        }
    }
    
    keys
    {
        // Add changes to keys here
    }
    
    fieldgroups
    {
        // Add changes to field groups here
    }
    
    var
        myInt: Integer;
}