pageextension 50700 "BlanketPurchaseOrder_POC-Purch" extends "Blanket Purchase Order"
{
    layout
    {
        addafter(General)
        {
            group("POC-Purchase")
            {
                field(Packing; Rec."Packing Types")
                {
                    ApplicationArea = all;
                }
                field(Incoterm; Rec.Incoterm)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Incoterm field.';
                }
                field("Your Contract No"; Rec."Your Contract No")
                {
                    ApplicationArea = all;
                }
                field("Broker Contract No"; Rec."Broker Contract No")
                {
                    ApplicationArea = all;
                }
                field("Other Comments No"; Rec."Other Comments No")
                {
                    ApplicationArea = All;

                    trigger OnLookup(var Text: Text): Boolean
                    var
                        OtherComments: Record "Other Comment Header_POC-Purch";
                    begin
                        //OtherComments.Reset();
                        //if OtherComments.FindFirst() then begin
                        if Page.RunModal(Page::"Other Comment List_POC-Purch", OtherComments) = Action::LookupOK then Rec."Other Comments No" := OtherComments."Other Comment No" //end;
                    end;
                }
                field("Marking No."; Rec."Marking No.")
                {
                    ApplicationArea = All;

                    trigger OnLookup(var Text: Text): Boolean
                    var
                        Marking: Record "Marking Header_POC-Purchase";
                    begin
                        //Marking.Reset();
                        //if Marking.FindFirst() then begin
                        if Page.RunModal(Page::"Marking List_POC-Purchase", Marking) = Action::LookupOK then Rec."Marking No." := Marking."Marking No." //end;
                    end;
                }
                field("Vendor PO Date"; Rec."Vendor PO Date")
                {
                    ApplicationArea = All;
                }
                field("Equipment Type"; Rec."Equipment Type")
                {
                    ApplicationArea = All;
                }
            }
        }
    }
    actions
    {
        addafter(MakeOrder)
        {
            action(OtherComments)
            {
                Caption = 'Other Comments';
                ApplicationArea = all;
                Promoted = true;
                PromotedCategory = Process;
                PromotedIsBig = true;
                Image = ViewComments;

                trigger OnAction()
                var
                    OtherCommentDocument: Page "Other Comments_POC-Purch";
                    OtherCommentRecord: Record "Other Comment Header_POC-Purch";
                begin
                    if OtherCommentRecord.Get(Rec."Other Comments No") then begin
                        OtherCommentDocument.SetRecord(OtherCommentRecord);
                        OtherCommentDocument.Run;
                    end
                    else
                        Message('No other comment for this purchase order.');
                end;
            }
            action(Marking)
            {
                Caption = 'Marking';
                ApplicationArea = all;
                Promoted = true;
                PromotedCategory = Process;
                PromotedIsBig = true;
                Image = Document;

                trigger OnAction()
                var
                    MarkingDocument: Page "Markings_POC-Purchase";
                    MarkingRecord: Record "Other Comment Header_POC-Purch";
                begin
                    if MarkingRecord.Get(Rec."Marking No.") then begin
                        MarkingDocument.SetRecord(MarkingRecord);
                        MarkingDocument.Run;
                    end
                    else
                        Message('No marking for this purchase order.');
                end;
            }
        }
    }
}
