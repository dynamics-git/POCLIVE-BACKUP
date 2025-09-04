pageextension 52006 "Manufacturing Setup Ext" extends "Manufacturing Setup"
{
    layout
    {
        addafter("Cost Incl. Setup")
        {
            field("Prod. BOM Update"; Rec."Prod. BOM Update")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the value of the Prod. BOM Update field.';
            }
            field("POC Cost Calculation"; Rec."POC Cost Calculation")
            {
                ApplicationArea = All;
            }
            field("Residue Cons. Jnl. Template"; Rec."Residue Cons. Jnl. Template")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the value of the Residue Cons. Jnl. Template field.';
            }
            field("Residue Cons. Jnl. Batch"; Rec."Residue Cons. Jnl. Batch")
            {
                ApplicationArea = All;

                ToolTip = 'Specifies the value of the Residue Cons. Jnl. Batch field.';
            }
            field("Residue Dr. Account"; Rec."Residue Dr. Account")
            {
                ApplicationArea = All;
            }
            field("Residue Cr. Account"; Rec."Residue Cr. Account")
            {
                ApplicationArea = All;
            }
            field("Prod. Residue Dr. Account"; Rec."Residue Dr. Account")
            {
                ApplicationArea = All;
            }
            field("Prod. Residue Cr. Account"; Rec."Residue Cr. Account")
            {
                ApplicationArea = All;
            }
            //TMY / AYAN / 100225 / adding new dummy location for dummy item.
            field("Dummy Location"; Rec."Dummy Location")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the value of the Dummy Location field.', Comment = '%';
            }
            //TMY / VK / 130325 / adding new field for Reporting.
            field("Manufacturing Account"; "Manufacturing Account")
            {
                ApplicationArea = all;
            }

            //TMY / AYAN / 240325 / for residue deletion
            field("Residue Deletion"; Rec."Enable Residue Delete")
            {
                ApplicationArea = All;

            }
            //TMY / AYAN / 270525 / for single call off per prod
            field("Single Call-off/Prod"; Rec."Single Call-off/Prod")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the value of the Single Call-off/Prod field.', Comment = '%';
            }

        }
        // Add changes to page layout here
    }

    actions
    {
        // Add changes to page actions here
    }

    var
        myInt: Integer;
}