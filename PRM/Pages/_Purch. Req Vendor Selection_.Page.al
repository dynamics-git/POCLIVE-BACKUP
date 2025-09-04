page 60003 "Purch. Req Vendor Selection"
{
    Caption = 'Purch. Req Vendor Selection';
    PageType = ListPart;
    SourceTable = "Purch. Req Vendor Selection";
    // AutoSplitKey = true;
    // SourceTableView = sorting("PR No.", "No.", "Line No.");
    SourceTableView = sorting("No.") order(ascending);

    layout
    {
        area(content)
        {
            repeater(General)
            {
                field("PR No."; Rec."PR No.")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the PR No. field.';
                }
                field("Type"; Rec."Type")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Type field.';
                }
                field("No."; Rec."No.")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the No. field.';

                    //TMY/Samia//241123//POC Bug Tracking-v1.0
                    trigger OnLookup(var Text: Text): Boolean
                    var
                        Item: Record Item;
                        PurchaseReqLine: Record "Purchase Requisition Line";
                        ItemNo: Text[2000];
                        PrevItemNo: Code[20];
                    begin
                        Clear(ItemNo);
                        PurchaseReqLine.Reset();
                        PurchaseReqLine.SetRange("Document No.", Rec."PR No.");
                        if PurchaseReqLine.FindSet() then
                            repeat
                                if ItemNo = '' then
                                    ItemNo := PurchaseReqLine."No."
                                else
                                    if PurchaseReqLine."No." <> PrevItemNo then
                                        ItemNo := ItemNo + '|' + PurchaseReqLine."No.";
                            until PurchaseReqLine.Next() = 0;
                        PrevItemNo := PurchaseReqLine."No.";

                        Item.Reset();
                        Item.SetFilter("No.", ItemNo);
                        if Item.FindFirst() then begin
                            if Page.RunModal(Page::"Item List", Item) = Action::LookupOK then
                                Rec."No." := Item."No."
                        end
                        else
                            Message('No item is selected in Purchase Requisition Lines.');
                    end;
                }
                // field("Line No."; Rec."Line No.")
                // {
                //     ApplicationArea = All;
                //     ToolTip = 'Specifies the value of the Line No. field.';
                //     Visible = false;
                // }
                field("Vendor No."; Rec."Vendor No.")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Vendor No. field.';
                }
                field("Vendor Name"; Rec."Vendor Name")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Vendor Name field.';
                }
                // field("Convert Quote"; Rec."Convert Quote")
                // {
                //     ApplicationArea = All;
                //     ToolTip = 'Specifies the lines to be chosen to convert to Quote.';
                // }
            }
        }
    }
    // actions
    // {
    //     area(Processing)
    //     {
    //         action("Make Quote")
    //         {
    //             ApplicationArea = Suite;
    //             Caption = 'Make Quote';
    //             Image = Document;

    //             trigger OnAction()
    //             var
    //                 PRtoPQ: Codeunit "Requisition to Quote";
    //             begin
    //                 PRtoPQ.ConvertRequisitionToQuote(Rec);
    //             end;
    //         }
    //     }
    // }
}
