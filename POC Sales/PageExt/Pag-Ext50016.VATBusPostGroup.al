pageextension 50016 "VAT Business Post Group" extends "VAT Business Posting Groups"
{
    layout
    {
        addafter(Description)
        {
            field("Show SST"; "Show SST")
            {
                ApplicationArea = all;
            }
        }
    }
}
