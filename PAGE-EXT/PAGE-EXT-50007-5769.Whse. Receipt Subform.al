pageextension 50407 "Whse. Receipt Subform" extends "Whse. Receipt Subform"
{
    layout
    {
        addafter("Location Code")
        {
            field("Quantity Accepted"; "Quantity Accepted") { ApplicationArea = all; Visible = false; }
            field("Quantity Rework"; "Quantity Rework") { ApplicationArea = all; Visible = false; }
            field("Quantity Rejected"; "Quantity Rejected") { ApplicationArea = all; Visible = false; }
            field("Qty. Sending to Quality"; "Qty. Sending to Quality") { ApplicationArea = all; Visible = false; }
            field("Qty. Sent to Quality"; "Qty. Sent to Quality") { ApplicationArea = all; Visible = false; }
            field("WB Ticket No."; "WB Ticket No.") { ApplicationArea = all; }
            field("Vehicle/Equipment No."; "Vehicle/Equipment No.") { ApplicationArea = all; }
        }
    }

    actions
    {
        addafter("&Line")
        {
            action("WB Integration Page")

            {
                ApplicationArea = all;
                RunObject = page "Wb Integration Page";
                RunPageLink = "DocumentNo." = FIELD("Source No."), "Line No." = field("Source Line No.");

            }
            action("Show &Whse. Document")
            {
                ApplicationArea = Warehouse;
                Caption = 'Show &Whse. Document';
                Image = ViewOrder;
                ShortCutKey = 'Shift+F7';
                ToolTip = 'View the related warehouse document.';

                trigger OnAction()
                var
                    WhseRcptHeader: Record "Warehouse Receipt Header";
                begin
                    WhseRcptHeader.Reset();
                    WhseRcptHeader.SetRange("No.", rec."No.");
                    if WhseRcptHeader.FindFirst() then
                        // WhseRcptHeader.Get(Rec."No.");
                        PAGE.RunModal(PAGE::"Warehouse Receipt", WhseRcptHeader);
                end;
            }
            action("Detailed Description")
            {
                ApplicationArea = all;
                Caption = 'Show Detailed Description';
                Image = ShowList;

                trigger OnAction()
                var
                    Item: Record Item;
                begin
                    Item.Reset();
                    Item.SetRange("No.", rec."Item No.");
                    if Item.FindFirst() then begin
                        Dialog.Message(Item."Detailed Description");
                    end;
                end;
            }

        }

    }
    trigger OnAfterGetCurrRecord()
    var
        Location: Record Location;
        WhsRecpt: Record "Warehouse Receipt Line";
        WhsRecpt2: Record "Warehouse Receipt Line";

    begin
        WhsRecpt.Reset();
        WhsRecpt.SetRange("No.", rec."No.");
        WhsRecpt.SetRange("Source Document", rec."Source Document");
        if WhsRecpt.FindFirst() then
            if WhsRecpt."Source Document" = WhsRecpt."Source Document"::"Purchase Order" then begin
                // Location.Reset();
                // Location.SetRange(code, WhsRecpt."Location Code");
                // if Location.FindFirst() then
                //     repeat
                //         if Location."shelf = Bin" = true then
                //             if WhsRecpt."Shelf No." <> '' then
                //             WhsRecpt."Bin Code" := WhsRecpt."Shelf No.";
                //     until WhsRecpt.Next() = 0;
                // WhsRecpt2.Reset();
                // WhsRecpt2.SetRange("No.", rec."No.");
                // WhsRecpt2.SetRange("Source Document", rec."Source Document");
                // WhsRecpt2.SetRange("Line No.", rec."Line No.");

                // if WhsRecpt2.FindFirst() then
                //     Location.Reset();
                // Location.SetRange(Code, WhsRecpt2."Location Code");
                // if Location.FindFirst() then
                //     repeat
                //         if Location."shelf = Bin" = true then
                //             if WhsRecpt2."Shelf No." <> '' then
                //                 rec."Bin Code" := WhsRecpt2."Shelf No.";
                //     until WhsRecpt2.Next() = 0;





            end;
    end;

    trigger OnAfterGetRecord()
    var
        Location: Record Location;
        WhsRecpt: Record "Warehouse Receipt Line";
        WhsRecpt2: Record "Warehouse Receipt Line";
    begin
        //Temp Code Comment 16092024

        // WhsRecpt2.Reset();
        // WhsRecpt2.SetRange("No.", rec."No.");
        // WhsRecpt2.SetRange("Source Document", rec."Source Document");
        // if WhsRecpt2.FindSet() then
        //     repeat
        //         Location.Reset();
        //         Location.SetRange(code, WhsRecpt2."Location Code");
        //         if Location.FindFirst() then begin
        //             if (Location."shelf = Bin" = True) AND (WhsRecpt2."Shelf No." <> '') then
        //                 WhsRecpt2.Validate("Bin Code", WhsRecpt2."Shelf No.");
        //             WhsRecpt2.Modify();
        //         end;
        //     until WhsRecpt2.Next() = 0;
    end;
}
