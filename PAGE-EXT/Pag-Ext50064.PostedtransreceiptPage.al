pageextension 50064 "Posted trans receipt Page" extends "Posted Transfer Receipt"
{
    layout
    {
        addafter("Posting Date")
        {
            field("Blanket Order No."; "Blanket Order No.")
            {
                ApplicationArea = all;
                Editable = false;

            }
            field("Customer No."; "Customer No.")
            {
                ApplicationArea = all;
                Editable = false;
            }
            field("Customer Name"; "Customer Name")
            {
                ApplicationArea = all;
                Editable = false;


            }
        }
    }
}
