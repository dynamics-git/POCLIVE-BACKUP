pageextension 50106 "Purchase Quote Ext" extends "Purchase Quote"
{
    layout
    {
        addafter("Order Date")
        {
            field("PR No."; Rec."PR No.")
            {
                ApplicationArea = all;
                Editable = false;
            }
        }

    }
    actions
    {
        addafter("&Quote")
        {
            action("Quotation")
            {
                Caption = 'Quotation';
                ApplicationArea = all;
                Promoted = true;
                PromotedCategory = Report;
                PromotedIsBig = true;
                Image = Report2;

                trigger OnAction()
                var
                    PurchaseHeader: Record "Purchase Header";
                begin
                    PurchaseHeader.Reset();
                    PurchaseHeader.SetRange("Document Type", rec."Document Type");
                    PurchaseHeader.SetRange("No.", rec."No.");
                    PurchaseHeader.SetRange("Buy-from Vendor No.", rec."Buy-from Vendor No.");
                    if PurchaseHeader.FindFirst() then begin
                        Report.Run(50041, true, false, PurchaseHeader);
                    end;
                end;
            }
        }


    }
    var
        DocPrint: Codeunit "Document-Print";
}
