pageextension 50011 "Sales Order List Ext" extends "Sales Order List"
{
    layout
    {
        addafter("No.")
        {
            field("Blanket Order No."; "Blanket Order No.")
            {
                ApplicationArea = all;
            }
        }
        // TMY /ADARSH / 19-2-25 / Field Required by client 
        addafter("Sell-to Customer No.")
        {
            field("PACKED ITEM"; rec."PACKED ITEM")
            {
                ApplicationArea = all;
            }
            field("Requested Delivery Date Custom"; rec."Requested Delivery Date Custom")
            {
                ApplicationArea = all;
            }
        }
        modify("Requested Delivery Date")
        {
            Visible = false;
        }

        addafter(Status)
        {
            field("Overdue Shipment"; "Overdue Shipment")
            {
                ApplicationArea = all;
                Visible = true;
            }
            field("Credit Limit Exceeded"; "Credit Limit Exceeded")
            {
                ApplicationArea = all;
                Visible = true;
            }
            field("LC Received"; "LC Received")
            {
                ApplicationArea = all;
                Visible = true;
            }
        }
        modify("External Document No.")
        {
            Visible = true;
        }
        // TMY /ADARSH / 19-2-25 / Field Required by client 


        addafter("Location Code")
        {
            field("TBA Listing"; Rec."TBA Listing")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the value of the TBA Listing field.';
            }


        }
        addafter("Amount Including VAT")
        {
            field(Closed; rec.Closed)
            {
                ApplicationArea = all;
                Editable = true;
            }

        }
    }
    actions
    {
        addafter("&Print")
        {
            action("Update Marking")
            {
                ApplicationArea = all;
                trigger OnAction()
                var
                    MarkingReport: Report "Update Changes"; // TMY /ADARSH /12-3-25/ Name of the report is changed
                begin

                    MarkingReport.Run();
                end;
            }

        }
    }
    // trigger OnAfterGetRecord()
    // var
    //     SalesLine: Record "Sales Line";
    // begin
    //     Clear(BlanketOrderNo);
    //     SalesLine.Reset();
    //     SalesLine.SetRange("Document Type", Rec."Document Type"::Order);
    //     SalesLine.SetRange("Document No.", Rec."No.");
    //     SalesLine.SetFilter("Blanket Order No.", '<>%1', '');
    //     if SalesLine.FindFirst() then
    //         BlanketOrderNo := SalesLine."Blanket Order No.";

    // end;

    var
        BlanketOrderNo: Code[20];
}
