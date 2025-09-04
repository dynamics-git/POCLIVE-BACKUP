page 60200 CostSheetList
{
    PageType = List;
    ApplicationArea = All;
    UsageCategory = Lists;
    Caption = 'Cost Sheet Header';
    SourceTable = "Cost Sheet Structure";
    //TMY / AYAN / 241024 / Bug376 - Create Structure List non editable page with new new ID. 
    DeleteAllowed = false;
    InsertAllowed = false;
    ModifyAllowed = false;
    Editable = false;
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
}
