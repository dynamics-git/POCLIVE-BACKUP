tableextension 50018 "Sales Invoice Header Ext" extends "Sales Invoice Header"
{
    fields
    {
        field(50010; "Type"; Option)
        {
            // Caption = 'Type';
            //TMY/Samia//260923
            Caption = 'Type (Export/Local)';
            // TMY /ADARSH / 30-5-25, need a new option Sundry
            OptionMembers = " ","Export","Local","Sundry";
            Editable = true;
        }
        //50020 to match Sales Header Table
        field(50020; "Custom Info"; Text[100])
        {
            DataClassification = ToBeClassified;
            Caption = 'Custom Info';
        }
        //TMY ADARSH 2-7-24
        field(50072; "LC No."; Text[20])
        {
            Caption = 'LC No.';
        }
        //TMY ADARSH 2-7-24

        //TMY ADARSH 29-8-24

        field(50094; "LC Details"; text[2048])
        {
            DataClassification = ToBeClassified;
        }
        //TMY ADARSH 29-8-24

        //TMY / AYAN / 200225 / adding boolean fields for report
        field(60118; "GMP+"; Boolean)
        {
            Caption = 'GMP +';
            DataClassification = ToBeClassified;
        }
        field(50116; "Project Element"; Text[10])
        {
            Description = '//TMY VK 20-02-2025';
        }
        //TMY / ADARSH /23-2-25 Adding Lc details for the report
        field(50095; "LC Details 2"; text[2048])
        {
            DataClassification = ToBeClassified;
        }
        field(50118; "Sample Boolean"; Boolean)
        {
            DataClassification = ToBeClassified;
        }
        field(50119; "emy QR Code"; Blob)
        {
            DataClassification = ToBeClassified;
        }


    }

}
