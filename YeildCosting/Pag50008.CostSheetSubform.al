page 50008 "Cost Sheet Subform"
{
    Caption = 'Cost Sheet Subform';
    PageType = ListPart;
    SourceTable = "Cost Sheet Line";
    DelayedInsert = true;
    AutoSplitKey = true;
    MultipleNewLines = true;

    layout
    {
        area(content)
        {
            repeater(General)
            {
                field("Document No."; Rec."Document No.")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Document No. field.';
                }
                field("Item No."; Rec."Item No.")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Item No. field.';
                }
                field("Structure Code"; Rec."Structure Code")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Structure Code field.';
                }
                field("Item Name"; Rec."Item Name")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Item Name field.';
                }
                field("Output Type"; Rec."Output Type")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Output Type field.';
                }
                field("Mfg UOM"; Rec."Mfg UOM")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Mfg UOM field.';
                }
                field("Yield %"; Rec."Yield %")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Yield % field.';
                }
                field("Costing %"; Rec."Costing %")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Costing % field.';
                }
                field("Sales Price"; Rec."Sales Price")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Sales Price field.';
                }
                field("Weighted Average"; Rec."Weighted Average")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Weighted Average field.';
                }
                field("Start Date"; Rec."Start Date")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Start Date field.';
                }
                field("End Date"; Rec."End Date")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the End Date field.';
                }
                field("Total WA"; Rec."Total WA")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Gross WA field.';
                }
                field("Raw Mat Price @ 1.0 mt"; Rec."Raw Mat Price @ 1.0 mt")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Raw Mat Price @ 1 Mt field.';
                }

                field("Net WA"; Rec."Net WA")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Net WA field.';
                    Style = StrongAccent;
                }
                field("Resedue Price"; Rec."Resedue Price")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Resedue Price @ 1 Mt field.';
                }
                field("Standard Cost"; Rec."Standard Cost")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Standard Cost field.';
                }

            }

        }

    }

}
