page 50034 "Specification Line List"
{
    PageType = List;
    ApplicationArea = All;
    UsageCategory = Lists;
    SourceTable = "Specification Line";
    Editable = false;

    layout
    {
        area(Content)
        {
            repeater(GroupName)
            {

                field("Inspection Group Code"; Rec."Inspection Group Code")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Inspection Group Code field.';
                }
                field("Spec ID"; Rec."Spec ID")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Spec ID field.';
                }
            }
        }
    }
}