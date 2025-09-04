page 60006 PurchaseReqQuoteSubform
{
    Caption = 'Purchase Requisition Quote Lines';
    PageType = ListPart;
    SourceTable = "Purchase Line";

    layout
    {
        area(content)
        {
            repeater(General)
            {
                field("Buy-from Vendor No."; Rec."Buy-from Vendor No.")
                {
                    ApplicationArea = All;
                    Caption = 'Vendor No.';
                    ToolTip = 'Specifies the name of the vendor who delivered the items.';

                    trigger OnValidate()
                    var
                        Vend: Record Vendor;
                    begin
                        if Vend.get(Rec."Buy-from Vendor No.") then Rec."Buy-from Vendor Name" := Vend.Name;
                    end;
                }
                field("Buy-from Vendor Name"; Rec."Buy-from Vendor Name")
                {
                    ApplicationArea = All;
                    Caption = 'Vendor Name';
                    ToolTip = 'Specifies the value of the Vendor Name field.';
                }
                field("Document No."; Rec."Document No.")
                {
                    ApplicationArea = All;
                    Caption = 'Quote Document No.';
                    ToolTip = 'Specifies the document number.';
                }
                field("Type"; Rec."Type")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the line type.';
                }
                field("No."; Rec."No.")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the number of the involved entry or record, according to the specified number series.';
                }
                field(Description; Rec.Description)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies a description of the blanket purchase order.';
                }
                field(Quantity; Rec.Quantity)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the quantity of the purchase order line.';
                }
                field("Unit of Measure Code"; Rec."Unit of Measure Code")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies how each unit of the item or resource is measured, such as in pieces or hours. By default, the value in the Base Unit of Measure field on the item or resource card is inserted.';
                }
                field("Direct Unit Cost"; Rec."Direct Unit Cost")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the cost of one unit of the selected item or resource.';
                }
                field("Line Discount %"; Rec."Line Discount %")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the discount percentage that is granted for the item on the line.';
                }
                field("Line Amount"; Rec."Line Amount")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the net amount, excluding any invoice discount amount, that must be paid for products on the line.';
                }
                field("Select Quote"; Rec."Select Quote")
                {
                    Caption = 'Select This Quote';
                    ApplicationArea = All;
                }
            }
        }
    }
    actions
    {
        area(Processing)
        {
            action("Make Order")
            {
                ApplicationArea = All;
                Image = MakeOrder;
                Caption = 'Make Order';

                trigger OnAction()
                var
                    PurchQuoteLine: Record "Purchase Line";
                    PurchQuoteHeader: Record "Purchase Header";
                    PQtoPO: Codeunit "Quote To Order";
                begin
                    PurchQuoteLine.Reset();
                    PurchQuoteLine.SetRange("PR No.", Rec."PR No.");
                    PurchQuoteLine.SetRange("Select Quote", true);
                    PurchQuoteLine.SetRange("Submitted for order", false);
                    if PurchQuoteLine.FindSet() then begin
                        PQtoPO.ConvertQuoteToOrder(PurchQuoteLine);
                        PurchQuoteLine.ModifyAll("Submitted for order", true);
                        Message('All Purchase Order are created');
                    end
                end;
            }
        }
    }
    trigger OnAfterGetRecord()
    var
        Vend: Record Vendor;
    begin
        if Vend.get(Rec."Buy-from Vendor No.") then Rec."Buy-from Vendor Name" := Vend.Name;
    end;
}
