page 50412 "Posted Inspection Data Sheet"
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

    Caption = 'Posted Inspection Data Sheet';
    Editable = false;//TMMMY / AYAN / 11124 / temp delete open // TMY // ADARSH //05-11-24/ revert back to editable false
    InsertAllowed = false;
    PageType = Document;
    SourceTable = "Posted Inspect DatasheetHeader";
    DeleteAllowed = false;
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
                    ApplicationArea = All;
                }
                field("QC Type"; Rec."QC Type")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the QC Type field.';
                    Visible = isDispatch;
                }
                field(Description; Description)
                {
                    ApplicationArea = All;
                    Visible = isIncomingAndDispatch;
                }
                field("Item No."; "Item No.")
                {
                    ApplicationArea = All;
                }
                field("Item Description"; "Item Description")
                {
                    ApplicationArea = All;
                }
                field("Unit of Measure Code"; "Unit of Measure Code")
                {
                    ApplicationArea = All;
                }
                field(Quantity; Quantity)
                {
                    DecimalPlaces = 0 : 0;
                    ApplicationArea = All;
                }
                field("Batch No."; "Batch No.")
                {

                }
                field("Spec ID"; "Spec ID")
                {
                    ApplicationArea = All;
                }
                field("Base Unit Of Measure"; "Base Unit Of Measure")
                {
                    ApplicationArea = All;
                }
                field("Quantity (Base)"; "Quantity (Base)")
                {
                    Editable = false;
                    ApplicationArea = All;
                }
                field("Quantity Loaded"; "Quantity Loaded")
                {
                    ApplicationArea = all;
                    Editable = false;
                }
                field("Quantity from WB"; "Quantity from WB")
                {
                    ApplicationArea = all;
                    Editable = false;
                }
                field("Inspection Data Sheet No."; Rec."Inspection Data Sheet No.")
                {
                    ApplicationArea = All;
                    Editable = false;
                }
                field("Document Creation Date & Time"; "Document Creation Date & Time")
                {
                    ApplicationArea = all;
                    Editable = false;
                }
                field("Inspection Group Code"; "Inspection Group Code")
                {
                    ApplicationArea = All;
                }
                field("Posting Date"; "Posting Date")
                {
                    ApplicationArea = All;
                }
                field("Document Date"; "Document Date")
                {
                    ApplicationArea = All;
                }
                field("Inspection Receipt No."; "Inspection Receipt No.")
                {
                    ApplicationArea = All;
                }
                field("Rework Reference No."; "Rework Reference No.")
                {
                    ApplicationArea = All;
                }
                field("Source Type"; "Source Type")
                {
                    ApplicationArea = All;
                }
                field("WB Ticket No"; "WB Ticket No")
                {
                    ApplicationArea = all;
                    Editable = false;
                }
                field("Tanker No."; "Tanker No.")
                {
                    ApplicationArea = all;
                    Editable = false;
                }
                field("Isotank No."; "Isotank No.")
                {
                    ApplicationArea = all;
                    Editable = false;
                }
                field(MIL; MIL)
                {
                    ApplicationArea = all;
                    Editable = false;
                }
                field("COA with Test Method"; "COA with Test Method")
                {
                    ApplicationArea = all;
                    Editable = true;
                }
                field(Status; Status)
                {
                    ApplicationArea = All;
                }
                field("Spec Version"; "Spec Version")
                {
                    ApplicationArea = All;
                }
                field("Lot No."; "Lot No.")
                {
                    ApplicationArea = All;
                }
                field(Location; Location)
                {
                    ApplicationArea = All;
                }
                field("Marking No."; "Marking No.")
                {
                    ApplicationArea = all;
                }
                field("Sales Call-Off ID "; "Sales Call-Off ID ")
                {
                    ApplicationArea = all;
                }
                field(Remark; Remark)
                {
                    ApplicationArea = all;
                    MultiLine = true;
                }
            }
            part("Posted Add Batch"; "Posted Add batch")
            {
                SubPageLink = "Document No." = field("No.");
                ApplicationArea = all;
                // UpdatePropagation = Both;
            }
            part(Control1000000034; "PostedInspec DataSheet Subform")
            {
                SubPageLink = "Document No." = FIELD("No.");
                ApplicationArea = All;
                Visible = Rec."Source Type" <> Rec."Source Type"::WIP;
            }
            part(Control1000000035; "Posted WIP Inspec. DS Subform")
            {
                SubPageLink = "Document No." = FIELD("No.");
                ApplicationArea = All;
                Visible = Rec."Source Type" = Rec."Source Type"::WIP;
            }
            group(Receipt)
            {
                Caption = 'Receipt';
                field("Vendor No."; "Vendor No.")
                {
                    ApplicationArea = All;
                }
                field("Vendor Name"; "Vendor Name")
                {
                    ApplicationArea = All;
                }
                field("Vendor Name 2"; "Vendor Name 2")
                {
                    ApplicationArea = All;
                }
                field(Address; Address)
                {
                    ApplicationArea = All;
                }
                field("Address 2"; "Address 2")
                {
                    ApplicationArea = All;
                }
                field("Contact Person"; "Contact Person")
                {
                    ApplicationArea = All;
                }
                field("Receipt No."; "Receipt No.")
                {
                    ApplicationArea = All;
                }
                field("Order No."; "Order No")
                {
                    ApplicationArea = All;
                }
                field("Purch. Line No"; "Purch. Line No")
                {
                    ApplicationArea = All;
                }
                field("External Document No."; "External Document No.")
                {
                    ApplicationArea = All;
                }
                field("Purchase Consignment No."; "Purchase Consignment No.")
                {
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
                    ApplicationArea = All;
                }
                field("Prod. Order Line"; "Prod. Order Line")
                {
                    ApplicationArea = All;
                }
                field("Routing No."; "Routing No.")
                {
                    ApplicationArea = All;
                }
                field("Routing Reference No."; "Routing Reference No.")
                {
                    ApplicationArea = All;
                }
                field("Operation No."; "Operation No.")
                {
                    ApplicationArea = All;
                }
                field("Operation Description"; "Operation Description")
                {
                    ApplicationArea = All;
                }
                field("Production Batch No."; "Production Batch No.")
                {
                    ApplicationArea = All;
                }
                field("Prod. Description"; "Prod. Description")
                {
                    ApplicationArea = All;
                }
                field("Sub Assembly Code"; "Sub Assembly Code")
                {
                    ApplicationArea = All;
                }
                field("Sub Assembly Description"; "Sub Assembly Description")
                {
                    ApplicationArea = All;
                }
                field("In Process"; "In Process")
                {
                    ApplicationArea = All;
                }
                field("Purchase Order No."; Rec."Purchase Order No.")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Purchase Order No. field.', Comment = '%';
                }
            }

        }

    }


    actions
    {
        area(navigation)
        {
            group("&Item")
            {
                Caption = '&Item';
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
                        DocDim.SETRANGE("Line No.","Purch. Line No");
                        DocDimensions.SETTABLEVIEW(DocDim);
                        DocDimensions.RUNMODAL;
                        */
                        //NAV2013<<
                        //PJ
                        ShowDocDim;
                        //PJ

                    end;
                }
                action("Show Marking")
                {
                    Caption = 'Show Marking';
                    ApplicationArea = all;
                    Promoted = true;
                    PromotedCategory = Process;

                    // trigger OnAction()
                    // var

                    //     MarkingPage: Page "Markings_POC-Sales";
                    //     Marking: Record "Marking Header_POC-Sales";
                    // // BlanketSalesOrder: Record "Sales Header";
                    // begin
                    //     Marking.Reset();
                    //     Marking.SetRange("Marking No.", rec."Marking No.");
                    //     if Marking.FindFirst() then begin
                    //         // if Marking.Get(BlanketSalesOrder."Marking No.") then begin
                    //         //     MarkingPage.SetRecord(Marking);
                    //         page.RunModal(Page::"Markings_POC-Sales", Marking);
                    //     end;
                    // end;
                    // end;
                    trigger OnAction()
                    var
                        MarkingHeader: Record "POC Marking Line";
                    begin
                        InsertnewMarking();
                        //     MarkingHeader.Reset();
                        //     MarkingHeader.SetRange("Document Type", MarkingHeader."Document Type"::Order);
                        //     MarkingHeader.SetRange("No.", rec."Sales Order No.");
                        //     MarkingHeader.SetRange("Marking No.", Rec."Marking No.");
                        //     if MarkingHeader.FindFirst() then begin
                        //         if Page.RunModal(Page::"POC Marking Line Sheet", MarkingHeader) = Action::LookupOK then Rec."Marking No." := MarkingHeader."Marking No."
                        //     end
                        //     else
                        //         Message('Marking No. does not exist.');
                    end;
                }
                action("Posted COA Qc Tanker")
                {
                    ApplicationArea = all;
                    Promoted = true;
                    PromotedCategory = Report;
                    Visible = false;

                    trigger OnAction()
                    var
                        PostedInspect: Record "Posted Inspect DatasheetHeader";
                    begin
                        PostedInspect.Reset();
                        PostedInspect.SetRange("No.", rec."No.");
                        if PostedInspect.FindFirst() then begin
                            Report.RunModal(60102, true, false, PostedInspect);
                        end;
                    end;
                }
                action("Posted COA Qc Tanker Updated")
                {
                    ApplicationArea = all;
                    Promoted = true;
                    PromotedCategory = Report;

                    trigger OnAction()
                    var
                        PostedInspect: Record "Posted Inspect DatasheetHeader";
                    begin
                        PostedInspect.Reset();
                        PostedInspect.SetRange("No.", rec."No.");
                        if PostedInspect.FindFirst() then begin
                            Report.RunModal(60201, true, false, PostedInspect);
                        end;
                    end;
                }
                action("Posted COA Qc Updated")
                {
                    ApplicationArea = all;
                    Promoted = true;
                    PromotedCategory = Report;

                    trigger OnAction()
                    var
                        PostedInspect: Record "Posted Inspect DatasheetHeader";
                    begin
                        PostedInspect.Reset();
                        PostedInspect.SetRange("No.", rec."No.");
                        if PostedInspect.FindFirst() then begin
                            Report.RunModal(50214, true, false, PostedInspect);
                        end;
                    end;
                }
                // TMY / ADARSH / 03-06-25
                action("Posted COA Sample")
                {
                    ApplicationArea = all;
                    Promoted = true;
                    PromotedCategory = Report;

                    trigger OnAction()
                    var
                        PostedInspect: Record "Posted Inspect DatasheetHeader";
                    begin
                        PostedInspect.Reset();
                        PostedInspect.SetRange("No.", rec."No.");
                        if PostedInspect.FindFirst() then begin
                            Report.RunModal(50816, true, false, PostedInspect);
                        end;
                    end;
                }
                // TMY / ADARSH / 03-06-25

                action("CosQC")
                {
                    Caption = 'COA-QC Posted';
                    ApplicationArea = all;
                    Promoted = true;
                    PromotedCategory = Report;
                    PromotedIsBig = true;
                    Visible = false;
                    trigger OnAction()
                    var
                        InspectDataHeader: Record "Posted Inspect DatasheetHeader";
                    // CosQcRep: Report "COA-QC";
                    begin
                        InspectDataHeader.Reset();
                        InspectDataHeader.SetRange("Inspection Data Sheet No.", rec."Inspection Data Sheet No.");
                        if InspectDataHeader.FindFirst() then begin
                            report.Run(50809, true, true, InspectDataHeader);
                        end;
                    end;
                }

                action("Show Description OF Goods")
                {
                    Caption = 'Show Description of Goods';
                    ApplicationArea = all;
                    Promoted = true;
                    PromotedCategory = Process;

                    trigger OnAction()
                    var

                        // Descpage: Page "Description of Goods";
                        DescGoods: Record "Description of Goods";
                    // BlanketSalesOrder: Record "Sales Header";
                    begin
                        DescGoods.Reset();
                        DescGoods.SetRange("Call off ID", rec."Sales Call-Off ID ");
                        if DescGoods.FindFirst() then begin
                            // if Marking.Get(BlanketSalesOrder."Marking No.") then begin
                            //     MarkingPage.SetRecord(Marking);
                            page.RunModal(Page::"Description of Goods", DescGoods);
                        end;
                    end;
                    // end;
                }
            }
            group("<Action1102154000>")
            {
                Caption = '&DataSheet';
                Visible = false;
                action("<Action1102152015>")
                {
                    Caption = 'List';
                    RunObject = Page "Posted Inspect Data Sheet List";
                    RunPageLink = "No." = FIELD("No.");
                    ShortCutKey = 'Shift+Ctrl+L';
                    Visible = false;
                    ApplicationArea = All;
                }
            }
        }
        area(processing)
        {
            action(Comment)
            {
                Caption = 'Comment';
                Image = ViewComments;
                Promoted = true;
                PromotedCategory = Process;
                RunObject = Page "Quality Comment Sheet";
                RunPageLink = Type = CONST("Posted Inspection Data Sheets"),
                              "No." = FIELD("No.");
                ToolTip = 'Comment';
                ApplicationArea = All;
            }
            action(PostedReceipt)
            {
                Caption = 'Posted Receipt';
                Image = ViewDetails;
                Promoted = true;
                PromotedCategory = Process;
                RunObject = Page "Posted Inspection Receipt";
                RunPageLink = "No." = field("Inspection Receipt No.");
                ToolTip = 'Posted Data Inspection Receipt';
                ApplicationArea = All;
            }
        }
    }
    trigger OnOpenPage()
    begin
        isDispatch := (Rec."Sales Order No." = '');
        isIncomingAndDispatch := (Rec."Purchase Order No." = '') AND (Rec."Sales Order No." = '');
        OnlyIncoming := (rec."Purchase Order No." = '')
    end;

    procedure InsertnewMarking()
    var
        MarkingLine: Record "POC Marking Line";
        MarkingLine2: Record "POC Marking Line";

        MarkingLineForDelete: Record "POC Marking Line";
        MarkingLinePOCSales: Record "Marking Line_POC-Sales";
        NextLineNo: Integer;
    begin
        MarkingLine2.Reset();
        MarkingLine2.setrange("Document Type", MarkingLine2."Document Type"::Order);
        MarkingLine2.SetRange("No.", Rec."Sales Order No.");
        if MarkingLine2.FindFirst() then begin
            if Page.RunModal(Page::"POC Marking Line Sheet", MarkingLine2) = Action::LookupOK then Rec."Sales Order No." := MarkingLine2."No."
        end
        else begin
            NextLineNo := 1000;
            MarkingLine.Reset();
            MarkingLine.SetRange("Document Type", MarkingLine."Document Type"::Order);
            MarkingLine.SetRange("No.", Rec."Sales Order No.");
            if MarkingLine.FindLast() then
                NextLineNo := MarkingLine."Line No." + 1000
            else
                NextLineNo := 1000;

            MarkingLinePOCSales.Reset();
            MarkingLinePOCSales.SetRange("Marking No.", Rec."Marking No.");
            if MarkingLinePOCSales.FindSet() then
                repeat
                    MarkingLine.Init();
                    MarkingLine."Document Type" := MarkingLine."Document Type"::Order;
                    MarkingLine."No." := Rec."Sales Order No.";
                    MarkingLine."Line No." := NextLineNo;
                    MarkingLine."Marking No." := Rec."Marking No.";
                    MarkingLine.Detail := MarkingLinePOCSales."Detail";
                    MarkingLine.Value := MarkingLinePOCSales."Detail Value";
                    MarkingLine."User ID" := UserId;
                    MarkingLine.Insert();
                    NextLineNo := NextLineNo + 1000;
                until MarkingLinePOCSales.Next() = 0;
            Commit();
            MarkingLine2.Reset();
            MarkingLine2.SetRange("Document Type", MarkingLine2."Document Type"::Order);
            MarkingLine2.SetRange("No.", Rec."Sales Order No.");
            if MarkingLine2.FindFirst() then begin
                if Page.RunModal(Page::"POC Marking Line Sheet", MarkingLine2) = Action::LookupOK then Rec."Sales Order No." := MarkingLine2."No."
            end
            else
                Message('No Data Found.');
        end;
    end;

    var
        OnlyIncoming: Boolean;
        isIncomingAndDispatch: Boolean;
        isDispatch: Boolean;
}

