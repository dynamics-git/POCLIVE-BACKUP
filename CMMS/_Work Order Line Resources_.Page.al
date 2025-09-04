page 50219 "Work Order Line Resources"
{
    Caption = 'Work Order Line Resources';
    PageType = ListPart;
    SourceTable = "Work Order Task Line Resource";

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
                field("Work Type Code"; Rec."Work Type Code")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Work Type Code field.';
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
                field("Estimated Quantity"; Rec."Estimated Quantity")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Estimated Quantity field.';
                }
                field("Estimated Hours"; Rec."Estimated Hours")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Estimated Hours field.';
                }
                field("Approved Quantity"; Rec."Approved Quantity")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Approved Quantity field.';
                }
                field("Approved Hours"; Rec."Approved Hours")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Approved Hours field.';
                }
                field(Rate; Rec.Rate)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Rate field.';
                }
                field("Estimated Line Cost"; Rec."Estimated Line Cost")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Estimated Line Cost field.';
                }
                field("Approved Line Cost"; Rec."Approved Line Cost")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Approved Line Cost field.';
                }
                field("Remarks "; Rec."Remarks ")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Remarks  field.';
                }
            }
        }
    }
}
