tableextension 50023 "Item Leger Entry" extends "Item Ledger Entry"
{
    fields
    {
        // Tecsa-VK 07092024
        field(50100; "Residue Adj Entry"; Boolean)
        {
            DataClassification = ToBeClassified;
        }
        field(50102; "Residue Adj Line No."; Integer)
        {
            DataClassification = ToBeClassified;
        }
        // Tecsa-VK 07092024
        field(60007; Comment; text[300])
        {
            Caption = 'COMMENT';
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

        //TMY / AYAN / 200225 / adding boolean fields for report
        field(60118; "GMP+"; Boolean)
        {
            Caption = 'GMP +';
            DataClassification = ToBeClassified;
        }

        //TMY Adarsh // 17-12-24 // flow PR No from Purchase Line To ILE//
        field(60011; "PR No."; Code[20])
        {
            Caption = 'PR No.';
            DataClassification = CustomerContent;
        }
        field(60012; "Original Quantity"; Decimal)
        {
            DataClassification = ToBeClassified;
            Caption = 'Outstanding Quantity';
        }

        field(60013; "Ordered Quantity"; Decimal)
        {
            DataClassification = ToBeClassified;
        }
        field(60014; "Recieved Quantity"; Decimal)
        {
            DataClassification = ToBeClassified;
        }
        field(60015; "PO Line Amount"; Decimal)
        {
            // Caption = 'PR No.';
            DataClassification = CustomerContent;
        }
        field(60016; "PO Order Type"; Option)
        {
            DataClassification = CustomerContent;
            OptionMembers = "General","Oil","TOLL";
        }
        field(60017; "PR Direct Unit Cost"; Decimal)
        {
            DataClassification = ToBeClassified;
        }
        // flow PR No from Purchase Line To ILE//


        //TMY / AYAN / 043025 / adding item category business area and packed item for manual phy inv filter
        field(60018; "Item Category"; Code[20])
        {
            DataClassification = ToBeClassified;
        }
        field(60019; "Packed Item"; Code[20])
        {
            DataClassification = ToBeClassified;
        }
        field(60020; "Business Area"; Code[20])
        {
            DataClassification = ToBeClassified;
        }

        //adding total hours
        field(50101; "Total Hours"; Decimal)
        {
            DataClassification = ToBeClassified;
        }
        //TMY / AYAN / 310725 / adding reversal date on undo recept
        field(60021; "Reversal Date"; date)
        {
            DataClassification = ToBeClassified;
        }
    }
}
