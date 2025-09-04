pageextension 50413 "Inventory Setup" extends "Inventory Setup"
{
    layout
    {
        addafter("Average Cost Period")
        {
            field("Activate QC"; "Activate QC") { ApplicationArea = all; }
        }
        addafter("Transfer Order Nos.")
        {

            field("Transfer Bin Nos."; Rec."Transfer Bin Nos.")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the value of the Transfer Bin Nos. field.', Comment = '%';
            }
            field("Posted Trans. Bin No."; Rec."Posted Trans. Bin No.")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the value of the Posted Trans. Bin No. field.', Comment = '%';
            }
        }

        //TMY / AYAN / 251024 / Bug377 - Add Anather Tab below called Transfer To Bin  and create Batch for transfer to bin.
        addafter(Numbering)
        {
            group("Trans. To Bin")
            {

                field("Trans. To Bin Template Name"; Rec."Trans. To Bin Template Name")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Trans. To Bin Template Name field.', Comment = '%';
                }
                field("Trans. To Bin Batch Name"; Rec."Trans. To Bin Batch Name")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Trans. To Bin Batch Name field.', Comment = '%';
                }
            }
            group("Manual Phy. Inv.")
            {

                field("Manual Phy Inv Template Name"; Rec."Manual Phy Inv Template Name")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Manual Phy Inv Template Name field.', Comment = '%';
                }
                field("Manual Phy Inv Batch Name"; Rec."Manual Phy Inv Batch Name")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Manual Phy Inv Batch Name field.', Comment = '%';
                }
            }
        }
    }

}