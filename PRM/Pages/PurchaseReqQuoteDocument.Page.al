page 60007 PurchaseReqQuoteDocument
{
    Caption = 'Purchase Requisition Quote Document';
    PageType = Document;
    SourceTable = "Purchase Requisition Header";

    layout
    {
        area(content)
        {
            group("Purchase Requisition Header")
            {
                field("No."; Rec."No.")
                {
                    ApplicationArea = All;
                    Editable = false;
                    ToolTip = 'Specifies the value of the No. field.';
                }
                field("Requisition Date"; Rec."Requisition Date")
                {
                    ApplicationArea = All;
                    Editable = false;
                    ToolTip = 'Specifies the value of the Requisition Date field.';
                }
                field("Document Type"; Rec."Document Type")
                {
                    ApplicationArea = All;
                    Editable = false;
                    ToolTip = 'Specifies the value of the Document Type field.';
                }
                field(Status; Rec.Status)
                {
                    ApplicationArea = All;
                    Editable = false;
                    ToolTip = 'Specifies the value of the Status field.';
                }
            }
            part(PRQuote; PurchaseReqQuoteSubform)
            {
                ApplicationArea = All;
                SubPageLink = "PR No." = field("No."), "Document Type" = field("Document Type");
            }
        }
    }
}
