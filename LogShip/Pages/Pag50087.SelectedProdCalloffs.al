page 50087 "Selected Prod Calloffs"
{
    ApplicationArea = All;
    Caption = 'Selected Prod Calloffs';
    PageType = List;
    SourceTable = "Selected Prod Calloffs";
    UsageCategory = Lists;
    ModifyAllowed = false;
    InsertAllowed = false;
    DeleteAllowed = false;

    layout
    {
        area(Content)
        {
            repeater(General)
            {
                field("Call-off ID"; Rec."Call-off ID")
                {
                    ToolTip = 'Specifies the value of the Call-off ID field.', Comment = '%';
                }
                field("Prod. Order No."; Rec."Prod. Order No.")
                {
                    ToolTip = 'Specifies the value of the Prod. Order No. field.', Comment = '%';
                }
            }
        }
    }
}
