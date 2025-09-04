table 50204 "Job Line Resource"
{
    Caption = 'Job Line Resource';
    DataClassification = ToBeClassified;

    fields
    {
        field(1; "Resource Type";Enum "Resource Type")
        {
            Caption = 'Resource Type';
            DataClassification = ToBeClassified;
        }
        field(2; "Work Type Code "; Code[5])
        {
            Caption = 'Work Type Code ';
            DataClassification = ToBeClassified;
            TableRelation = "Work Type";
        }
        field(3; "No."; Code[50])
        {
            Caption = 'No.';
            DataClassification = ToBeClassified;
            TableRelation = If("Resource Type"=const(Person))Resource
            else IF("Resource Type"=const(Machine))Resource
            else if("Resource Type"=Const(Item))Item;

            trigger OnValidate()
            var
                ResourceRec: Record Resource;
                // RCostRec: Record "Resource Cost";
                ItemRec: Record Item;
            begin
                If(("Resource Type" = "Resource Type"::Person) or ("Resource Type" = "Resource Type"::Machine))then begin
                    ResourceRec.Get("No.");
                    Description:=ResourceRec.Name;
                // RCostRec.SetRange(Code, ResourceRec."Search Name");
                // if RCostRec.FindFirst() then begin
                //     if RCostRec."Unit Cost" <> 0 then
                //         Rate := RCostRec."Unit Cost";
                // end;
                end
                else if("Resource Type" = "Resource Type"::Item)then begin
                        ItemRec.Get("No.");
                        Description:=ItemRec.Description;
                    end;
            end;
        }
        field(4; Quantity; Decimal)
        {
            Caption = 'Quantity';
            DataClassification = ToBeClassified;

            trigger OnValidate()
            begin
                if Quantity = 0 then begin
                    Error('Quantity cannot be 0');
                end
                else if "Hours " = 0 then begin
                        "Line Cost":=Quantity * 1 * Rate;
                    end
                    else
                        "Line Cost":=Quantity * "Hours " * Rate;
            end;
        }
        field(5; "Hours "; Decimal)
        {
            Caption = 'Hours ';
            DataClassification = ToBeClassified;

            trigger OnValidate()
            begin
                if "Hours " = 0 then begin
                    if "Resource Type" <> "Resource Type"::Item then Error('Hours cannot be 0')
                    else
                        "Line Cost":=Quantity * 1 * Rate;
                end
                else
                    "Line Cost":=Quantity * "Hours " * Rate;
            end;
        }
        field(6; Rate; Decimal)
        {
            Caption = 'Rate';
            DataClassification = ToBeClassified;

            trigger OnValidate()
            begin
                if Rate = 0 then begin
                    Error('Rate cannot be 0');
                end
                else if "Hours " = 0 then begin
                        "Line Cost":=Quantity * 1 * Rate;
                    end
                    else
                        "Line Cost":=Quantity * "Hours " * Rate;
            end;
        }
        field(7; "Line Cost"; Decimal)
        {
            Caption = 'Line Cost';
            DataClassification = ToBeClassified;
        }
        field(8; "Job Plan No."; Code[20])
        {
            Caption = 'Job Plan No.';
            DataClassification = ToBeClassified;
        }
        field(9; "Line No."; Integer)
        {
            Caption = 'Line No.';
            DataClassification = ToBeClassified;
        }
        field(10; "Description"; Text[100])
        {
            Caption = 'Description';
            DataClassification = ToBeClassified;
        }
        field(11; "Resource Line No."; Integer)
        {
            Caption = 'Resource Line No.';
            DataClassification = ToBeClassified;
        }
    }
    keys
    {
        // key(PK; "Job Plan No.", "Line No.", "Resource Type", "No.")
        // {
        //     Clustered = true;
        // }
        key(PK; "Job Plan No.", "Line No.", "Resource Line No.")
        {
            Clustered = true;
        }
    }
    trigger OnModify()
    begin
        if "Resource Type" = "Resource Type"::Item then begin
            if("Work Type Code " <> '') or ("Hours " <> 0)then begin
                Error('Resource Type Item cannot have Work Type Code and Hours');
            end;
        end;
    end;
    trigger OnInsert()
    begin
        if "Resource Type" = "Resource Type"::Item then begin
            if("Work Type Code " <> '') or ("Hours " <> 0)then begin
                Error('Resource Type Item cannot have Work Type Code and Hours');
            end;
        end;
    end;
}
