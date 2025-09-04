tableextension 50046 "Transfer header" extends "Transfer Header"
{
    fields
    {
        // Add changes to table fields here
        field(50001; "Transfer From Country Name"; Text[50])
        {
            DataClassification = ToBeClassified;
            Editable = false;
        }
        field(50002; "Transfer to Country Name"; Text[50])
        {
            DataClassification = ToBeClassified;
            Editable = false;
        }
        field(50003; "Closed"; Boolean)
        {
            DataClassification = ToBeClassified;
        }
        field(50004; "Blanket Order No."; Code[20])
        {
            DataClassification = ToBeClassified;
            TableRelation = "Sales Header"."No." where("Document Type" = filter('Blanket Order'));
            
        }
        field(50005; "Customer No."; Code[20])
        {
            DataClassification = ToBeClassified;
        }
        field(50006; "Customer Name"; text[100])
        {
            DataClassification = ToBeClassified;
        }
        field(50007; "Sell-to Contact"; text[100])
        {
            DataClassification = ToBeClassified;
        }
        field(50008; "Sell-to Country"; Text[50])
        {
            DataClassification = ToBeClassified;
        }
        field(50009; "Sell-to City"; text[30])
        {
            DataClassification = ToBeClassified;
        }
        field(50010; "Sell-to Address 2"; text[50])
        {
            DataClassification = ToBeClassified;
        }
        field(50011; "Sell-to Address"; text[100])
        {
            DataClassification = ToBeClassified;
        }
        field(50012; "Sell-to Post Code"; code[20])
        {
            DataClassification = ToBeClassified;
        }
    }

    keys
    {
        // Add changes to keys here
    }

    fieldgroups
    {
        // Add changes to field groups here
    }

    var
        myInt: Integer;
}