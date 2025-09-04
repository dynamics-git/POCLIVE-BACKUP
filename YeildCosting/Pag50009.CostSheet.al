page 50009 "Cost Sheet"
{
    Caption = 'Cost Sheet';
    PageType = Document;
    SourceTable = "Cost Sheet Header";

    layout
    {
        area(content)
        {
            group(General)
            {
                Caption = 'General';

                field("No."; Rec."No.")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the No. field.';
                }
                field("From Date"; Rec."From Date")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the From Date field.';
                    Visible = false;
                }
                field("To Date"; Rec."To Date")
                {
                    ApplicationArea = All;
                    Visible = false;
                    ToolTip = 'Specifies the value of the To Date field.';
                }
            }
            part(Lines; "Cost Sheet Subform")
            {
                Caption = 'Lines';
                ApplicationArea = All;
                UpdatePropagation = Both;
                SubPageLink = "Document No." = field("No.");
            }
            part(Cost; "FG Standard Cost List")
            {
                Caption = 'Cost';
                ApplicationArea = All;
                UpdatePropagation = Both;
                Provider = Lines;
                SubPageLink = "Document No." = field("Document No.");
            }
            group(Costing)
            {
                Caption = 'Costing';
                Visible = false;
                field("Gross WA"; Rec."Gross WA")
                {
                    ApplicationArea = All;
                    Editable = false;
                    ToolTip = 'Specified Gross WA';
                }
                field("Item No."; Rec."Item No.")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Item No. field.';
                    Visible = false;
                }

                field("Raw Mat Price @ 1.0 mt"; Rec."Raw Mat Price @ 1.0 mt")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Raw Mat Price @ 1 Mt field.';
                    Visible = false;
                }
                field("Resedue No."; Rec."Resedue No.")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Resedue No. field.';
                    Visible = false;
                }
                field("Resedue Price"; Rec."Resedue Price")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Resedue Price @ 1 Mt field.';
                    Visible = false;
                }
                field("Net WA"; Rec."Net WA")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Net WA field.';
                    Style = StrongAccent;
                    Visible = false;
                }
                field("Standard Cost"; Rec."Standard Cost")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Standard Cost field.';
                    Visible = false;
                }

            }

        }
    }
    actions
    {
        area(Processing)
        {
            action(Copy)
            {
                ApplicationArea = All;
                Promoted = true;
                PromotedIsBig = true;
                Caption = 'Copy From Structure';
                Image = Calculate;
                trigger OnAction()
                var
                    StrList: Page "Structure List";
                    CostStr: Record "BOM Structure";
                begin
                    if Page.RunModal(Page::"Structure List", CostStr) = Action::LookupOK then begin
                        Rec.CopyStructure(Rec, CostStr.Code);
                        Message('Copied!!!');
                    end;
                end;
            }
            action(Calculate)
            {
                ApplicationArea = All;
                Promoted = true;
                PromotedIsBig = true;
                Caption = 'Calculate  Std. Cost';
                Image = Calculate;
                trigger OnAction()
                begin
                    Rec.CalcStandardPriceLine();
                    Message('Cost Updated');
                end;
            }
        }
    }
}
