table 60001 "Purchase Requisition Line"
{
    Caption = 'Purchase Requisition Line';
    DataClassification = CustomerContent;

    fields
    {
        field(1; "Document No."; Code[20])
        {
            Caption = 'Document No.';
        }
        field(2; "Line No."; Integer)
        {
            Caption = 'Line No.';
            AutoIncrement = true;
        }
        field(3; "Document Type"; Option)
        {
            Caption = 'Document Type';
            OptionMembers = "Requisition";
        }
        field(4; "Type"; Enum "Purchase Requisition Line Type")
        {
            Caption = 'Type';
        }
        // field(4; "Type"; Enum "Purchase Line Type")
        // {
        //     Caption = 'Type';
        // }
        field(5; "No."; Code[20])
        {
            Caption = 'No.';
            TableRelation = if (Type = CONST(" ")) "Standard Text"
            ELSE
            IF (Type = CONST("G/L Account")) "G/L Account"
            ELSE
            IF (Type = CONST("Fixed Asset")) "Fixed Asset"
            ELSE
            IF (Type = CONST("Charge (Item)")) "Item Charge"
            ELSE
            IF (Type = CONST(Item)) Item
            ELSE
            if (Type = const(Resource)) Resource;
            ValidateTableRelation = false;

            trigger OnValidate()
            begin
                setDetails();
            end;
        }
        field(6; Quantity; Decimal)
        {
            Caption = 'Quantity';
            DecimalPlaces = 0 : 5;

            trigger OnValidate()
            begin
                Amount := Quantity * "Unit Cost";
            end;
        }
        //TMY/Samia//211123//POC Bug Tracking-v1.0
        field(7; "Unit of Measure"; Code[20])
        {
            Caption = 'Unit of Measure';
            // TableRelation = "Unit of Measure";
            TableRelation = IF (Type = CONST(Item),
                                "No." = FILTER(<> '')) "Item Unit of Measure".Code WHERE("Item No." = FIELD("No."))
            ELSE
            if (Type = const(Resource), "No." = filter(<> '')) "Resource Unit of Measure".Code where("Resource No." = field("No."))
            else
            if (Type = filter("Charge (Item)" | "Fixed Asset" | "G/L Account")) "Unit of Measure";
        }
        field(8; "Unit Cost"; Decimal)
        {
            Caption = 'Unit Cost';

            trigger OnValidate()
            begin
                Amount := Quantity * "Unit Cost";
            end;
        }
        field(9; "Amount"; Decimal)
        {
            Caption = 'Amount';
        }
        field(10; "Status"; Enum "Purchase Document Status")
        {
            Caption = 'Status';
        }
        field(11; "PR Doc Status"; Text[20])
        {
            Caption = 'PR Doc Status';
        }
        //TMY/Samia//211123//POC Bug Tracking-v1.0
        field(13; "PQ No."; Code[1020])
        {
            Caption = 'PQ No.';
        }
        //TMY/Samia//241123//POC Bug Tracking-v1.0
        field(12; "PO No."; Code[1020])
        {
            Caption = 'PO No.';
        }
        field(14; "On Hand Balance"; Decimal)
        {
            Caption = 'On Hand Balance';
            Editable = false;
            // FieldClass = FlowField;
            // CalcFormula = lookup(Item.Inventory where("No." = field("No.")));
        }
        field(15; "Date of Require"; Date)
        {
            Caption = 'Date of Require';
        }
        field(16; "Description"; Text[150])
        {
            Caption = 'Description';
            // FieldClass = FlowField;
            // CalcFormula = lookup(Item.Description where("No." = field("No.")));
        }
        field(17; "Remarks"; Text[50])
        {
            Caption = 'Remarks';
        }
        //TMY/Samia//211123//POC Bug Tracking-v1.0
        field(18; "Spec Info"; Text[2048])
        {
            Caption = 'Spec Info';

        }
        field(19; "Long Desc"; text[2048])
        {
            DataClassification = ToBeClassified;
        }
        field(20; CommntDesc; text[150])
        {
            DataClassification = ToBeClassified;
        }
        field(21; "Vendor No."; code[20])
        {
            DataClassification = ToBeClassified;
            TableRelation = Vendor;

        }
        field(22; "vendor Name"; Text[250])
        {
            DataClassification = ToBeClassified;
        }
        field(23; "Requisition Date"; date)
        {
            DataClassification = ToBeClassified;
        }
    }
    keys
    {
        key(PK; "Document No.", "Line No.")
        {
            Clustered = true;
        }
    }


    trigger OnDelete()
    var
        PRHdr: Record "Purchase Requisition Header";
        PRDoc: Page "Purchase Requisition Document";
        PRLine: Record "Purchase Requisition Line";
        PRSubform: Page "Purchase Requisition Subform";
    begin
        IF (Rec."PO No." <> '') OR (Rec."PQ No." <> '') then
            Error('You cannot delete this line as it has already been posted.');
    end;


    procedure IsEditable(): Boolean
    begin
        IF ((Rec."PO No." <> '') OR (Rec."PQ No." <> '')) AND (Rec."Vendor No." <> '') then
            exit(false)
        Else
            exit(true);
    end;





    local procedure InitLine()// TMY / AYAN / initing line on type select
    begin
        Init();
    end;

    local procedure setDetails() // TMY  / AYAN /  fetching details on basic of no
    var
        Items: Record Item;
        CahargeItem: Record "Item Charge";
        GLAccount: Record "G/L Account";
        Resource: Record Resource;
        fixAsset: Record "Fixed Asset";
        comment: Record "Standard Text";
    begin

        if rec.Type = rec.Type::Item then begin
            if Items.Get(Rec."No.") then begin
                rec.Description := Items.Description;
                rec."Long Desc" := Items."Detailed Description";
                if rec."Long Desc" = '' then begin
                    rec."Long Desc" := rec."Spec Info";
                end;
                Items.CalcFields(Inventory);
                rec."On Hand Balance" := Items.Inventory;
                Rec."Unit of Measure" := Items."Base Unit of Measure"; //TMY/Samia//241123//POC Bug Tracking-v1.0
            end;
        end
        else IF rec.Type = rec.Type::"G/L Account" then begin
            if GLAccount.Get(Rec."No.") then begin
                rec.Description := GLAccount.Name;
                if rec."Long Desc" = '' then begin
                    rec."Long Desc" := rec."Spec Info";
                end;
            end;
        end
        else IF rec.Type = rec.Type::Resource then begin
            if Resource.Get(Rec."No.") then begin
                rec.Description := Resource.Name;
                rec."Long Desc" := Resource."Name 2";
                if rec."Long Desc" = '' then begin
                    rec."Long Desc" := rec."Spec Info";
                end;
                Rec."Unit of Measure" := Resource."Base Unit of Measure"; //TMY/Samia//241123//POC Bug Tracking-v1.0
            end;
        end
        else if rec.Type = rec.Type::"Charge (Item)" then begin
            if CahargeItem.Get(Rec."No.") then begin
                Rec.Description := CahargeItem.Description;
                if rec."Long Desc" = '' then begin
                    rec."Long Desc" := rec."Spec Info";
                end;
            end;
        end
        else if rec.Type = rec.Type::"Fixed Asset" then begin
            if fixAsset.Get(Rec."No.") then begin
                rec.Description := fixAsset.Description;
                rec."Long Desc" := fixAsset."Description 2";
                if rec."Long Desc" = '' then begin
                    rec."Long Desc" := rec."Spec Info";
                end;
            end;
        end
        else if rec.Type = rec.Type::" " then begin
            if comment.Get(Rec."No.") then begin
                rec.Description := comment.Description;
                rec.CommntDesc := rec.Description;
                if rec."Long Desc" = '' then begin
                    rec."Long Desc" := rec."Spec Info";
                end;
            end;
        end;
    end;


}
