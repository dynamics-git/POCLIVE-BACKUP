page 50031 "Item Sales Price"
{
    ApplicationArea = All;
    Caption = 'Item Sales Price';
    PageType = List;
    SourceTable = "Item Sales Price";
    UsageCategory = Lists;

    layout
    {
        area(content)
        {
            repeater(General)
            {
                field("Item No."; Rec."Item No.")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Item No. field.';
                }
                field("Sales Price"; Rec."Sales Price")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Sales Price field.';
                    trigger OnValidate()
                    var
                        MCSL: Record "Monthly Cost Sheet Line";
                    begin
                        MCSL.Reset();
                        MCSL.SetRange("Item No.", Rec."Item No.");
                        if MCSL.FindSet() then
                            repeat
                                MCSL.Validate("Sales Price", Rec."Sales Price");
                                MCSL.Modify();
                            until MCSL.Next() = 0;
                    end;
                }
            }
        }
    }
    actions
    {
        area(Processing)
        {
            // action(CalculateCosting)
            // {
            //     ApplicationArea = All;
            //     Caption = 'Calculate Costing';
            //     Promoted = true;
            //     PromotedCategory = Process;
            //     PromotedIsBig = true;
            //     Image = CalculateCost;

            //     trigger OnAction()
            //     var
            //         MCSL: Record "Monthly Cost Sheet Line";
            //         TotalWA: Decimal;
            //     begin
            //         Clear(TotalWA);
            //         if Rec.FindSet() then
            //             repeat
            //                 TotalWA += Rec."Sales Price";
            //             until Rec.Next() = 0;
            //         MCSL.Reset();
            //         if MCSL.FindSet() then
            //             repeat
            //                 if MCSL."Weighted Average" <> 0 then
            //                     MCSL."Costing %" := TotalWA / MCSL."Weighted Average";
            //                 MCSL.Modify();
            //             until MCSL.Next() = 0;

            //         Message('Costing % has been calculated.');
            //     end;
            // }
        }

    }
}
