pageextension 50115 "Cash Receipt Journal Ext" extends "Cash Receipt Journal"
{
    layout
    {
        addafter(Description)
        {

            field("Reference 1"; Rec."Reference 1")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the value of the CUS/SUPP field.', Comment = '%';
                Editable = true;
                Visible = true;
            }
            field("Reference 2"; Rec."Reference 2")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the value of the SKU/ITEM field.', Comment = '%';
                Editable = true;
                Visible = true;
            }
            field("Reference 3"; Rec."Reference 3")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the value of the EVC field.', Comment = '%';
                Editable = true;
                Visible = true;
            }
        }
        modify(Comments)
        {
            Editable = true;
            Visible = true;
        }
    }

    actions
    {
        // Add changes to page actions here
    }

    var
        myInt: Integer;
}
