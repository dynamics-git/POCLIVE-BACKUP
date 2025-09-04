table 50210 "Work Order Task Line"
{
    Caption = 'Work Order Task Line';
    DataClassification = ToBeClassified;

    fields
    {
        field(1; "Work Order No."; Code[20])
        {
            Caption = 'Work Order No.';
            DataClassification = ToBeClassified;
        }
        field(2; "Line No."; Integer)
        {
            Caption = 'Line No.';
            DataClassification = ToBeClassified;
        }
        field(3; "Task No."; Code[20])
        {
            Caption = 'Task No.';
            DataClassification = ToBeClassified;
        }
        field(4; Description; Text[100])
        {
            Caption = 'Description';
            DataClassification = ToBeClassified;
        }
        field(5; "Sequence No."; Integer)
        {
            Caption = 'Sequence No.';
            DataClassification = ToBeClassified;
        }
        field(6; "Duration"; Duration)
        {
            Caption = 'Duration';
            DataClassification = ToBeClassified;
        }
        field(7; Type; Option)
        {
            Caption = 'Type';
            OptionMembers = "Item", "Resources";
            DataClassification = ToBeClassified;

            trigger OnValidate()
            begin
                Clear("No.");
                Clear(Description);
            end;
        }
        field(8; "No."; Code[20])
        {
            Caption = 'No. ';
            DataClassification = ToBeClassified;
            TableRelation = if(Type=const(Item))Item."No."
            else if(Type=const(Resources))Resource."No.";

            trigger OnValidate()
            var
                ItemRec: Record Item;
                ResourcesRec: Record Resource;
            begin
                if Type = Type::Item then begin
                    if ItemRec.Get("No.")then Description:=ItemRec.Description;
                    "Unit Cost":=ItemRec."Unit Cost";
                end
                else if Type = Type::Resources then begin
                        if ResourcesRec.Get("No.")then Description:=ResourcesRec.Name;
                        "Unit Cost":=ResourcesRec."Unit Cost";
                    end;
            end;
        }
        field(9; LocationCode; Code[20])
        {
            Caption = 'Location Code';
            DataClassification = ToBeClassified;
            TableRelation = Location.Code;
        }
        field(10; Quantity; Decimal)
        {
            Caption = 'Quantity';
            DataClassification = ToBeClassified;

            trigger OnValidate()
            begin
                Total:="Unit Cost" * Quantity;
            end;
        }
        field(11; "Quantity to Post"; Decimal)
        {
            Caption = 'Quantity to Post';
            DataClassification = ToBeClassified;
        }
        field(12; "Quantity Posted"; Decimal)
        {
            Caption = 'Quantity Posted';
            DataClassification = ToBeClassified;
        }
        field(13; "Unit Cost"; Decimal)
        {
            Caption = 'Unit Cost';
            DataClassification = ToBeClassified;
        }
        field(14; "Total"; Decimal)
        {
            Caption = 'Total';
            DataClassification = ToBeClassified;
        }
    }
    keys
    {
        key(PK; "Work Order No.", "Line No.")
        {
            Clustered = true;
        }
    }
}
