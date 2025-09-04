table 50700 "Other Comment Header_POC-Purch"
{
    DataClassification = CustomerContent;
    fields
    {
        field(1; "Other Comment No"; Code[20])
        {
            Caption = 'Other Comment No';
        }
        field(2; "Description"; Text[50]) //ask : for text length
        {
            Caption = 'Description';
        }
        field(3; "Blanket Order No"; Code[20])
        {
            Caption = 'Blanket Order No';
            TableRelation = "Purchase Header"."No." where("Document Type" = filter("Blanket Order"));
        }
    }
}
