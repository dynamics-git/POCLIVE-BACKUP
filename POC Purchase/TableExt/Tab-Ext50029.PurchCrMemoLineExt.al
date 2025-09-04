tableextension 50029 "Purch. Cr. Memo Line Ext" extends "Purch. Cr. Memo Line"
{
    fields
    {
        field(60007; Comment; Text[300])
        {
            Caption = 'Comment';
            Editable = true;
        }
        field(60008; "Reference 1"; Text[300])
        {
            Caption = 'CUS/SUPP';
            Editable = true;
        }
        field(60009; "Reference 2"; Text[300])
        {
            Caption = 'SKU/ITEM';
            Editable = true;
        }
        field(60010; "Reference 3"; Text[300])
        {
            Caption = 'EVC';
            Editable = true;
        }
    }
}
