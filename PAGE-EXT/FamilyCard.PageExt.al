pageextension 50104 "Family Card Ext" extends Family
{
    layout
    {
        addlast(General)
        {
            field("Residue Factor"; Rec."Residue Factor")
            {
                ApplicationArea = All;
            }
            field("POC Prod. Journal"; Rec."POC Prod. Journal")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the value of the POC Prod. Journal field.', Comment = '%';

            }
            field("POC Reporting UOM"; Rec."POC Reporting UOM")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the value of the POC Reporting UOM field.', Comment = '%';

            }
        }
        addafter("Search Name")
        {
            field("Structure Code"; rec."Structure Code")
            {
                ApplicationArea = All;
            }
            field("Coll-Off Number"; Rec."Coll-Off Number")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the value of the Coll-Off Number field.';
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