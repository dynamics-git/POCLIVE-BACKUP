tableextension 50404 "Purch. Rcpt. Line" extends "Purch. Rcpt. Line"
{
    fields
    {
        field(27003100; "Spec ID"; Code[20])
        {
            DataClassification = CustomerContent;
            Description = 'QC1.00';
            TableRelation = "Specification Header";
        }
        field(27003101; "Quantity Accepted"; Decimal)
        {
            Description = 'QC1.00';
            DataClassification = CustomerContent;
            trigger OnValidate()
            begin
                IF ("Quantity Accepted" + "Quantity Rework") > Quantity THEN
                    ERROR(Text33000250);
            end;
        }
        field(27003102; "Quantity Rework"; Decimal)
        {
            Description = 'QC1.00';
            DataClassification = CustomerContent;
            trigger OnValidate()
            begin
                VALIDATE("Quantity Accepted");
            end;
        }
        field(27003103; "QC Enabled"; Boolean)
        {
            Description = 'QC1.00';
            DataClassification = CustomerContent;
        }
        field(27003104; "Quantity Rejected"; Decimal)
        {
            Description = 'QC1.00';
            DataClassification = CustomerContent;
        }
        field(27003105; "Quality Before Receipt"; Boolean)
        {
            Description = 'QC1.00';
            DataClassification = CustomerContent;
        }
        field(27003109; "Spec Version"; Code[20])
        {
            Description = 'QC1.00';
            TableRelation = "Specification Version"."Version Code" WHERE("Specification No." = FIELD("Spec ID"));
            DataClassification = CustomerContent;
        }

        field(60007; comment; text[300])
        {
            Caption = 'comment';
            DataClassification = CustomerContent;
            Editable = false;
        }
        field(60008; "Reference 1"; Text[300])
        {
            Caption = 'CUS/SUPP';
            DataClassification = ToBeClassified;
            Editable = false;
        }
        field(60009; "Reference 2"; Text[300])
        {
            Caption = 'SKU/ITEM';
            DataClassification = ToBeClassified;
            Editable = false;
        }
        field(60010; "Reference 3"; Text[300])
        {
            Caption = 'EVC';
            DataClassification = ToBeClassified;
            Editable = false;
        }

        //TMY / AYAN / 250225 / adding new fields oil type
        field(60120; "Oil Type"; Option)
        {
            DataClassification = ToBeClassified;
            Caption = 'Oil Type';
            OptionMembers = CPO,CPKO,"CPO BASE","CPKO BASE","MIX CPO/CPKO";
        }
        field(60000; "PR No."; Code[20])
        {
            Caption = 'PR No.';
            DataClassification = CustomerContent;
        }
        field(60021; "RSPO MB"; Boolean)
        {
            DataClassification = ToBeClassified;
        }
        field(60022; "RSPO SG"; Boolean)
        {
            DataClassification = ToBeClassified;
        }
        field(60023; "RSPO"; Boolean)
        {
            DataClassification = ToBeClassified;
        }
        field(50711; "Order Type"; Option)
        {
            Caption = 'Order Type';
            DataClassification = CustomerContent;
            OptionMembers = "General","Oil","TOLL";
            // NotBlank = true;

        }
        //TMY / AYAN / 310725 / adding reversal date on undo recept
        field(60024; "Reversal Date"; date)
        {
            DataClassification = ToBeClassified;
        }

    }
    var
        Text33000250: Label 'Sum of the Quantity Accepted and Rejected should not be more than Receipt Quantity.';

}