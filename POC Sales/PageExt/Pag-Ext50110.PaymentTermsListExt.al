pageextension 50110 "Payment Terms List Ext" extends "Payment Terms"
{
    layout
    {
        addafter("Discount Date Calculation")
        {

            field("LC Received"; Rec."LC Received")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the value of the LC Received field.', Comment = '%';
            }
        }
    }
}
