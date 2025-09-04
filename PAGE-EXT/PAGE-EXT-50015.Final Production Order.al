pageextension 50055 "Final prod order ext" extends "Finished Production Order"
{
    layout
    {
        // Add changes to page layout here
    }

    actions
    {
        // Add changes to page actions here
        addafter("E&ntries")
        {
            action("Selected Call-Off")
            {
                Caption = 'Selected Call-Off';
                Image = List;
                ApplicationArea = All;
                Promoted = true;
                PromotedCategory = Process;
                PromotedIsBig = true;

                trigger OnAction()
                var
                    SCH: Record "SalesCall-offHdr_POC-Log_Shp";
                begin
                    SCH.Reset();
                    SCH.SetRange("Prod. Order No.", Rec."No.");
                    if SCH.FindSet() then
                        Page.RunModal(50035, SCH)
                end;
            }
            action("Batch Qty")
            {
                Caption = 'Batch Qty';
                Image = Comment;
                ApplicationArea = All;
                Promoted = true;
                PromotedCategory = Process;
                PromotedIsBig = true;
                RunObject = page "Batch Qty List";
                RunPageLink = "Production Order No." = field("No.");

                // trigger OnAction()
                // var
                //     BatchQty: Record "Batch Qty";
                // begin
                //     // BatchQty.Reset();
                //     // BatchQty.SetRange("Batch No.", rec."Batch No.");
                //     // if BatchQty.FindFirst() then
                //     Page.RunModal(Page::"Batch Qty List", BatchQty);
                // end;


            }

        }
    }

    var
        myInt: Integer;
}