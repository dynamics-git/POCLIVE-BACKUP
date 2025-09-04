table 50021 "Item Sales Price"
{
    Caption = 'Item Sales Price';
    DataClassification = ToBeClassified;
    
    fields
    {
        field(1; "Item No."; Code[20])
        {
            Caption = 'Item No.';
        }
        field(2; "Sales Price"; Decimal)
        {
            Caption = 'Sales Price';
        }
    }
    keys
    {
        key(PK; "Item No.")
        {
            Clustered = true;
        }
    }
}
