table 50222 "Container Boolean"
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
        field(4; "FRT"; Boolean)
        {
            DataClassification = ToBeClassified;
        }
        field(5; "THC"; Boolean)
        {
            DataClassification = ToBeClassified;
        }
        field(6; "DOX"; Boolean)
        {
            DataClassification = ToBeClassified;
        }
        field(7; "SEAL"; Boolean)
        {
            DataClassification = ToBeClassified;
        }
        field(8; "TELEX"; Boolean)
        {
            DataClassification = ToBeClassified;
        }
        field(9; "FWDG"; Boolean)
        {
            DataClassification = ToBeClassified;
        }
        field(10; "SURVEYOR"; Boolean)
        {
            DataClassification = ToBeClassified;
        }
        field(11; "TRUCK"; Boolean)
        {
            DataClassification = ToBeClassified;
        }
        field(12; "Part of"; Boolean)
        {
            DataClassification = ToBeClassified;
        }
        field(14; "INSURANCE PREMIUM"; Boolean)
        {
            Caption = 'Insurance Premium';
            DataClassification = CustomerContent;
        }
        field(15; "DGC"; Boolean)
        {
            Caption = 'DGC';
            DataClassification = CustomerContent;
        }
        field(16; "DIVERSION CHARGES"; Boolean)
        {
            Caption = 'Diversion Charges';
            DataClassification = CustomerContent;
        }
        field(17; "STUFFING CHARGES"; Boolean)
        {
            Caption = 'Stuffing Charges';
            DataClassification = CustomerContent;
        }
        field(18; "OTHER CHARGES"; Boolean)
        {
            Caption = 'Other Charges';
            DataClassification = CustomerContent;
        }
        field(19; "Weighbridge Charges"; Boolean)
        {
            DataClassification = ToBeClassified;
        }
        field(20; "VGM Charges"; Boolean)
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
        DescOfGoods: Record "Description of Goods";
    begin
        DescOfGoods.Reset();
        DescOfGoods.SetRange("Call off ID", rec."Call off ID");
        // Addbatch.SetRange();
        if DescOfGoods.FindLast() then
            "Line No." := rec."Line No."
        else
            "Line No." := 10000;
    end;

    // procedure NewLine()
    // var
    //     IsContainer: Record "Container Boolean";
    // begin
    //     IsContainer.Reset();
    //     IsContainer.SetRange(THC,THC);
    // end;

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