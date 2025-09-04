//TMY-ashik-20-sept-2024, BUG #353 Add - Purchase Requisition Lines
page 60300 "Purchase Requisition Lines"
{
    ApplicationArea = Basic, Suite;
    Caption = 'Purchase Requisition Lines';
    Editable = false;
    LinksAllowed = false;
    PageType = List;
    AutoSplitKey = true;
    DelayedInsert = true;
    SourceTable = "Purchase Requisition Line";
    UsageCategory = Lists;


    layout
    {
        area(content)
        {
            repeater(Control1)
            {
                ShowCaption = false;

                field("Document Type"; Rec."Document Type")
                {
                    ApplicationArea = Basic, Suite;
                    ToolTip = 'Specifies the value of the Document Type field.';
                }
                field("Document No."; Rec."Document No.")
                {
                    ApplicationArea = Basic, Suite;
                    ToolTip = 'Specifies the value of the Document No. field.';
                }
                field("Vendor No."; Rec."Vendor No.")
                {
                    ApplicationArea = Basic, Suite;
                    ToolTip = 'Specifies the value of the Vendor No. field.', Comment = '%';
                }
                field("Type"; Rec."Type")
                {
                    ApplicationArea = Basic, Suite;
                    ToolTip = 'Specifies the value of the Type field.';
                }
                field("No."; Rec."No.")
                {
                    ApplicationArea = Basic, Suite;
                    ToolTip = 'Specifies the value of the No. field.';
                }
                field(Description; Rec.Description)
                {
                    ApplicationArea = Basic, Suite;
                    ToolTip = 'Specifies the value of the Description field.', Comment = '%';
                }
                field("Spec Info"; Rec."Spec Info")
                {
                    ApplicationArea = Basic, Suite;
                    ToolTip = 'Specifies the value of the Spec Info field.', Comment = '%';
                }
                field(Quantity; Rec.Quantity)
                {
                    ApplicationArea = Basic, Suite;
                    ToolTip = 'Specifies the value of the Quantity field.';
                }
                field("Unit of Measure"; Rec."Unit of Measure")
                {
                    ApplicationArea = Basic, Suite;
                    ToolTip = 'Specifies the value of the Unit of Measure field.';
                }
                field("Unit Cost"; Rec."Unit Cost")
                {
                    ApplicationArea = Basic, Suite;
                    ToolTip = 'Specifies the value of the Unit Cost field.';
                }
                field(Amount; Rec.Amount)
                {
                    ApplicationArea = Basic, Suite;
                    ToolTip = 'Specifies the value of the Amount field.';
                }
                field("PO No."; Rec."PO No.")
                {
                    ApplicationArea = Basic, Suite;
                    ToolTip = 'Specifies the value of the PO No. field.', Comment = '%';
                }
                field("PQ No."; Rec."PQ No.")
                {
                    ApplicationArea = Basic, Suite;
                    ToolTip = 'Specifies the value of the PQ No. field.', Comment = '%';
                }
            }
        }

    }

    actions
    {
        area(Processing)
        {
            group("&Line")
            {
                Caption = '&Line';
                Image = Line;
                action("Show Document")
                {
                    Caption = 'Show Document';
                    Image = View;
                    ShortCutKey = 'Shift+F7';
                    ToolTip = 'Open the document that the selected line exists on.';
                    ApplicationArea = All;
                    Promoted = true;
                    PromotedOnly = true;
                    PromotedIsBig = true;
                    PromotedCategory = Process;
                    RunObject = Page "Purchase Requisition Document";
                    RunPageMode = View;
                    RunPageLink = "No." = field("Document No."), "Document Type" = field("Document Type");
                }

            }
        }

    }
}

