table 50211 "Work Order Task Line Resource"
{
    Caption = 'Work Order Task Line Resource';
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
        field(3; "Resource Line No."; Integer)
        {
            Caption = 'Resource Line No.';
            DataClassification = ToBeClassified;
        }
        field(4; "Resource Type";Enum "Resource Type")
        {
            Caption = 'Resource Type';
            DataClassification = ToBeClassified;
        }
        field(5; "Work Type Code"; Code[5])
        {
            Caption = 'Work Type Code';
            DataClassification = ToBeClassified;
        }
        field(6; "No."; Code[50])
        {
            Caption = 'No.';
            DataClassification = ToBeClassified;
            TableRelation = If("Resource Type"=const(Person))Resource
            else IF("Resource Type"=const(Machine))Resource
            else if("Resource Type"=Const(Item))Item;

            trigger OnValidate()
            var
                ResourceRec: Record Resource;
                ItemRec: Record Item;
            begin
                If(("Resource Type" = "Resource Type"::Person) or ("Resource Type" = "Resource Type"::Machine))then begin
                    ResourceRec.Get("No.");
                    Description:=ResourceRec.Name;
                end
                else if("Resource Type" = "Resource Type"::Item)then begin
                        ItemRec.Get("No.");
                        Description:=ItemRec.Description;
                    end;
            end;
        }
        field(7; Description; Text[100])
        {
            Caption = 'Description';
            DataClassification = ToBeClassified;
        }
        field(8; "Estimated Quantity"; Decimal)
        {
            Caption = 'Estimated Quantity';
            DataClassification = ToBeClassified;
        }
        field(9; "Estimated Hours"; Decimal)
        {
            Caption = 'Estimated Hours';
            DataClassification = ToBeClassified;
        }
        field(10; "Approved Quantity"; Decimal)
        {
            Caption = 'Approved Quantity';
            DataClassification = ToBeClassified;
        }
        field(11; "Approved Hours"; Decimal)
        {
            Caption = 'Approved Hours';
            DataClassification = ToBeClassified;
        }
        field(12; Rate; Decimal)
        {
            Caption = 'Rate';
            DataClassification = ToBeClassified;
        }
        field(13; "Estimated Line Cost"; Decimal)
        {
            Caption = 'Estimated Line Cost';
            DataClassification = ToBeClassified;
        }
        field(14; "Approved Line Cost"; Decimal)
        {
            Caption = 'Approved Line Cost';
            DataClassification = ToBeClassified;
        }
        field(15; "Remarks "; Text[100])
        {
            Caption = 'Remarks ';
            DataClassification = ToBeClassified;
        }
    }
    keys
    {
        key(PK; "Work Order No.", "Line No.", "Resource Line No.")
        {
            Clustered = true;
        }
    }
}
