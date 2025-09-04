pageextension 50705 "Posted Purchase Invoice List" extends "Posted Purchase Invoices"
{
    layout
    {
        // Add changes to page layout here  
        addafter(Corrective)
        {
            field("User ID"; "User ID")
            {
                ApplicationArea = all;
                Visible = true;

            }
            field(SystemCreatedAt; SystemCreatedAt)
            {
                ApplicationArea = all;
                Visible = true;
            }
            field("VAT Bus. Posting Group"; "VAT Bus. Posting Group")
            {
                ApplicationArea = all;
                Visible = true;

            }

        }
        modify("Document Date")
        {
            Visible = true;
        }
    }

    actions
    {
        // Add changes to page actions here
    }

    var
        myInt: Integer;
}