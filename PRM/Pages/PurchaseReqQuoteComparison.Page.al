page 60004 PurchaseReqQuoteComparison
{
    Caption = 'Requistion Quote Comparison';
    PageType = List;
    SourceTable = "Purchase Line";

    layout
    {
        area(content)
        {
            repeater(General)
            {
                field("Vendor No"; Rec."Buy-from Vendor No.")
                {
                    ApplicationArea = All;
                    Editable = false;
                }
                field("Vendor Name"; Rec."Buy-from Vendor Name")
                {
                    ApplicationArea = All;
                    Editable = false;
                }
                field("Quote No"; Rec."Quote No.")
                {
                    ApplicationArea = All;
                    Editable = false;
                }
                field("Type"; Rec."Type")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the line type.';
                    Editable = false;
                }
                field("No."; Rec."No.")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the number of the involved entry or record, according to the specified number series.';
                    Editable = false;
                }
                field(Description; Rec.Description)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies a description of the blanket purchase order.';
                    Editable = false;
                }
                field(Quantity; Rec.Quantity)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the quantity of the purchase order line.';
                    Editable = false;
                }
                field("Unit of Measure Code"; Rec."Unit of Measure Code")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies how each unit of the item or resource is measured, such as in pieces or hours. By default, the value in the Base Unit of Measure field on the item or resource card is inserted.';
                    Editable = false;
                }
                field("Direct Unit Cost"; Rec."Direct Unit Cost")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the cost of one unit of the selected item or resource.';
                    Editable = false;
                }
                field("Line Discount %"; Rec."Line Discount %")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the discount percentage that is granted for the item on the line.';
                    Editable = false;
                }
                field("Line Amount"; Rec."Line Amount")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the net amount, excluding any invoice discount amount, that must be paid for products on the line.';
                    Editable = false;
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
                    PurchReqHeader: Record "Purchase Requisition Header";
                    PQtoPO: Codeunit "Quote To Order";
                begin
                    PurchQuoteLine.Reset();
                    PurchQuoteLine.SetRange("PR No.", Rec."PR No.");
                    PurchQuoteLine.SetRange("Select Quote", true);
                    PurchQuoteLine.SetRange("Submitted for order", false);
                    if PurchQuoteLine.FindSet() then begin
                        PQtoPO.ConvertQuoteToOrder(PurchQuoteLine);
                        PurchQuoteLine.ModifyAll("Submitted for order", true);
                        PurchReqHeader.Reset();
                        PurchReqHeader.SetRange("No.", PurchQuoteLine."PR No.");
                        if PurchReqHeader.FindFirst() then begin
                            PurchReqHeader."PR Doc Status" := 'Order';
                            PurchReqHeader.Modify();
                        end;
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
        if Vend.get(rec."Buy-from Vendor No.") then Rec."Buy-from Vendor Name" := Vend.Name;
    end;
}
