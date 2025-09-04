tableextension 50039 "Purch. Rcpt. Header Ext" extends "Purch. Rcpt. Header"
{
    fields
    {
        field(50711; "Order Type"; Option)
        {
            Caption = 'Order Type';
            DataClassification = CustomerContent;
            OptionMembers = "General","Oil","TOLL";
            // NotBlank = true;

        }
    }
}
