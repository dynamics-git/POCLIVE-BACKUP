page 50011 "FG Standard Cost List"
{
    PageType = ListPart;
    SourceTable = "FG Standard Cost";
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
                    Style = Favorable;
                }
                field("Item Name"; Rec."Item Name")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Item Name field.';
                    Style = Favorable;
                }
                field("Standard Cost"; Rec."Standard Cost")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Standard Cost field.';
                    Style = Favorable;
                }
            }
        }

    }
}