pageextension 60202 "Gen Led Setup" extends "General Ledger Setup"
{
    layout
    {
        addafter("Background Posting")
        {
            group("Residue Posting")
            {
                field("Residue Template Name"; Rec."Residue Template Name")
                {
                    ApplicationArea = all;
                }
                field("Residue Batch Name"; Rec."Residue Batch Name")
                {
                    ApplicationArea = all;
                }
            }
        }
    }
}
