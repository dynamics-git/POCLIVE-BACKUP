page 50201 "Equipments "
{
    ApplicationArea = All;
    Caption = 'CMMS Equipments';
    PageType = List;
    SourceTable = "Fixed Asset";
    UsageCategory = Lists;
    CardPageId = "Equipment Document";
    SourceTableView = sorting("No.")where(Equipment=filter(true));

    layout
    {
        area(content)
        {
            repeater(General)
            {
                field("No."; Rec."No.")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the number of the involved entry or record, according to the specified number series.';
                }
                field(Description; Rec.Description)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies a description of the fixed asset.';
                }
                field("Responsible Employee"; Rec."Responsible Employee")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies which employee is responsible for the fixed asset.';
                }
                field("FA Class Code"; Rec."FA Class Code")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the class that the fixed asset belongs to.';
                }
                field("FA Subclass Code"; Rec."FA Subclass Code")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the subclass of the class that the fixed asset belongs to.';
                }
                field(Equipment; Rec.Equipment)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Equipment field.';
                }
            }
        }
    }
}
