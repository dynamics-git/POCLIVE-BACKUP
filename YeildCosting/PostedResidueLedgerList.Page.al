// Tecsa-VK 07092024
page 50080 "Posted Residue Ledger List"
{
    PageType = List;
    ApplicationArea = All;
    UsageCategory = Lists;
    SourceTable = "Residue Ledger Entry";
    SourceTableView = where(Status = filter(= Posted));
    Editable = false;

    layout
    {
        area(Content)
        {
            repeater(GroupName)
            {

                field("Document No."; Rec."Document No.")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Document No. field.';
                }
                field(Description; Rec.Description)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Description field.';
                }
                field("Item No."; Rec."Item No.")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Item No. field.';
                }
                field("Posting Date"; Rec."Posting Date")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Posting Date field.';
                }
                field("Entry Type"; Rec."Entry Type")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Entry Type field.';
                }
                field("Location Code"; Rec."Location Code")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Location Code field.';
                }
                field(Quantity; Rec."Quantity (Base)")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Quantity field.';
                }
                field("Unit Amount"; Rec."Unit Amount")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Unit Amount field.';
                }
                field("Unit Cost"; Rec."Unit Cost")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Unit Cost field.';
                }
                field(Amount; Rec.Amount)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Amount field.';
                }
                field("Residue Factor"; "Residue Factor")
                {
                    ApplicationArea = all;
                }
                field("Output Quantity"; Rec."Output Quantity")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Output Quantity field.';
                }
                field(Status; Rec.Status)
                { ApplicationArea = All; }
                field("Journal Unposted"; Rec."Journal Unposted")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Journal posted or not';
                }
                field("Gen. Journal Posted"; Rec."Gen. Journal Posted")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Gen. Journal posted or not';
                }
            }
        }
    }
    actions
    {
        area(Processing)
        {
            // action(Post)
            // {
            //     ApplicationArea = All;
            //     Caption = '&Post Residue Journal';
            //     trigger OnAction()
            //     var
            //         MfgSetup: Record "Manufacturing Setup";
            //         ConsumpJnlLine: Record "Item Journal Line";
            //     begin
            //         //  Rec.TestField("Cost Calulated", true);
            //         MfgSetup.Get();
            //         ConsumpJnlLine.Reset;
            //         ConsumpJnlLine.SetRange("Journal Template Name", MfgSetup."Residue Cons. Jnl. Template");
            //         ConsumpJnlLine.SetRange("Journal Batch Name", MfgSetup."Residue Cons. Jnl. Batch");
            //         //  ConsumpJnlLine.SetRange("Document No.", Rec."Document No.");
            //         if ConsumpJnlLine.FindSet() then
            //             CODEUNIT.Run(CODEUNIT::"Item Jnl.-Post", ConsumpJnlLine);
            //     end;
            // }
            action("Show Document")
            {
                ApplicationArea = All;
                Caption = 'Show Document';
                Image = Document;
                Promoted = true;
                PromotedIsBig = true;
                PromotedCategory = Process;
                PromotedOnly = true;
                RunObject = Page "Consumption Journal";
                RunPageMode = View;
                // RunPageLink = doc;
                Visible = false;
            }
        }
    }
}