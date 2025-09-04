table 50200 "Bill Of Material"
{
    Caption = 'Bill Of Material';
    DataClassification = ToBeClassified;

    fields
    {
        field(1; "Type";Enum "BOM Component Type")
        {
            Caption = 'Type';
            DataClassification = ToBeClassified;
        }
        field(2; "No."; Code[20])
        {
            Caption = 'No.';
            DataClassification = ToBeClassified;
            TableRelation = IF(Type=CONST(Item))"Item"
            ELSE IF(Type=CONST(Resource))"Resource";

            trigger OnValidate()
            begin
                TestField(Type);
                case Type of Type::Item: begin
                    Item.Get("No.");
                    Description:=Item.Description;
                    Item.TestField("Base Unit of Measure");
                end;
                Type::Resource: begin
                    Resource.Get("No.");
                    Description:=Resource.Name;
                end;
                end;
            end;
        }
        field(3; Description; Text[100])
        {
            Caption = 'Description';
            DataClassification = ToBeClassified;
        }
        field(4; Quantity; Decimal)
        {
            Caption = 'Quantity';
            DataClassification = ToBeClassified;
        }
        field(5; "Unit Of Measure Code"; Code[10])
        {
            Caption = 'Unit Of Measure Code';
            DataClassification = ToBeClassified;
            TableRelation = IF(Type=const(Item))"Item Unit of Measure".Code WHERE("Item No."=FIELD("No."))
            Else IF(Type=const(Resource))"Unit of Measure";
        }
        field(6; Remarks; Text[100])
        {
            Caption = 'Remarks';
            DataClassification = ToBeClassified;
        }
        field(7; "Equipment No."; Code[20])
        {
            Caption = 'Equipment No.';
            DataClassification = ToBeClassified;
        }
    }
    keys
    {
        key(PK; "Equipment No.", "Type", "No.")
        {
            Clustered = true;
        }
    }
    var Item: Record Item;
    Resource: Record Resource;
}
