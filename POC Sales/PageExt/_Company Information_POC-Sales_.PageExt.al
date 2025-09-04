pageextension 50000 "Company Information_POC-Sales" extends "Company Information"
{
    layout
    {
        addafter(Picture)
        {
            field("Demo Company"; Rec."Demo Company")
            {
                ApplicationArea = All;
                Editable = true;
                Visible = true;
            }
            field("RSPO Certificate Name"; Rec."RSPO Certificate Name")
            {
                ApplicationArea = All;
            }
            field("RSPO Certificate Number"; Rec."RSPO Certificate Number")
            {
                ApplicationArea = All;
            }
            field("RSPO Certificate Expiry Date"; Rec."RSPO Certificate Expiry Date")
            {
                ApplicationArea = All;
            }
            field("EXEMPTION CERTIFICATE NO"; rec."EXEMPTION CERTIFICATE NO")
            {
                ApplicationArea = all;
            }
            field("Description of Goods Logo"; "Description of Goods Logo")
            {
                ApplicationArea = all;
                Editable = true;
                Caption = 'RSPO Logo';

            }
        }
        // TMY / ADARSH / 20-3-25/Change the layout of Company info for user preference and for the all the reports having comp info
        modify("Fax No.")
        {
            Visible = false;
        }
        addafter("Phone No.")
        {
            field("Fax No.2"; "Fax No.")
            {
                ApplicationArea = all;
            }
        }
        modify("Industrial Classification")
        {
            Visible = false;
        }
        addafter("Registration No.")
        {
            field("Industrial Classification2"; "Industrial Classification")
            {
                ApplicationArea = all;
                Caption = 'Registration No. 2';

            }
        }
        // TMY / ADARSH / 20-3-25/Change the layout of Company info for user preference and for the all the reports having comp info
    }
}
