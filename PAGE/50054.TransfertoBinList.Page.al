page 50054 "Transfer to Bin List"
{
    ApplicationArea = All;
    Caption = 'Transfer to Bin List';
    PageType = List;
    SourceTable = "Transfer To Bin Header";
    UsageCategory = Lists;
    CardPageId = "Transfer to Bin Header";


    layout
    {
        area(Content)
        {
            repeater(General)
            {
                field("No."; Rec."No.")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the No. field.', Comment = '%';
                }
                field("Transfer-from Code"; Rec."Transfer-from Code")
                {
                    ApplicationArea = All;
                    Caption = 'Location';
                    ToolTip = 'Specifies the value of the Transfer-from Code field.', Comment = '%';
                }

                field("Shipment Date"; Rec."Shipment Date")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Shipment Date field.', Comment = '%';
                }
                field(Status; Rec.Status)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Status field.', Comment = '%';
                }
                field(Closed; Closed)
                {
                    ApplicationArea = all;
                    Visible = true;
                }
                // TMY /ADARSH / 19-2-25 / Field Required by client 
                field("External Doc. No."; "External Doc. No.") { ApplicationArea = all; Visible = true; }
                // TMY /ADARSH / 19-2-25 / Field Required by client 


            }
        }
    }

    //TMY / AYAN / This code need debuging. It's for deleting released doc with all line processed
    // trigger OnAfterGetRecord() 
    // begin
    //     if Rec.FindSet() then
    //         checkForArchive();
    // end;

    // local procedure checkForArchive()
    // var
    //     transBinLine: Record "Transfer To Bin Line";
    //     transBin: Record "Transfer To Bin Header";
    //     postedTrnasBin: Record "Posted Transfer to bin header";
    //     allLinePosted: Boolean;
    //     TrnBinJnlMgmt: Codeunit "Transfer To Bin Jnl Mgmt";
    // begin
    //     allLinePosted := true;
    //     transBin.Reset();
    //     transBin.SetRange(Status, transBin.Status::Released);
    //     if transBin.FindSet() then begin
    //         allLinePosted := true;
    //         transBinLine.Reset();
    //         transBinLine.SetRange("Document No.", transBin."No.");
    //         transBinLine.SetRange("Transfer-from Code", transBin."Transfer-from Code");
    //         If transBinLine.FindSet() then begin
    //             repeat
    //                 IF (transBinLine."Qty. to Ship" <> 0) and (transBinLine.Quantity <> transBinLine."Qty. Shipped") then
    //                     allLinePosted := false;
    //             until transBinLine.Next() = 0;
    //         end;
    //         if allLinePosted then begin
    //             postedTrnasBin.Reset();
    //             postedTrnasBin.SetRange("Source Document No.", transBin."No.");
    //             postedTrnasBin.SetRange("Transfer-from Code", transBin."Transfer-from Code");
    //             if Not postedTrnasBin.FindFirst() then begin
    //                 TrnBinJnlMgmt.ArchiveTransferToBinDocument(transBin, transBinLine);
    //             end;
    //             transBinLine.Reset();
    //             transBinLine.SetRange("Document No.", transBin."No.");
    //             transBinLine.SetRange("Transfer-from Code", transBin."Transfer-from Code");
    //             If transBinLine.FindSet() then
    //                 transBinLine.DeleteAll();
    //             transBin.Delete();

    //         end;

    //     end;

    // end;
}
