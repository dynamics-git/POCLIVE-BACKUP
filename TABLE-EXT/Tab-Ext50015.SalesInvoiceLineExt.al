tableextension 50015 "Sales Invoice Line Ext" extends "Sales Invoice Line"
{
    fields
    {
        //TMY/Samia//110124 //Need to keep the ID same in archive and sales line table
        field(50009; Comment; Text[300])
        {
            Caption = 'Comment';
            DataClassification = ToBeClassified;
        }
        field(50021; "LC Details"; Code[1000])
        {
            DataClassification = ToBeClassified;
        }
        field(50023; "Freight"; Decimal) //ask : for text length, is flowfield from sales header?
        {
            Caption = 'Freight';
            DataClassification = ToBeClassified;
        }
        field(27003118; "Insurance"; Decimal) //TMY/Samia//260923
        {
            // Caption = 'Insurance';
            Caption = 'Insurance'; //TMY/Samia//210923
            DataClassification = ToBeClassified;
        }

        //

        //TMY / AYAN / 250225 / adding new fields oil type
        field(60120; "Oil Type"; Option)
        {
            DataClassification = ToBeClassified;
            Caption = 'Oil Type';
            OptionMembers = CPO,CPKO,"CPO BASE","CPKO BASE","MIX CPO/CPKO";
        }
        field(50097; "RSPO MB"; Boolean)
        {
            DataClassification = ToBeClassified;
        }
        field(50098; "RSPO SG"; Boolean)
        {
            DataClassification = ToBeClassified;
        }
        field(5021; "Rspo"; Boolean)
        {
            DataClassification = ToBeClassified;
        }
    }
}
