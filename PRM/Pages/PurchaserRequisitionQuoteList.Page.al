page 60005 PurchaserRequisitionQuoteList
{
    ApplicationArea = All;
    Caption = 'Purchase Requisitons Quote Comparison';
    PageType = List;
    SourceTable = "Purchase Requisition Header";
    UsageCategory = Lists;
    CardPageId = PurchaseReqQuoteDocument;

    layout
    {
        area(content)
        {
            repeater(General)
            {
                field("No."; Rec."No.")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the No. field.';
                }
                field("Document Type"; Rec."Document Type")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Document Type field.';
                }
                field("Requisition Date"; Rec."Requisition Date")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Requisition Date field.';
                }
                field(Status; Rec.Status)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Status field.';
                }
                field("No. Series"; Rec."No. Series")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the No. Series field.';
                }
            }
        }
    }
}
