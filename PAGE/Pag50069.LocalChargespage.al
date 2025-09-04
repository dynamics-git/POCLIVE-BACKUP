page 50069 "Local Charges page"
{
    ApplicationArea = All;
    Caption = 'Local Charges page';
    PageType = List;
    SourceTable = "Local Charges";
    MultipleNewLines = true;
    UsageCategory = Administration;

    layout
    {
        area(Content)
        {
            repeater(General)
            {
                field(Agent; Rec.Agent)
                {
                    ToolTip = 'Specifies the value of the Agent field.', Comment = '%';
                    ApplicationArea = All;

                }
                field(Carier; Rec.Carier)
                {
                    ToolTip = 'Specifies the value of the Carier field.', Comment = '%';
                    ApplicationArea = All;

                }
                field("Port of Loading"; Rec."Port of Loading")
                {
                    ToolTip = 'Specifies the value of the Port of Loading field.', Comment = '%';
                    ApplicationArea = All;

                }
                field("Vehicle/Equipment Type"; Rec."Vehicle/Equipment Type")
                {
                    ToolTip = 'Specifies the value of the Vehicle/Equipment Type field.', Comment = '%';
                    ApplicationArea = All;

                }
                field("DG(Yes/No)"; Rec."DG(Yes/No)")
                {
                    ToolTip = 'Specifies the value of the DG(Yes/No) field.', Comment = '%';
                    ApplicationArea = All;

                }
                field(THC; Rec.THC)
                {
                    ToolTip = 'Specifies the value of the THC field.', Comment = '%';
                    ApplicationArea = All;

                }
                field("THC Currency Code"; "THC Currency Code")
                {
                    ApplicationArea = all;
                }

                field(DOX; Rec.DOX)
                {
                    ToolTip = 'Specifies the value of the DOX field.', Comment = '%';
                    ApplicationArea = All;

                }
                field("DOX Currency Code"; "DOX Currency Code")
                {
                    ApplicationArea = all;
                }

                field(Seal; Rec.Seal)
                {
                    ToolTip = 'Specifies the value of the Seal field.', Comment = '%';
                    ApplicationArea = All;

                }
                field("SEAL Currency Code"; "SEAL Currency Code")
                {
                    ApplicationArea = all;
                }
                field("Telex Charges"; "Telex Charges")
                {
                    ApplicationArea = all;
                }
                field("Telex Currency Code"; "Telex Currency Code")
                {
                    ApplicationArea = all;
                }
            }
        }
    }
}
