page 50025 "Monthly Cost Sheet Lines"
{
    PageType = ListPart;
    // ApplicationArea = All;
    // UsageCategory = Lists;
    SourceTable = "Monthly Cost Sheet Line";

    layout
    {
        area(Content)
        {
            repeater(GroupName)
            {

                field("Document No."; Rec."Document No.")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Document No. field.';
                }
                field("Output Type"; Rec."Output Type")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Output Type field.';
                }
                field(Month; Rec.Month)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Month field.';
                }
                field(Year; Rec.Year)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Year field.';
                }
                field("End Date"; Rec."End Date")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the End Date field.';
                }
                field("Item No."; Rec."Item No.")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Item No. field.';

                }
                field("Item Name"; Rec."Item Name")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Item Name field.';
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
                field("Calculated Cost"; Rec."Calculated Cost")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Calculated Cost % field.';
                }
                field("Cost per MT"; Rec."Cost per MT")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Cost @ 1 MT field.';
                }
                field("MT Value"; Rec."MT Value")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the MT Value field.';
                }
                field("Total WA"; Rec."Total WA")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Total WA field.';
                }
                field("Standard Cost"; Rec."Standard Cost")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Standard Cost field.';
                }
                field("Resedue Price"; Rec."Resedue Price")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Resedue Price field.';
                }
                field("Net WA"; Rec."Net WA")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Net WA field.';
                }
                field("Raw Mat Price @ 1.0 mt"; Rec."Raw Mat Price @ 1.0 mt")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Raw Mat Price @ 1 Mt field.';
                }
            }
        }

    }

    actions
    {
        area(Processing)
        {
            action(Calculate)
            {
                ApplicationArea = All;
                Promoted = true;
                PromotedCategory = Process;
                PromotedIsBig = true;
                Image = CalculateCost;
                Caption = 'Calculate Std. Cost';
                trigger OnAction();
                var
                    MonthlyCostLine: Record "Monthly Cost Sheet Line";
                begin
                    MonthlyCostLine.Reset();
                    MonthlyCostLine.SetRange("Document No.", Rec."Document No.");
                    MonthlyCostLine.SetRange(Month, Rec.Month);
                    MonthlyCostLine.Setrange("Output Type", 'RAW MAT');
                    if MonthlyCostLine.IsEmpty then
                        Error('RAW MAT must be defined');
                    Rec.CalcStandardCostLine();
                end;
            }
            action(Copy)
            {
                ApplicationArea = All;
                Caption = 'Delete Structure';
                // RunObject = report "Copy Structure";
                PromotedIsBig = true;
                Promoted = true;
                Image = Copy;
                trigger OnAction()
                begin
                    DeleteAll();
                end;
            }

        }
    }
}