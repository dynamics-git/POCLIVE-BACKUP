report 50113 "Undo Posted Purch. Recept Line"
{
    Caption = 'Undo Posted Purch. Recept Line';
    ProcessingOnly = true;
    dataset
    {
        dataitem(PurchRcptLine; "Purch. Rcpt. Line")
        {
            DataItemTableView = sorting("Line No.") order(ascending);
            trigger OnAfterGetRecord()
            begin
                PurchRcptLine."Reversal Date" := ReversalDate;
                PurchRcptLine.Modify();
            end;
        }
    }
    requestpage
    {
        layout
        {
            area(Content)
            {
                group("Input")
                {
                    field("Reversal Date"; ReversalDate)
                    {
                        ApplicationArea = All;
                        Caption = 'Reversal Date';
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
    }
    trigger OnPreReport()
    var
        myInt: Integer;
    begin
        if ReversalDate = 0D then Error('Please provide a valid date!');
    end;

    var
        ReversalDate: Date;
}
