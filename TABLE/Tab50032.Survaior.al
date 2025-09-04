table 50033 "Surveyor"
{
    Caption = 'Surveyor';
    DataClassification = ToBeClassified;

    fields
    {
        field(1; "Currency Code"; Code[10])
        {
            Caption = 'Currency Code';
            TableRelation = Currency.Code;
        }
        field(2; "Surveyor"; Code[100])
        {
            // Caption = 'Forwarding Agent';
            TableRelation = Vendor."No.";

            trigger OnValidate()
            var
                vendor: Record Vendor;
            begin
                vendor.Reset();
                vendor.SetRange("No.", Surveyor);
                if vendor.FindFirst() then
                    Surveyor := vendor.Name;
            end;
        }
        field(3; Charges; Decimal)
        {
            Caption = 'Charges';
        }
    }
    keys
    {
        key(PK; "Currency Code")
        {
            Clustered = true;
        }
    }
}
