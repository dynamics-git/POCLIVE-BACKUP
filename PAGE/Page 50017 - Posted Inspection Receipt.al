page 50417 "Posted Inspection Receipt"
{
    // version QC1.00

    //  Software Technologies
    // -----------------------------------------
    // Project : Quality Control Addon
    // QC1.00.00
    // No. Sign          Dev     Date            Description
    // --------------------------------------------------------------------------
    // 01  QC1.00.00     GB   07-20-09  New Page.
    // 02  NAV2013            07Nov12   Deleted the DocDim local varible and commented the code in Dimensions "On Action".
    // 03  PJ                    08Nov12   Added the Code in "OnAction"

    Caption = 'Posted Inspection Receipt';
    DeleteAllowed = false;
    InsertAllowed = false;
    PageType = Document;
    SourceTable = "Inspection Receipt Header";
    SourceTableView = WHERE(Status = FILTER(true));
    //ApplicationArea = All;
    //UsageCategory = Administration;

    layout
    {
        area(content)
        {
            group(General)
            {
                Caption = 'General';
                field("No."; "No.")
                {
                    Editable = false;
                    ApplicationArea = All;
                }
                field("Item No."; "Item No.")
                {
                    Editable = false;
                    ApplicationArea = All;
                }
                field("Item Description"; "Item Description")
                {
                    Editable = false;
                    ApplicationArea = All;
                }
                field("Unit of Measure Code"; "Unit of Measure Code")
                {
                    Editable = false;
                    ApplicationArea = All;
                }
                field(Quantity; Quantity)
                {
                    Editable = false;
                    ApplicationArea = All;
                }
                field("Spec ID"; "Spec ID")
                {
                    Editable = false;
                    ApplicationArea = All;
                }
                field("Base Unit of Measure"; "Base Unit of Measure")
                {
                    Editable = false;
                    ApplicationArea = All;
                }
                field("Quantity(Base)"; "Quantity(Base)")
                {
                    Editable = false;
                    ApplicationArea = All;
                }
                field("Posting Date"; "Posting Date")
                {
                    Editable = false;
                    ApplicationArea = All;
                }
                field("Document Date"; "Document Date")
                {
                    Editable = false;
                    ApplicationArea = All;
                }
                field("Rework Reference No."; "Rework Reference No.")
                {
                    Editable = false;
                    ApplicationArea = All;
                }
                field("Rework Inspect DS Created"; "Rework Inspect DS Created")
                {
                    Editable = false;
                    ApplicationArea = All;
                }
                field("Source Type"; "Source Type")
                {
                    Editable = false;
                    ApplicationArea = All;
                }
                field(Status; Status)
                {
                    Editable = false;
                    ApplicationArea = All;
                }
                field("Spec Version"; "Spec Version")
                {
                    Editable = false;
                    ApplicationArea = All;
                }
                field("Lot No."; "Lot No.")
                {
                    Editable = false;
                    ApplicationArea = All;
                }
            }
            part(Control1000000032; "Inspection Receipt Subform")
            {
                Editable = false;
                SubPageLink = "Document No." = FIELD("No."),
                              "Purch Line No." = FIELD("Purch Line No");
                ApplicationArea = All;
            }
            group(Receipt)
            {
                Caption = 'Receipt';
                field("Vendor No."; "Vendor No.")
                {
                    Editable = false;
                    ApplicationArea = All;
                }
                field("Vendor Name"; "Vendor Name")
                {
                    Editable = false;
                    ApplicationArea = All;
                }
                field("Vendor Name 2"; "Vendor Name 2")
                {
                    Editable = false;
                    ApplicationArea = All;
                }
                field(Address; Address)
                {
                    Editable = false;
                    ApplicationArea = All;
                }
                field("Address 2"; "Address 2")
                {
                    Editable = false;
                    ApplicationArea = All;
                }
                field("Contact Person"; "Contact Person")
                {
                    Editable = false;
                    ApplicationArea = All;
                }
                field("Receipt No."; "Receipt No.")
                {
                    Editable = false;
                    ApplicationArea = All;
                }
                field("Order No."; "Order No.")
                {
                    Editable = false;
                    ApplicationArea = All;
                }
                field("Purch Line No"; "Purch Line No")
                {
                    Editable = false;
                    ApplicationArea = All;
                }
                field("External Document No."; "External Document No.")
                {
                    Editable = false;
                    ApplicationArea = All;
                }
                field("Purchase Consignment"; "Purchase Consignment")
                {
                    ApplicationArea = All;
                }
                field("Item Tracking Exists"; "Item Tracking Exists")
                {
                    Editable = false;
                    ApplicationArea = All;
                }
                field("Quality Before Receipt"; "Quality Before Receipt")
                {
                    ApplicationArea = All;
                }
            }
            group(Production)
            {
                Caption = 'Production';
                field("Prod. Order No."; "Prod. Order No.")
                {
                    Editable = false;
                    ApplicationArea = All;
                }
                field("Prod. Order Line"; "Prod. Order Line")
                {
                    Editable = false;
                    ApplicationArea = All;
                }
                field("Routing No."; "Routing No.")
                {
                    Editable = false;
                    ApplicationArea = All;
                }
                field("Routing Reference No."; "Routing Reference No.")
                {
                    Editable = false;
                    ApplicationArea = All;
                }
                field("Operation No."; "Operation No.")
                {
                    Editable = false;
                    ApplicationArea = All;
                }
                field("Operation Description"; "Operation Description")
                {
                    Editable = false;
                    ApplicationArea = All;
                }
                field("Prod. Description"; "Prod. Description")
                {
                    Editable = false;
                    ApplicationArea = All;
                }
                field("Production Batch No."; "Production Batch No.")
                {
                    Editable = false;
                    ApplicationArea = All;
                }
                field("Sub Assembly Code"; "Sub Assembly Code")
                {
                    Editable = false;
                    ApplicationArea = All;
                }
                field("Sub Assembly Description"; "Sub Assembly Description")
                {
                    Editable = false;
                    ApplicationArea = All;
                }
                field("In Process"; "In Process")
                {
                    Editable = false;
                    ApplicationArea = All;
                }
            }
            group(Inspection)
            {
                Caption = 'Inspection';
                field("<Quantity2>"; Quantity)
                {
                    Editable = false;
                    ApplicationArea = All;
                }
                field("Qty. Accepted"; "Qty. Accepted")
                {
                    Editable = false;
                    ApplicationArea = All;

                    trigger OnAssistEdit();
                    begin
                        QualityAcceptanceLevels(QualityType::Accepted);
                    end;
                }
                field("Qty. Accepted Under Deviation"; "Qty. Accepted Under Deviation")
                {
                    Editable = false;
                    ApplicationArea = All;

                    trigger OnAssistEdit();
                    begin
                        QualityAcceptanceLevels(QualityType::"Accepted Under Deviation");
                    end;
                }
                field("Qty. Rework"; "Qty. Rework")
                {
                    Editable = false;
                    ApplicationArea = All;

                    trigger OnAssistEdit();
                    begin
                        QualityAcceptanceLevels(QualityType::Rework);
                    end;
                }
                field("Qty. Rejected"; "Qty. Rejected")
                {
                    Editable = false;
                    ApplicationArea = All;

                    trigger OnAssistEdit();
                    begin
                        QualityAcceptanceLevels(QualityType::Rejected);
                    end;
                }
                field("Qty. Accepted UD Reason"; "Qty. Accepted UD Reason")
                {
                    Editable = false;
                    ApplicationArea = All;
                }
                field("Reason Description"; "Reason Description")
                {
                    Editable = false;
                    ApplicationArea = All;
                }
                field("Nature Of Rejection"; "Nature Of Rejection")
                {
                    Editable = false;
                    ApplicationArea = All;
                }
                field("Location Code"; "Location Code")
                {
                    Editable = false;
                    ApplicationArea = All;
                }
                field("New Location Code"; "New Location Code")
                {
                    Editable = false;
                    ApplicationArea = All;
                }
                field("Rework Completed"; "Rework Completed")
                {
                    Editable = false;
                    ApplicationArea = All;
                }
            }
            group(Returns)
            {
                Caption = 'Returns';
                field("<Qty. Rework2>"; "Qty. Rework")
                {
                    Editable = false;
                    ApplicationArea = All;

                    trigger OnAssistEdit();
                    begin
                        QualityAcceptanceLevels(QualityType::Rework);
                    end;
                }
                field("Qty. to Vendor(Rework)"; "Qty. to Vendor(Rework)")
                {
                    Editable = QtyToVendorReworkEditable;
                    ApplicationArea = All;
                }
                field("Qty. sent to Vendor(Rework)"; "Qty. sent to Vendor(Rework)")
                {
                    Editable = false;
                    ApplicationArea = All;
                }
                field("<Qty. Rejected2>"; "Qty. Rejected")
                {
                    Editable = false;
                    ApplicationArea = All;

                    trigger OnAssistEdit();
                    begin
                        QualityAcceptanceLevels(QualityType::Rejected);
                    end;
                }
                field("Qty. to Vendor(Rejected)"; "Qty. to Vendor(Rejected)")
                {
                    ApplicationArea = All;
                }
                field("Qty. sent to Vendor(Rejected)"; "Qty. sent to Vendor(Rejected)")
                {
                    Editable = false;
                    ApplicationArea = All;
                }
                field("Rework Reference Document No."; "Rework Reference Document No.")
                {
                    MultiLine = true;
                    ApplicationArea = All;

                    trigger OnValidate();
                    begin
                        if DeliveryReceiptEntry.GET("Rework Reference Document No.") then
                            "Qty. to Receive(Rework)" := DeliveryReceiptEntry."Remaining Quantity";
                    end;
                }
                field("Qty. to Receive(Rework)"; "Qty. to Receive(Rework)")
                {
                    ApplicationArea = All;

                    trigger OnValidate();
                    begin
                        TESTFIELD("Rework Reference Document No.");
                        if "Rework Reference Document No." <> 0 then begin
                            if DeliveryReceiptEntry.GET("Rework Reference Document No.") then
                                if "Qty. to Receive(Rework)" > DeliveryReceiptEntry."Remaining Quantity" then
                                    ERROR(Text000);
                        end;
                    end;
                }
                field("Qty. Received(Rework)"; "Qty. Received(Rework)")
                {
                    Editable = false;
                    ApplicationArea = All;
                }
            }
        }
    }

    actions
    {
        area(navigation)
        {
            group("&Receipt")
            {
                Caption = '&Receipt';
                action("<Action1102154000>")
                {
                    Caption = 'List';
                    RunObject = Page "Posted Inspect. Receipt List";
                    RunPageLink = "No." = FIELD("No.");
                    ShortCutKey = 'Shift+Ctrl+L';
                    Visible = false;
                    ApplicationArea = All;
                }
                action("Posted &Inspect. DS Details")
                {
                    Caption = 'Posted &Inspect. DS Details';
                    Image = PostApplication;
                    RunObject = Page "Posted Inspect. DS Details";
                    RunPageLink = "Inspection Receipt No." = FIELD("No.");
                    ApplicationArea = All;
                }
                action("&Rework Receipts")
                {
                    Caption = '&Rework Receipts';
                    Image = PostDocument;
                    RunObject = Page "Inspection Receipt List";
                    RunPageLink = "Rework Reference No." = FIELD("No.");
                    ApplicationArea = All;
                }
                separator("----")
                {
                    Caption = '----';
                }
                action("&Purchase Receipt")
                {
                    Caption = '&Purchase Receipt';
                    Image = Purchase;
                    RunObject = Page "Posted Purchase Receipts";
                    RunPageLink = "No." = FIELD("Receipt No.");
                    ApplicationArea = All;
                }
            }
            group("&Item")
            {
                Caption = '&Item';
                action("Ro&uting")
                {
                    Caption = 'Ro&uting';
                    Image = Route;
                    ApplicationArea = All;

                    trigger OnAction();
                    begin
                        TESTFIELD("Qty. Rework");
                        TESTFIELD("Prod. Order No.");
                        TESTFIELD("Routing Reference No.");
                        TESTFIELD("Routing No.");

                        ProdOrderInspectRtng.SETRANGE(Status, ProdOrderInspectRtng.Status::Released);
                        ProdOrderInspectRtng.SETRANGE("Prod. Order No.", "Prod. Order No.");
                        ProdOrderInspectRtng.SETRANGE("Routing Reference No.", "Routing Reference No.");
                        ProdOrderInspectRtng.SETRANGE("Routing No.", "Routing No.");
                        ProdOrderInspectRtng.SETRANGE("Inspection Receipt No.", "No.");

                        PAGE.RUN(PAGE::"Inspect Prod. Order Routing", ProdOrderInspectRtng);
                    end;
                }
                action(Components)
                {
                    Caption = 'Components';
                    Image = Components;
                    ApplicationArea = All;

                    trigger OnAction();
                    begin
                        TESTFIELD("Qty. Rework");
                        TESTFIELD("Prod. Order No.");
                        TESTFIELD("Routing Reference No.");
                        TESTFIELD("Routing No.");

                        ProdOrderComp.SETRANGE(Status, ProdOrderComp.Status::Released);
                        ProdOrderComp.SETRANGE("Prod. Order No.", "Prod. Order No.");
                        ProdOrderComp.SETRANGE("Prod. Order Line No.", "Prod. Order Line");
                        ProdOrderComp.SETRANGE("Inspection Receipt No.", "No.");

                        PAGE.RUN(PAGE::"Prod. Order Inspect Components", ProdOrderComp);
                    end;
                }
                action("Quality Ledger Entries")
                {
                    Caption = 'Quality Ledger Entries';
                    Image = QualificationOverview;
                    RunObject = Page "Quality Ledger Entries";
                    RunPageLink = "Document No." = FIELD("No.");
                    ShortCutKey = 'Shift+Ctrl+N';
                    ApplicationArea = All;
                }
                action("Delivery/Receipt Entries")
                {
                    Caption = 'Delivery/Receipt Entries';
                    Image = Delivery;
                    RunObject = Page "Delivery/Receipt Entries";
                    RunPageLink = "Document No." = FIELD("No.");
                    ApplicationArea = All;
                }
                separator(Separator1102152008)
                {
                }
                action(Dimensions)
                {
                    Caption = 'Dimensions';
                    Image = Dimensions;
                    ApplicationArea = All;

                    trigger OnAction();
                    begin
                        //NAV2013>>
                        /*DocDim.SETRANGE("Table ID",DATABASE::"Purchase Line");
                        DocDim.SETRANGE("Document No.","Order No.");
                        DocDim.SETRANGE("Line No.","Purch Line No");
                        DocDimensions.SETTABLEVIEW(DocDim);
                        DocDimensions.RUNMODAL;
                        */
                        //NAV2013<<
                        //PJ
                        ShowDocDim;
                        //PJ

                    end;
                }
                action("Item &Tracking Lines")
                {
                    Caption = 'Item &Tracking Lines';
                    Image = ItemTrackingLines;
                    ApplicationArea = All;

                    trigger OnAction();
                    begin
                        if not "Quality Before Receipt" then
                            ShowItemTrackingLines;
                    end;
                }
            }
        }
        area(processing)
        {
            group("F&unctions")
            {
                Caption = 'F&unctions';
                action("Send &To Vendor/Work Shop")
                {
                    Caption = 'Send &To Vendor/Work Shop';
                    Image = SendConfirmation;
                    Promoted = true;
                    PromotedCategory = Process;
                    ApplicationArea = All;

                    trigger OnAction();
                    begin
                        if "Item Tracking Exists" then
                            InspectJnlPostLine.UpdateSentBackToVendor(Rec)
                        else
                            InspectJnlPostLine.FillReworkItemJnlLineAndPost(Rec);
                        CurrPage.UPDATE;
                    end;
                }
                action(Receive)
                {
                    Caption = 'Receive';
                    Image = ReceiveLoaner;
                    Promoted = true;
                    PromotedCategory = Process;
                    ApplicationArea = All;

                    trigger OnAction();
                    begin
                        TESTFIELD("Qty. to Receive(Rework)");
                        if "Item Tracking Exists" then
                            InspectJnlPostLine.UpdateReceiveRework(Rec)
                        else
                            InspectJnlPostLine.ReceiveReworkAndPost(Rec);
                        CurrPage.UPDATE;
                    end;
                }
            }
            action("&Print")
            {
                Caption = '&Print';
                Ellipsis = true;
                Image = Print;
                Promoted = true;
                PromotedCategory = Process;
                ApplicationArea = All;

                trigger OnAction();
                begin
                    InspectRcpt.SETRANGE(InspectRcpt."No.", "No.");
                    REPORT.RUN(27003104, true, false, InspectRcpt);
                    InspectRcpt.SETRANGE(InspectRcpt."No.");
                end;
            }
        }
    }

    trigger OnInit();
    begin
        QtyToVendorReworkEditable := true;
    end;

    var
        ProdOrderInspectRtng: Record "Rework Routing Line";
        ProdOrderComp: Record "Rework Component";
        InspectReceipt: Codeunit "Inspection Data Sheets";
        InspectJnlPostLine: Codeunit "Inspection Jnl.-Post Line";
        InspectRcpt: Record "Inspection Receipt Header";
        QualityType: Option Accepted,"Accepted Under Deviation",Rework,Rejected;
        DeliveryReceiptEntry: Record "Delivery/Receipt Entry";
        [InDataSet]
        QtyToVendorReworkEditable: Boolean;
        Text000: Label 'You can not receive more against this reference document no.';

    local procedure QtyToVendorReworkOnBeforeInput();
    begin
        if "Item Tracking Exists" then
            QtyToVendorReworkEditable := false;
        CurrPage.UPDATE;
    end;
}

