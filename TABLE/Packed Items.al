table 50040 "Packing Description"
{
    DataClassification = ToBeClassified;

    fields
    {
        field(1; "Call off ID"; code[20])
        {
            DataClassification = ToBeClassified;
        }
        field(2; "line No."; Integer)
        {
            DataClassification = ToBeClassified;
        }
        field(4; Details; text[300])
        {
            DataClassification = ToBeClassified;
            Caption = 'Packing Description';
        }
        field(5; "Details Value"; code[100])
        {
            DataClassification = ToBeClassified;
        }
    }

    keys
    {
        key(Key1; "Call off ID", "line No.")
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
        PackingDesc: Record "Packing Description";


    begin
        PackingDesc.Reset();
        PackingDesc.SetRange("Call off ID", rec."Call off ID");
        // Addbatch.SetRange();
        if PackingDesc.FindLast() then
            "Line No." := rec."Line No."
        else
            "Line No." := 10000;
    end;

    procedure NewLine()
    var
        PackingDesc: Record "Packing Description";
    begin
        PackingDesc.Reset();
        PackingDesc.SetRange(Details, Details);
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