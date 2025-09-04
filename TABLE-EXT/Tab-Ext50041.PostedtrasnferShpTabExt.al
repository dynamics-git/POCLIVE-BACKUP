tableextension 50041 "Posted trasnfer Shp Tab Ext" extends "Transfer Shipment Header"
{
    fields
    {
        field(50004; "Blanket Order No."; Code[20])
        {
            DataClassification = ToBeClassified;
            // TableRelation = "Sales Header"."No." where("Document Type" = filter('Blanket Order'));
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
}
