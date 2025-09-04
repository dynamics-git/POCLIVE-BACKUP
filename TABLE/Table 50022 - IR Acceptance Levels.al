table 50422 "IR Acceptance Levels"
{
    Caption = 'IR Acceptance Levels';
    DataClassification = CustomerContent;

    fields
    {
        field(1; "Inspection Receipt No."; Code[20])
        {
            Caption = 'Inspection Receipt No.';
        }
        field(2; "Line No."; Integer)
        {
            Caption = 'Line No.';
        }
        field(3; "Quality Type"; Option)
        {
            Caption = 'Quality Type';
            OptionMembers = Accepted,"Accepted Under Deviation",Rework,Rejected;
        }
        field(4; "Acceptance Code"; Code[20])
        {
            Caption = 'Acceptance Code';
            TableRelation = "Acceptance Level".Code WHERE(Type = FIELD("Quality Type"));

            trigger OnValidate();
            begin
                AcptLevel.GET("Acceptance Code");
                "Reason Code" := AcptLevel."Reason Code";
            end;
        }
        field(5; "Reason Code"; Code[20])
        {
            Caption = 'Reason Code';
            TableRelation = "Quality Reason Code";
        }
        field(6; Quantity; Decimal)
        {
            Caption = 'Quantity';
        }
        field(7; Type; Option)
        {
            Caption = 'Type';
            OptionCaption = 'Accepted,Accepted Under Deviation,Rework,Rejected';
            OptionMembers = Accepted,"Accepted Under Deviation",Rework,Rejected;
        }
        field(8; "Item No."; Code[20])
        {
            Caption = 'Item No.';
            TableRelation = Item;
        }
        field(9; "Source Type"; Option)
        {
            Caption = 'Source Type';
            OptionMembers = "In Bound",WIP;
        }
        field(10; "Vendor No."; Code[20])
        {
            Caption = 'Vendor No.';
            TableRelation = Vendor;
        }
        field(11; "Production Order No."; Code[20])
        {
            Caption = 'Production Order No.';
            TableRelation = "Production Order"."No." WHERE(Status = CONST(Released));
        }
        field(12; "Rework Level"; Integer)
        {
            Caption = 'Rework Level';
        }
        field(13; Status; Boolean)
        {
            Caption = 'Status';
        }
        field(19; "Serial No."; Code[20])
        {
            Description = 'PO1.0';
        }
        field(20; "ILE No."; Integer)
        {
            Description = 'PO1.0';
        }
        field(21; "Vendor Rating"; Decimal)
        {
            Description = 'PO1.0';
        }
        field(22; "Quality Rating"; Decimal)
        {
            Description = 'PO1.0';
        }
    }

    keys
    {
        key(Key1; "Inspection Receipt No.", "Quality Type", "Line No.")
        {
        }
        key(Key2; "Quality Type", Quantity)
        {
            SumIndexFields = Quantity;
        }
        key(Key3; "Item No.", "Vendor No.", "Acceptance Code", "Quality Type")
        {
        }
        key(Key4; "Item No.", "Vendor No.", "Quality Type", "Source Type")
        {
            SumIndexFields = Quantity, "Quality Rating";
        }
    }

    fieldgroups
    {
    }

    trigger OnInsert();
    begin
        TestStatus;
        TESTFIELD(Quantity);
        TESTFIELD("Acceptance Code");
        "Item No." := InspectRcpt."Item No.";
        "Vendor No." := InspectRcpt."Vendor No.";
        "Source Type" := InspectRcpt."Source Type";
        "Production Order No." := InspectRcpt."Prod. Order No.";
        "Rework Level" := InspectRcpt."Rework Level";
    end;

    trigger OnModify();
    begin
        TestStatus;
        TESTFIELD(Quantity);
        TESTFIELD("Acceptance Code");
    end;

    var
        InspectRcpt: Record "Inspection Receipt Header";
        AcptLevel: Record "Acceptance Level";

    procedure TestStatus();
    begin
        InspectRcpt.GET("Inspection Receipt No.");
        InspectRcpt.TESTFIELD(Status, InspectRcpt.Status::"False");
    end;
}

