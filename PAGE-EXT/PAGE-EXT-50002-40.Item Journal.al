pageextension 50402 "Item Journal" extends "Item Journal"
{
    layout
    {

        addbefore(Quantity)
        {

            field("Total Hours"; Rec."Total Hours")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the value of the Total Hours field.';
            }
            field("Std. Unit Cost"; Rec."Std. Unit Cost")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the value of the Std. Unit Cost field.';
            }
            field("No of Labours"; Rec."No of Labours")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the value of the Total Hours field.';
            }

            field("Cost Calulated"; Rec."Cost Calulated")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the value of the Calculate Cost field.';
                Editable = false;
            }
        }
        addafter("Location Code")
        {
            field("Quality Ledger Entry No."; "Quality Ledger Entry No.") { ApplicationArea = all; }
            field("After Inspection"; "After Inspection") { ApplicationArea = all; }
            field("Inspection Receipt No."; "Inspection Receipt No.") { ApplicationArea = all; }

            // TMY /ADARSH / 19-2-25 / Field Required by client 
            field(Comment; Comment) { ApplicationArea = all; Visible = true; }
            // TMY /ADARSH / 19-2-25 / Field Required by client 
        }

        addafter("Document No.")
        {
            field("Ref Order No."; "Ref Order No.")
            {
                ApplicationArea = all;
            }
        }
    }


    var
        CostMgt: Codeunit "Cost Management";

}