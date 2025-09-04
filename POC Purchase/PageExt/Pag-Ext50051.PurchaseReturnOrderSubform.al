pageextension 50051 "Purchase Return Order Subform" extends "Purchase Return Order Subform"
{
    layout
    {
        addafter(Description)
        {
            field("Detailed Description"; "Detailed Description")
            {
                ApplicationArea = all;
            }
        }
        addafter(Description)
        {
            field(Comment; Rec.Comment)
            {
                ApplicationArea = all;
            }
            field("Reference 1"; Rec."Reference 1")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the value of the CUS/SUPP field.', Comment = '%';
            }
            field("Reference 2"; Rec."Reference 2")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the value of the SKU/ITEM field.', Comment = '%';
            }
            field("Reference 3"; Rec."Reference 3")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the value of the EVC field.', Comment = '%';
            }
        }
        // tmy adarsh / 25-42-5 need to flow packed item from item card
        modify("No.")
        {
            trigger OnAfterValidate()
            var
                Item: Record Item;
            begin
                Item.Reset();
                Item.SetRange("No.", rec."No.");
                if Item.FindFirst() then
                    rec."PACKED ITEM" := Item."PACKED ITEM";
                    rec."Detailed Description" := Item."Detailed Description";
            end;
        }
        // tmy adarsh / 25-42-5 need to flow packed item from item card


    }
}
