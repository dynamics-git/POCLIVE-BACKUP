page 50063 "Description of Goods"
{
    Caption = 'Description of Goods';
    PageType = List;
    SourceTable = "Description of Goods";
    AutoSplitKey = true;
    DelayedInsert = true;

    layout
    {
        area(Content)
        {
            repeater(General)
            {
                field("line No."; Rec."line No.")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the line No. field.', Comment = '%';
                }
                field(Details; Rec.Details)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Details field.', Comment = '%';
                }
                field("Details Value"; Rec."Details Value")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Details Value field.', Comment = '%';
                    Visible = false;
                }
            }
        }

    }
    trigger OnNewRecord(BelowxRec: Boolean)
    begin
        NewLine();
    end;
}
