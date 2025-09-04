pageextension 50201 "Jobs Setup Doc Ext" extends "Jobs Setup"
{
    layout
    {
        addafter("Job WIP Nos.")
        {
            field("Job Plan Nos."; Rec."Job Plan Nos.")
            {
                ApplicationArea = All;
                Caption = 'Job Plan Nos.';
            }
        }
    }
}
