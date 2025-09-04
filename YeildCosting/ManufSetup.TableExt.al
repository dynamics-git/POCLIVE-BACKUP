tableextension 52011 "Manufacturing Setup Ext" extends "Manufacturing Setup"
{
    fields
    {
        field(50000; "POC Cost Calculation"; Boolean)
        {
            DataClassification = ToBeClassified;
            Caption = 'POC Cost Calculation';
        }
        field(50001; "Residue Cons. Jnl. Template"; Code[20])
        {
            DataClassification = ToBeClassified;
            Caption = 'Residue Cons. Jnl. Template';
            TableRelation = "Item Journal Template";
        }
        field(50002; "Residue Cons. Jnl. Batch"; Code[20])
        {
            DataClassification = ToBeClassified;
            Caption = 'Residue Cons. Jnl. Batch';
            TableRelation = "Item Journal Batch".Name where("Journal Template Name" = field("Residue Cons. Jnl. Template"));
        }
        field(50003; "Prod. BOM Update"; Boolean)
        {
            DataClassification = ToBeClassified;
            Caption = 'Prod. BOM Update';
        }
        // Add changes to table fields here
        field(50005; "Residue Cr. Account"; Code[20])
        {
            DataClassification = ToBeClassified;
            Caption = 'Residue Cr. Account';
            TableRelation = "G/L Account";
        }
        field(50006; "Residue Dr. Account"; Code[20])
        {
            DataClassification = ToBeClassified;
            Caption = 'Residue Dr. Account';
            TableRelation = "G/L Account";
        }
        field(50007; "Prod. Residue Cr. Account"; Code[20])
        {
            DataClassification = ToBeClassified;
            Caption = 'Prod. Residue Cr. Account';
            TableRelation = "G/L Account";
        }
        field(50008; "Prod. Residue Dr. Account"; Code[20])
        {
            DataClassification = ToBeClassified;
            Caption = 'Prod. Residue Dr. Account';
            TableRelation = "G/L Account";
        }
        //TMY / AYAN / 100225 / adding new dummy location for dummy item.
        field(50009; "Dummy Location"; Code[20])
        {
            DataClassification = ToBeClassified;
            Caption = 'Dummy Location';
            TableRelation = Location;
        }
        //TMY / VK / 130325 / adding new field for Reporting.
        field(50010; "Manufacturing Account"; Text[250])
        {
            DataClassification = ToBeClassified;
        }
        //TMY / AYAN / 240325 / for residue deletion
        field(50011; "Enable Residue Delete"; Boolean)
        {
            DataClassification = ToBeClassified;
            InitValue = true;
        }

        //TMY / AYAN / 270525 / for single call off per prod
        field(50012; "Single Call-off/Prod"; Boolean)
        {
            DataClassification = ToBeClassified;

        }

    }

    var
        myInt: Integer;
}