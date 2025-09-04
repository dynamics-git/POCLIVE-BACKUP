page 50066 "Batch Qty List"
{
    PageType = List;
    ApplicationArea = All;
    UsageCategory = Administration;
    SourceTable = "Batch Qty";
    Caption = 'Batch Qty';
    // DelayedInsert = true;
    // LinksAllowed = false;
    // MultipleNewLines = true;

    layout
    {
        area(Content)
        {
            repeater(GroupName)
            {
                field("Batch No."; "Batch No.")
                {
                    ApplicationArea = All;

                }
                field("Batch Quantity"; "Batch Quantity")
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
            action(ActionName)
            {
                ApplicationArea = All;

                trigger OnAction()
                begin

                end;
            }
        }
    }
    trigger OnNewRecord(BelowxRec: Boolean)
    begin
        NewLine();
    end;

    var
        myInt: Integer;
}