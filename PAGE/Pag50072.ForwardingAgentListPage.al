page 50072 "Forwarding Agent List Page"
{
    ApplicationArea = All;
    Caption = 'Forwarding Agent List Page';
    PageType = List;
    SourceTable = "Forwarding agent";
    UsageCategory = Administration;

    layout
    {
        area(Content)
        {
            repeater(General)
            {
                field("Forwarding Agent"; Rec."Forwarding Agent")
                {
                    ToolTip = 'Specifies the value of the Forwarding Agent field.', Comment = '%';
                }
                field("Port of Loading"; "Port of Loading")
                {
                    ApplicationArea = all;
                }
                field("Weighbrifdge Charges"; "Weighbridge Charges")
                {
                    ApplicationArea = all;
                }
                field("Weighbridge currency Code"; "Weighbridge currency Code")
                {
                    ApplicationArea = all;
                }
                field("VGM Charges"; "VGM Charges")
                {
                    ApplicationArea = all;
                }
                field("VGM Currency Code"; "VGM Currency Code")
                {
                    ApplicationArea = all;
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
