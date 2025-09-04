report 60121 "Update Changes"
{
    UsageCategory = ReportsAndAnalysis;
    ApplicationArea = All;
    // DefaultRenderingLayout = LayoutName;
    ProcessingOnly = true;

    dataset
    {
        dataitem("Sales Header"; "Sales Header")
        {

            trigger OnAfterGetRecord()
            var
                MarkingLine: Record "POC Marking Line";
                MarkingLineForDelete: Record "POC Marking Line";
                MarkingLinePOCSales: Record "Marking Line_POC-Sales";
                NextLineNo: Integer;
                OtherComment: Record "POC Other Comments Table";
                OtherComment2: Record "POC Other Comments Table";

                OtherCommentForDelete: Record "POC Other Comments Table";
                // OtherCommentPOCSales: Record "Marking Line_POC-Sales";
                OtherCommentPOCSales: Record "Other Comment Line_POC-Sales ";

                NextLineNo2: Integer;
            begin
                if "Sales Order Marking" = true then begin
                    NextLineNo := 1000;
                    MarkingLineForDelete.Reset();
                    MarkingLineForDelete.SetRange("No.", "No.");
                    // Perform deletion
                    MarkingLineForDelete.DeleteAll(true);
                    Commit();
                    MarkingLine.Reset();
                    MarkingLine.SetRange("Document Type", "Document Type");
                    MarkingLine.SetRange("No.", "No.");
                    if MarkingLine.FindLast() then
                        NextLineNo := MarkingLine."Line No." + 1000
                    else
                        NextLineNo := 1000;

                    MarkingLinePOCSales.Reset();
                    MarkingLinePOCSales.SetRange("Marking No.", "Marking No.");
                    if MarkingLinePOCSales.FindSet() then
                        repeat
                            MarkingLine.Init();
                            MarkingLine."Document Type" := "Document Type";
                            MarkingLine."No." := "No.";
                            MarkingLine."Line No." := NextLineNo;
                            MarkingLine."Marking No." := "Marking No.";
                            MarkingLine.Detail := MarkingLinePOCSales."Detail";
                            MarkingLine.Value := MarkingLinePOCSales."Detail Value";
                            MarkingLine."User ID" := UserId;
                            MarkingLine.Insert();
                            NextLineNo := NextLineNo + 1000;
                        until MarkingLinePOCSales.Next() = 0;

                    if "Sales Order" = true then begin
                        NextLineNo2 := 1000;
                        OtherCommentForDelete.Reset();
                        OtherCommentForDelete.SetRange("No.", "No.");
                        OtherCommentForDelete.DeleteAll(true);
                        Commit();
                        OtherComment.Reset();
                        OtherComment.SetRange("Document Type", "Document Type");
                        OtherComment.SetRange("No.", "No.");
                        if OtherComment.FindLast() then
                            NextLineNo2 := OtherComment."Line No" + 1000
                        else
                            NextLineNo2 := 1000;

                        OtherCommentPOCSales.Reset();
                        OtherCommentPOCSales.SetRange("Other Comment No", "Other Comments No");
                        if OtherCommentPOCSales.FindSet() then
                            repeat
                                OtherComment.Init();
                                OtherComment."Document Type" := "Document Type";
                                OtherComment."No." := "No.";
                                OtherComment."Line No" := NextLineNo2;
                                OtherComment."Other Comment No" := "Other Comments No";
                                OtherComment.Detail := OtherCommentPOCSales.Detail;
                                OtherComment."Detail Value" := OtherCommentPOCSales."Detail Value";
                                OtherComment."User ID" := UserId;
                                OtherComment.Insert();
                                NextLineNo2 := NextLineNo2 + 1000;
                            until OtherCommentPOCSales.Next() = 0;

                    end;
                end;
            end;

        }
        dataitem("SalesCall-offHdr_POC-Log_Shp"; "SalesCall-offHdr_POC-Log_Shp")
        {
            trigger OnAfterGetRecord()
            var
                MarkingLine: Record "POC Marking Line";
                MarkingLineForDelete: Record "POC Marking Line";
                MarkingLinePOCSales: Record "Marking Line_POC-Sales";
                NextLineNo: Integer;

            begin
                if ("Sales Order No." = '') and ("Call Off" = true) then begin
                    NextLineNo := 1000;
                    MarkingLineForDelete.Reset();
                    MarkingLineForDelete.SetRange("No.", "Sales Order No.");
                    // Perform deletion
                    MarkingLineForDelete.DeleteAll(true);
                    Commit();
                    MarkingLine.Reset();
                    // MarkingLine.SetRange("Document Type", "Document Type");
                    MarkingLine.SetRange("No.", "Sales Order No.");
                    if MarkingLine.FindLast() then
                        NextLineNo := MarkingLine."Line No." + 1000
                    else
                        NextLineNo := 1000;

                    MarkingLinePOCSales.Reset();
                    MarkingLinePOCSales.SetRange("Marking No.", "Marking No.");
                    if MarkingLinePOCSales.FindSet() then
                        repeat
                            MarkingLine.Init();
                            MarkingLine."Document Type" := MarkingLine."Document Type"::Order;
                            MarkingLine."No." := "Sales Order No.";
                            MarkingLine."Line No." := NextLineNo;
                            MarkingLine."Marking No." := "Marking No.";
                            MarkingLine.Detail := MarkingLinePOCSales."Detail";
                            MarkingLine.Value := MarkingLinePOCSales."Detail Value";
                            MarkingLine."User ID" := UserId;
                            MarkingLine.Insert();
                            NextLineNo := NextLineNo + 1000;
                        until MarkingLinePOCSales.Next() = 0;
                end;

            end;
        }
        dataitem("Inspection Datasheet Header"; "Inspection Datasheet Header")
        {
            trigger OnAfterGetRecord()
            var
                MarkingLine: Record "POC Marking Line";
                MarkingLineForDelete: Record "POC Marking Line";
                MarkingLinePOCSales: Record "Marking Line_POC-Sales";
                NextLineNo: Integer;
            begin
                if Inspection = true then begin
                    NextLineNo := 1000;
                    MarkingLineForDelete.Reset();
                    MarkingLineForDelete.SetRange("No.", "Sales Order No.");
                    // Perform deletion
                    MarkingLineForDelete.DeleteAll(true);
                    Commit();
                    MarkingLine.Reset();
                    // MarkingLine.SetRange("Document Type", "Document Type");
                    MarkingLine.SetRange("No.", "Sales Order No.");
                    if MarkingLine.FindLast() then
                        NextLineNo := MarkingLine."Line No." + 1000
                    else
                        NextLineNo := 1000;

                    MarkingLinePOCSales.Reset();
                    MarkingLinePOCSales.SetRange("Marking No.", "Marking No.");
                    if MarkingLinePOCSales.FindSet() then
                        repeat
                            MarkingLine.Init();
                            MarkingLine."Document Type" := MarkingLine."Document Type"::Order;
                            MarkingLine."No." := "Sales Order No.";
                            MarkingLine."Line No." := NextLineNo;
                            MarkingLine."Marking No." := "Marking No.";
                            MarkingLine.Detail := MarkingLinePOCSales."Detail";
                            MarkingLine.Value := MarkingLinePOCSales."Detail Value";
                            MarkingLine."User ID" := UserId;
                            MarkingLine.Insert();
                            NextLineNo := NextLineNo + 1000;
                        until MarkingLinePOCSales.Next() = 0;

                end;
            end;

        }
        dataitem("Purchase Header"; "Purchase Header")
        {
            RequestFilterFields = "No.";
            DataItemTableView = sorting() where("Document Type" = filter('Order'));

            trigger OnAfterGetRecord()
            var
                InteractionExist: Boolean;
            begin
                if "Purchsae Order Archive" = true then begin
                    ArchiveManagement.StorePurchDocument("Purchase Header", interactionExist);
                end;
            end;
        }
        dataitem("Item Ledger Entry"; "Item Ledger Entry")

        {
            trigger OnAfterGetRecord()
            var
                ILE: Record "Item Ledger Entry";
                Item: Record Item;
            begin
                if "Update to ILE" = true then begin
                    if Item.Get("Item Ledger Entry"."Item No.") then begin
                        "Item Ledger Entry"."Packed Item" := Item."PACKED ITEM";
                        "Item Ledger Entry"."Business Area" := Item."BUSINESS AREA";
                        "Item Ledger Entry"."Item Category" := Item."Item Category Code";
                        "Item Ledger Entry".Modify();
                    end;
                end;
            end;
        }
        dataitem("Sales Header 2"; "Sales Header")
        {
            DataItemTableView = sorting() where("Document Type" = filter('Order'));
            RequestFilterFields = "No.";
            trigger OnAfterGetRecord()
            var
                salesHeader: Record "Sales Header";
            begin
                if "Update Req Del Sales ord" = true then begin
                    salesHeader.Reset();
                    salesHeader.SetRange(salesHeader."No.", "No.");
                    if salesHeader.FindFirst() then begin
                        salesHeader."Requested Delivery Date Custom" := "Requested Delivery Date";
                        salesHeader.Modify();
                    end;
                end;
            end;
        }
        dataitem("Sales Shipment Header"; "Sales Shipment Header")
        {
            DataItemTableView = sorting() where("Requested Delivery Date Custom" = filter(= 0D));
            RequestFilterFields = "No.";
            trigger OnAfterGetRecord()
            var
                SalesLine: Record "Sales Shipment Line";
            begin
                if "Update Req Del Sales Shp" = true then begin
                    SalesLine.Reset();
                    SalesLine.SetRange("Document No.", "No.");
                    if SalesLine.FindFirst() then begin
                        "Requested Delivery Date Custom" := SalesLine."Requested Delivery Date";
                        Modify();
                    end;
                end;
            end;
        }
        dataitem("Posted Inspect DatasheetHeader"; "Posted Inspect DatasheetHeader")
        {
            DataItemTableView = sorting() where("Source Type" = filter('Out Bound' | 'In Bound'), "Prod. Order No." = filter(<> ''));
            trigger OnAfterGetRecord()
            begin
                "Source Type" := "Source Type"::Production;
                Modify();
            end;
        }

    }

    requestpage
    {
        AboutTitle = 'Marking';
        AboutText = 'Insert Marking';
        layout
        {
            area(Content)
            {
                field("Sales Order Marking"; "Sales Order Marking")
                {
                    ApplicationArea = all;
                }
                field("Call Off Marking"; "Call Off")
                {
                    ApplicationArea = all;
                }
                field("Inspection Marking"; Inspection)
                {
                    ApplicationArea = all;
                }
                field("Sales Order Other Comments"; "Sales Order")
                {
                    ApplicationArea = all;
                }
                field("Purchsae Order Archive"; "Purchsae Order Archive")
                {
                    ApplicationArea = all;
                }
                field("Update to ILE"; "Update to ILE")
                {
                    ApplicationArea = all;
                }
                field("Update Req Del Sales ord"; "Update Req Del Sales ord")
                {
                    Caption = 'Update Requested Delivery Date Sales Order';
                    ApplicationArea = all;

                }
                field("Update Req Del Sales Shp"; "Update Req Del Sales Shp")
                {
                    Caption = 'Update Requested Delivery Date posted Sales Shipment';
                    ApplicationArea = all;
                }

                field("Change Out Bond"; "Change Out Bond")
                {
                    ApplicationArea = all;
                    Caption = 'Posted Prod IDS Source Type';
                }

            }
        }

        actions
        {
            area(processing)
            {
                action(LayoutName)
                {

                }
            }
        }
    }

    // rendering
    // {
    //     layout(LayoutName)
    //     {
    //         Type = Excel;
    //         LayoutFile = 'mySpreadsheet.xlsx';
    //     }
    // }

    var
        "Change Out Bond": Boolean;
        "Sales Order Marking": Boolean;
        "Update Req Del Sales ord": Boolean;
        "Update Req Del Sales Shp": Boolean;

        "Update to ILE": Boolean;
        ArchiveManagement: Codeunit ArchiveManagement;
        myInt: Integer;

        "Port update": Boolean;
        "Call Off": Boolean;
        "Sales": Boolean;
        Inspection: Boolean;
        "Sales Order": Boolean;
        "Purchsae Order Archive": Boolean;
}