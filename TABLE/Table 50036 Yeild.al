table 50036 Yield
{
    DataClassification = ToBeClassified;

    fields
    {
        field(1; "No."; code[20])
        {
            DataClassification = ToBeClassified;
        }
        field(2; "OIL%"; Option)
        {
            DataClassification = ToBeClassified;
            OptionMembers = "","Blank","100%","50:50","60:40";

        }
        field(3; "Oil type"; Option)
        {
            DataClassification = ToBeClassified;
            OptionMembers = "Blank","CPKO",RPS,CPO;
            // trigger OnValidate()
            // var
            //     Yield: Record Yield;
            // begin
            //     Yield.Reset();
            //     Yield.SetRange("No.", rec."No.");
            //     if Yield.FindFirst() then begin
            //         repeat
            //             if rec."Oil type" = Yield."Oil type" then
            //                 Error('Oil type %1 already exists', rec."Oil type");
            //         until Yield.Next() = 0;
            //     end;
            // end;
        }
        field(4; "Ref ID"; Text[50])
        {
            DataClassification = ToBeClassified;

        }
        field(5; "Yield"; Decimal)
        {
            DataClassification = ToBeClassified;
            DecimalPlaces = 5;
        }
        field(6; "Line No."; Integer)
        {
            DataClassification = ToBeClassified;
        }

    }

    keys
    {
        key(Key1; "No.", "Oil type", "OIL%", "Line No.")
        {
            Clustered = true;
        }

        // key(Key2; "Oil type", "OIL%")
        // {
        //     // Clustered = true;
        // }


    }


    fieldgroups
    {
        // Add changes to field groups here
    }
    trigger OnInsert()
    var
        Yield: Record Yield;


    begin
        Yield.Reset();
        Yield.SetRange("No.", "No.");
        // Addbatch.SetRange();
        if Yield.FindLast() then
            "Line No." := rec."Line No."
        else
            "Line No." := 10000;
    end;

    procedure NewLine()
    var
        Yield: Record Yield;
    begin
        // BatchQty.Reset();
        Yield.Reset();
        Yield.SetRange("Oil type", "Oil type");
    end;

    var
        myInt: Integer;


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