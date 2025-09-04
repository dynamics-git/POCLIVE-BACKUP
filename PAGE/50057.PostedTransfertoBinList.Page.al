page 50057 "Posted Transfer to Bin List"
{
    ApplicationArea = All;
    Caption = 'Posted Transfer to Bin List';
    PageType = List;
    SourceTable = "Posted Transfer To Bin Header";
    UsageCategory = Lists;
    CardPageId = "Posted Transfer to Bin Card";
    ModifyAllowed = false;
    InsertAllowed = false;


    layout
    {
        area(Content)
        {
            repeater(General)
            {
                field("No."; Rec."No.")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the No. field.', Comment = '%';
                }
                field("External Document No."; Rec."Source Document No.")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the External Document No. field.', Comment = '%';
                }
                field("Transfer-from Code"; Rec."Transfer-from Code")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Transfer-from Code field.', Comment = '%';
                }
                field("Posting Date"; Rec."Posting Date")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Posting Date field.', Comment = '%';
                }

                field(Status; Rec.Status)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Status field.', Comment = '%';
                }
                // TMY /ADARSH / 19-2-25 / Field Required by client 
                field("External Doc. No."; "External Doc. No.") { ApplicationArea = all; Visible = true; }
                // TMY /ADARSH / 19-2-25 / Field Required by client 
            }
        }
    }
}
