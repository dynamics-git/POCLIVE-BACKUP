page 50029 "Packing List"
{
    ApplicationArea = All;
    Caption = 'Packing List';
    PageType = List;
    SourceTable = Packings;
    UsageCategory = Administration;

    layout
    {
        area(content)
        {
            repeater(General)
            {
                field("Code"; Rec."Code")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Code field.';
                }
                field(Description; Rec.Description)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Description field.';
                }
                field("Insurance %"; "Insurance %")
                {
                    ApplicationArea = all;
                }
                field("Insurance Applicable"; "Insurance Applicable")
                {
                    ApplicationArea = all;
                }
            }
        }
    }
}
