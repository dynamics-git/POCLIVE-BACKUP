table 50035 "Batch Qty"
{
    DataClassification = ToBeClassified;

    fields
    {
        field(1; "Production Order No."; code[20])
        {
            DataClassification = ToBeClassified;
        }
        field(2; "Batch No."; code[20])
        {
            DataClassification = ToBeClassified;

        }

        field(3; "Batch Quantity"; Decimal)
        {
            DataClassification = ToBeClassified;
        }
    }

    keys
    {
        key(Key1; "Production Order No.", "Batch No.")
        {
            Clustered = true;
        }
    }

    fieldgroups
    {
        // Add changes to field groups here
    }

    var
        myInt: Integer;

    trigger OnInsert()
    var
    // BatchQty: Record "Batch Qty";
    begin
        // BatchQty.Reset();
        // BatchQty.SetRange("Batch No.", "Batch No.");
    end;

    procedure NewLine()
    var
        BatchQty: Record "Batch Qty";
    begin
        // BatchQty.Reset();
        BatchQty.SetRange("Batch No.", "Batch No.");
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