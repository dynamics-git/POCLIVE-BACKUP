page 50090 "Other Charges List Page"
{
    // Caption = 'Add Batch No.';
    PageType = ListPart;
    SourceTable = "Other Charges";
    DeleteAllowed = true;
    AutoSplitKey = true;
    // ModifyAllowed = true;
    MultipleNewLines = true;
    ModifyAllowed = true;

    layout
    {
        area(Content)
        {
            repeater(General)
            {
                field("Other Charges"; "Other Charges")
                {
                    ApplicationArea = all;


                }
                field(Charges; Charges)
                {
                    ApplicationArea = all;

                }
                field("Currency Code"; "Currency Code")
                {
                    ApplicationArea = all;

                }
                field(Calc_Unit; Calc_Unit)
                {
                    ApplicationArea = all;
                }
                field("Call Off ID"; "Call Off ID")
                {
                    ApplicationArea = all;
                }
            }
        }


    }

    actions
    {
        area(Processing)
        {


        }
    }


    var

}
