pageextension 50026 "Transfer Order List Ext" extends "Transfer Orders"
{
    layout
    {
        // Add changes to page layout here
        addafter("Direct Transfer")
        {
            field(Closed; rec.Closed)
            {
                ApplicationArea = all;
                Editable = true;
                Visible = true; // make it visible 
            }
            // TMY /ADARSH / 19-2-25 / Field Required by client 
            field("External Document No."; "External Document No.") { ApplicationArea = all; Visible = true; }
            // TMY /ADARSH / 19-2-25 / Field Required by client 

        }
    }

    actions
    {
        // Add changes to page actions here
    }

    var
        myInt: Integer;
}