tableextension 50027 "Invoice Posting Buffer Ext" extends "Invoice Post. Buffer"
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
            Caption = 'Reference 1';
            Editable = true;
        }
        field(60009; "Reference 2"; Text[300])
        {
            Caption = 'Reference 2';
            Editable = true;
        }
        field(60010; "Reference 3"; Text[300])
        {
            Editable = true;
        }

    }
}
