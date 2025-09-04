table 50009 "FG Standard Cost"
{
    DataClassification = ToBeClassified;

    fields
    {
        field(1; "Document No."; Code[20])
        {
            Caption = 'Document No.';
            DataClassification = ToBeClassified;

        }
        field(2; "Item No."; Code[20])
        {
            Caption = 'Item No.';
            DataClassification = ToBeClassified;

        }
        field(3; "Standard Cost"; Decimal)
        {
            Caption = 'Standard Cost';
            DataClassification = ToBeClassified;

        }
        field(4; "Item Name"; Text[50])
        {
            Caption = 'Item Name';
            DataClassification = ToBeClassified;

        }
        field(17; "Structure Code"; code[20])
        {
            Caption = 'Structure Code';
            TableRelation = "BOM Structure";
        }
    }

    keys
    {
        key(Key1; "Document No.", "Item No.", "Structure Code")
        {
            Clustered = true;
        }
    }

    var
        myInt: Integer;

    trigger OnInsert()
    begin

    end;

    trigger OnModify()
    begin

    end;

    trigger OnDelete()
    begin

    end;

    trigger OnRename()
    begin

    end;

}