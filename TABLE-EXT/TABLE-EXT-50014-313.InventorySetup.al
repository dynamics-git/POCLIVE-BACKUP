tableextension 50414 MyExtension extends "Inventory Setup"
{
    fields
    {
        field(27003100; "Activate QC"; Boolean)
        {
            DataClassification = CustomerContent;
            Description = 'QC';
        }
        field(27003101; "Transfer Bin Nos."; Code[20])
        {
            DataClassification = CustomerContent;
            Description = 'QC';
            TableRelation = "No. Series";
        }
        field(27003102; "Posted Trans. Bin No."; Code[20])
        {
            DataClassification = CustomerContent;
            Description = 'QC';
            TableRelation = "No. Series";
        }

        //TMY / AYAN / 251024 / Bug377 - Add Anather Tab below called Transfer To Bin  and create Batch for transfer to bin.
        field(27003103; "Trans. To Bin Template Name"; Code[20])
        {
            DataClassification = ToBeClassified;
            TableRelation = "Item Journal Template";
        }
        field(27003104; "Trans. To Bin Batch Name"; Code[20])
        {
            DataClassification = ToBeClassified;
            TableRelation = "Item Journal Batch".Name where("Journal Template Name" = field("Trans. To Bin Template Name"));
        }
        field(27003105; "Manual Phy Inv Template Name"; Code[20])
        {
            DataClassification = ToBeClassified;
            TableRelation = "Item Journal Template";
        }
        field(27003106; "Manual Phy Inv Batch Name"; Code[20])
        {
            DataClassification = ToBeClassified;
            TableRelation = "Item Journal Batch".Name where("Journal Template Name" = field("Manual Phy Inv Template Name"));
        }


    }
}