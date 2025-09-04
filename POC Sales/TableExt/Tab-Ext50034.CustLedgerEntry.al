tableextension 50034 "Cust Ledger Entry" extends "Cust. Ledger Entry"
{
    fields
    {
        field(50000; "Payment Terms Code"; Code[10])
        {
            Caption = 'Payment Terms Code';
            DataClassification = ToBeClassified;
        }
        //TMY / AYAN /BUG347 - Addition of Columns and rename

        field(50001; "Current Rate"; Decimal)
        {
            DataClassification = ToBeClassified;
        }
        // field(50002; "Agr No."; Code[20])
        // {
        //     DataClassification = ToBeClassified;
        // }
        // field(50003; "Salesperson Code"; Code[20])
        // {
        //     DataClassification = ToBeClassified;
        // }
        field(50004; "Due Days"; Integer)
        {
            DataClassification = ToBeClassified;
        }
        field(50111; "Blanket Order No."; Code[20])
        {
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

        //TMY / AYAN / 200225 / adding boolean fields for report
        field(60118; "GMP+"; Boolean)
        {
            Caption = 'GMP +';
            DataClassification = ToBeClassified;
        }

    }
}
