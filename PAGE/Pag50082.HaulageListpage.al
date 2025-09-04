page 50082 "Haulage List page"
{
    ApplicationArea = All;
    Caption = 'Haulage List page';
    PageType = List;
    SourceTable = "Haulage table";
    UsageCategory = Administration;

    layout
    {
        area(Content)
        {
            repeater(General)
            {
                field("Port of Loading"; Rec."Port of Loading")
                {
                    ToolTip = 'Specifies the value of the Port of Loading field.', Comment = '%';
                }
                field("Equipment Type"; "Equipment Type")
                {
                    ApplicationArea = all;
                }
                field(Haulage; rec.Haulage)
                {
                    ApplicationArea = all;
                }

                field("Depot "; Rec."Depot ")
                {
                    ToolTip = 'Specifies the value of the Depot field.', Comment = '%';

                }
                field("Currency Code"; Rec."Currency Code")
                {
                    ToolTip = 'Specifies the value of the Currency Code field.', Comment = '%';
                }
                field(Charges; Rec.Charges)
                {
                    ToolTip = 'Specifies the value of the Charges field.', Comment = '%';
                }
            }
        }
    }
}
