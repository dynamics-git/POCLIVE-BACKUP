page 50208 "Job Plan Line Resources"
{
    Caption = 'Job Plan Line Resources';
    PageType = ListPart;
    SourceTable = "Job Line Resource";
    AutoSplitKey = true;

    layout
    {
        area(content)
        {
            repeater(General)
            {
                field("Resource Type"; Rec."Resource Type")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Resource Type field.';
                }
                field("Work Type Code "; Rec."Work Type Code ")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Work Type Code  field.';
                }
                field("No."; Rec."No.")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the No. field.';
                }
                field(Description; Rec.Description)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Description field.';
                }
                field(Quantity; Rec.Quantity)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Quantity field.';
                }
                field("Hours "; Rec."Hours ")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Hours  field.';
                }
                field(Rate; Rec.Rate)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Rate field.';
                }
                field("Line Cost"; Rec."Line Cost")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Line Cost field.';
                }
            }
        }
    }
}
