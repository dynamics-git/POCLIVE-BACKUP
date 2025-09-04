table 50043 "Diversion Charges"
{
    Caption = 'Diversion Charges';
    DataClassification = ToBeClassified;

    fields
    {
        field(1; "ID"; Guid)
        {
            DataClassification = ToBeClassified;
        }
        field(2; "Cargo location"; Code[10])
        {
            Caption = 'Location Code';
            TableRelation = Location.Code;
        }
        field(3; "Bin Code"; Code[20])
        {
            // Caption = 'Forwarding Agent';
            TableRelation = Bin.Code;
        }
        field(4; "Currecny Code"; code[10])
        {
            DataClassification = ToBeClassified;
            TableRelation = Currency.Code;
        }
        field(6; Charges; Decimal)
        {
            Caption = 'Charges';
        }

    }
    keys
    {
        key(PK; ID, "Cargo location", "Bin Code", "Currecny Code")
        {
            Clustered = true;
        }
    }
    trigger OnInsert()
    begin
        rec.ID := SystemId;
    end;
}
