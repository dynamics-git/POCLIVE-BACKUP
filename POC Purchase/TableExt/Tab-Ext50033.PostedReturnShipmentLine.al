tableextension 50033 "Posted Return Shipment Line" extends "Return Shipment Line"
{
    fields
    {
        field(60007; Comment; Text[300])
        {
            Caption = 'Comment';
            DataClassification = ToBeClassified;
            Editable = true;
        }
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
    }
}
