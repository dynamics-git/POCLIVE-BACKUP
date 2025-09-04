page 50014 "Cost Sheet Structure"
{
    PageType = List;
    // ApplicationArea = All; //TMY / AYAN / 241024 / Bug376 - Create Structure List non editable page with new new ID.
    UsageCategory = Lists;
    Caption = 'Cost Sheet Header';
    SourceTable = "Cost Sheet Structure";

    layout
    {
        area(Content)
        {
            repeater(GroupName)
            {

                field("Structure Code"; Rec."Structure Code")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Structure Code field.';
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
                field("Output Type"; Rec."Output Type")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Output Type field.';
                    trigger OnValidate()
                    var
                        Item: Record Item;
                    begin
                        if Rec."Output Type" = 'RAW MAT' then begin
                            if Item.Get(Rec."Item No.") then
                                Rec."Raw Mat Price @ 1.0 mt" := Item."Unit Cost";
                        end
                        else
                            Rec."Raw Mat Price @ 1.0 mt" := 0;

                    end;
                }
                field("Costing %"; Rec."Costing %")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Costing % field.';
                    Visible = false;
                }
                field("Raw Mat Price @ 1.0 mt"; Rec."Raw Mat Price @ 1.0 mt")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Raw Mat Price @ 1 Mt field.';
                }
                field("Yield %"; Rec."Yield %")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Yield % field.';
                }
                field("Sales Price"; Rec."Sales Price")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Sales Price field.';
                    Visible = false;
                }
                field("Weighted Average"; Rec."Weighted Average")
                {
                    ApplicationArea = All;
                    Visible = false;
                    ToolTip = 'Specifies the value of the Weighted Average field.';
                }
                field(Certified; Rec.Certified)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Certified field.';
                }

            }
            part(CSL; "Monthly Cost Sheet Lines")
            {
                ApplicationArea = All;
                Editable = true;
                Visible = false;
            }


        }
    }
    actions
    {
        area(Processing)
        {
            action(Coy)
            {
                ApplicationArea = All;
                Caption = 'Create Cost Line';
                PromotedIsBig = true;
                Visible = false;
                Promoted = true;
                Image = CopyCostBudget;
                RunObject = report "Copy Cost Structure";
            }
            action(Certify)
            {
                ApplicationArea = All;
                Caption = 'Certify & Lock';
                PromotedIsBig = true;
                Promoted = true;
                Image = Certificate;
                trigger OnAction()
                begin
                    if Rec.FindSet() then
                        repeat
                            Rec.TestField("Output Type");
                            Rec.TestField("Item No.");
                            Rec.TestField("Mfg UOM");
                            if Rec."Output Type" = 'RAW MAT' then
                                Rec.TestField("Raw Mat Price @ 1.0 mt");
                            if Rec."Output Type" = 'FINISHED' then begin
                                // Rec.TestField("Costing %");
                                Rec.TestField("Yield %");
                                // Rec.TestField("Sales Price");
                            end;
                            if Rec."Output Type" = 'RESIDUE' then
                                Rec.TestField("Yield %");
                        until Rec.Next() = 0;
                    Rec.ModifyAll(Rec.Certified, true);
                    //  CurrPage.Update();
                    Message('Cost Sheet Certified & Locked!');
                end;
            }
            action(Reopen)
            {
                ApplicationArea = All;
                Caption = 'Reopen & Un-Lock';
                PromotedIsBig = true;
                Promoted = true;
                //Visible = false;
                Image = Certificate;
                trigger OnAction()
                begin
                    Rec.ModifyAll(Rec.Certified, false);
                    CurrPage.Update();
                    Message('Cost Sheet Unlocked!');
                end;
            }
        }
    }
}