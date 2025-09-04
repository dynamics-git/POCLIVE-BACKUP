pageextension 60000 "Purchases & Payable Setup Ext" extends "Purchases & Payables Setup"
{
    layout
    {
        addafter("Posted Prepmt. Cr. Memo Nos.")
        {
            field("Requisition Nos."; Rec."Requisition Nos.")
            {
                ApplicationArea = All;
            }
        }
        addafter("Requisition Nos.")
        {
            field("Purchase Call-Off Nos."; Rec."Purchase Call-Off Nos.")
            {
                ApplicationArea = All;
            }
            field("Purch. Trip Planner Nos."; Rec."Purch. Trip Planner Nos.")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the value of the Purch. Trip Planner Nos. field.';
            }
        }
    }
}
