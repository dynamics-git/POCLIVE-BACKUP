reportextension 50000 "Standard Sales - Invoice Ext" extends "Standard Sales - Invoice"
{
    dataset
    {
        add(Header)
        {
            column(DisplayCustomInfo; DisplayCustomInfo) { }
            column(Custom_Info; "Custom Info") { }



        }

        modify(Header)
        {
            trigger OnAfterAfterGetRecord()
            begin
                // Clear(CustomInfo);
                // if DisplayCustomInfo = true then
                //     CustomInfo := Header."Custom Info"
                // else
                //     CustomInfo := '';
            end;
        }

    }


    requestpage
    {
        layout
        {
            addafter(DisplayAdditionalFeeNote)
            {
                field(DisplayCustomInfo; DisplayCustomInfo)
                {
                    ApplicationArea = Basic, Suite;
                    Caption = 'Show Custom Info';
                    ToolTip = 'Specifies if you want notes about customer info to be shown on the document.';
                }
            }
        }
    }
    var
        DisplayCustomInfo: Boolean;
        CustomInfo: Text[100];
}
