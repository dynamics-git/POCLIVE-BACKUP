tableextension 50021 "Gen. Journal Line Ext" extends "Gen. Journal Line"
{
    fields
    {
        // field(60007; comment; text[300])
        // {
        //     Caption = 'comment';
        //     DataClassification = CustomerContent;
        //     Editable = false;
        // }
        field(60008; "Reference 1"; Text[300])
        {
            Caption = 'CUS/SUPP';
            DataClassification = ToBeClassified;
            Editable = true;
        }
        field(60009; "Reference 2"; Text[300])
        {
            Caption = 'SKU/ITEM';
            DataClassification = ToBeClassified;
            Editable = true;
        }
        field(60010; "Reference 3"; Text[300])
        {
            Caption = 'EVC';
            DataClassification = ToBeClassified;
            Editable = true;
        }
        //Tecsa VK
        field(60012; "Residue Value Entry No"; Integer)
        {
            Editable = true;
        }
        //Tecsa VK
        //TMY / AYAN /BUG347 - Addition of Columns and rename
        field(50111; "Blanket Order No."; Code[20])
        {
            DataClassification = ToBeClassified;
        }

        //TMMY / AYAN / 301024 / BUG379 -  General Journal Add Field Item No Source No
        field(60200; "Item No."; Code[20])
        {
            DataClassification = ToBeClassified;
        }
        //TMY / AYAN / 200225 / adding boolean fields for report
        field(60118; "GMP+"; Boolean)
        {
            Caption = 'GMP +';
            DataClassification = ToBeClassified;
        }
        field(50010; "Type"; Option)
        {
            // Caption = 'Type';
            //TMY/Samia//260923
            Caption = 'Type (Export/Local)';
            // TMY /ADARSH / 30-5-25, need a new option Sundry
            OptionMembers = " ","Export","Local","Sundry";
            Editable = true;
        }

    }
}
