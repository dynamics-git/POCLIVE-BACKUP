page 50418 "Inspection Receipt"
{
    // version QC1.00

    //  Software Technologies
    // -----------------------------------------
    // Project : Quality Control Addon
    // QC1.00.00
    // No. Sign          Dev     Date            Description
    // --------------------------------------------------------------------------
    // 01  QC1.00.00     GB   07-20-09   New Page.
    // 02  QC1.00.00          06-17-2011 Change in code at Function(CancelReservation).
    // 03  NAV2013            07Nov12    Deleted the DocDim local varible and commented the code in Dimensions "On Action".
    // 04  PJ                    08Nov12   Added the Code in "OnAction"

    Caption = 'Inspection Receipt';
    //  DeleteAllowed = false;
    InsertAllowed = false;
    PageType = Document;
    SourceTable = "Inspection Receipt Header";
    SourceTableView = SORTING("No.")
                      WHERE(Status = FILTER(false));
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
                SubPageLink = "Document No." = FIELD("No."),
                              "Purch Line No." = FIELD("Purch Line No");
                ApplicationArea = All;
            }
            group(Shipment)
            {
                Caption = 'Shipment';
                field("Customer No."; Rec."Customer No.")
                {
                    Editable = false;
                    ApplicationArea = All;
                }
                field("Customer Name"; Rec."Customer Name")
                {
                    Editable = false;
                    ApplicationArea = All;
                }
                field("Customer Name 2"; Rec."Customer Name 2")
                {
                    Editable = false;
                    ApplicationArea = All;
                }
                field("Customer Address"; Rec."Customer Address")
                {
                    Editable = false;
                    ApplicationArea = All;
                }
                field("Customer Address2"; Rec."Customer Address2")
                {
                    Editable = false;
                    ApplicationArea = All;
                }
                field("Contact Person."; Rec."Contact Person")
                {
                    Editable = false;
                    ApplicationArea = All;
                }
                field("Order No"; Rec."Order No.")
                {
                    Editable = false;
                    ApplicationArea = All;
                }
                field("Shipment No."; Rec."Shipment No.")
                {
                    Editable = false;
                    ApplicationArea = All;
                }
                field("Sales Line No"; Rec."Sales Line No")
                {
                    Editable = false;
                    ApplicationArea = All;
                }
                field("External Document No"; Rec."External Document No.")
                {
                    Editable = false;
                    ApplicationArea = All;
                }

                field("Item Tracking Exists."; Rec."Item Tracking Exists")
                {
                    Editable = false;
                    ApplicationArea = All;
                }
                field("Quality Before Shipment"; "Quality Before Shipment")
                {
                    ApplicationArea = All;
                }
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
                field("Order No."; "Order No.")
                {
                    Editable = false;
                    ApplicationArea = All;
                }
                field("Receipt No."; "Receipt No.")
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
                field("Sales Return Order No."; "Sales Return Order No.")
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
                field("Prod. Description"; "Prod. Description")
                {
                    Editable = false;
                    ApplicationArea = All;
                }
                field("Operation Description"; "Operation Description")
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
                field("<Quantity1>"; Quantity)
                {
                    Editable = false;
                    ApplicationArea = All;
                }
                field(UndefinedQty; UndefinedQty)
                {
                    Caption = 'Undefined Quantity';
                    Editable = false;
                    ApplicationArea = All;
                }
                field("Qty. Accepted"; "Qty. Accepted")
                {
                    ApplicationArea = All;

                    trigger OnAssistEdit();
                    begin
                        QualityAcceptanceLevels(QualityType::Accepted);
                        CalculateUndefinedQty;
                    end;
                }
                field("Qty. Accepted Under Deviation"; "Qty. Accepted Under Deviation")
                {
                    ApplicationArea = All;

                    trigger OnAssistEdit();
                    begin
                        QualityAcceptanceLevels(QualityType::"Accepted Under Deviation");
                        CalculateUndefinedQty;
                    end;
                }
                field("Qty. Rework"; "Qty. Rework")
                {
                    ApplicationArea = All;

                    trigger OnAssistEdit();
                    begin
                        QualityAcceptanceLevels(QualityType::Rework);
                        CalculateUndefinedQty;
                    end;
                }
                field("Qty. Rejected"; "Qty. Rejected")
                {
                    ApplicationArea = All;

                    trigger OnAssistEdit();
                    begin
                        QualityAcceptanceLevels(QualityType::Rejected);
                        CalculateUndefinedQty;
                    end;
                }
                field("Location Code"; "Location Code")
                {
                    Editable = false;
                    ApplicationArea = All;
                }
                field("New Location Code"; "New Location Code")
                {
                    ApplicationArea = All;
                }
                field("Qty. Accepted UD Reason"; "Qty. Accepted UD Reason")
                {
                    ApplicationArea = All;
                }
                field("Reason Description"; "Reason Description")
                {
                    ApplicationArea = All;
                }
                field("Nature Of Rejection"; "Nature Of Rejection")
                {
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
                    RunObject = Page "Inspection Receipt List";
                    RunPageLink = "No." = FIELD("No.");
                    ShortCutKey = 'Shift+Ctrl+L';
                    Visible = false;
                    ApplicationArea = All;
                }
                action("&Inspection Data Sheets")
                {
                    Caption = '&Inspection Data Sheets';
                    Image = InsuranceLedger;
                    RunObject = Page "Inspection Data Sheet List";
                    RunPageLink = "Receipt No." = FIELD("Receipt No."),
                                  "Sales Order No." = FIELD("Order No."),
                                  "Purch. Line No" = FIELD("Purch Line No"),
                                  "Lot No." = FIELD("Lot No.");
                    ApplicationArea = All;
                }
                action("P&osted Inspect. Data Sheets")
                {
                    Caption = 'P&osted Inspect. Data Sheets';
                    Image = PostApplication;
                    RunObject = Page "Posted Inspect Data Sheet List";
                    RunPageLink = "Inspection Receipt No." = FIELD("No.");
                    ApplicationArea = All;
                }
                separator("-----")
                {
                    Caption = '-----';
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
                action(Dimesions)
                {
                    Caption = 'Dimesions';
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
            group("P&osting")
            {
                Caption = 'P&osting';
                action("P&ost")
                {
                    Caption = 'P&ost';
                    Image = Post;
                    Promoted = true;
                    PromotedCategory = Process;
                    PromotedIsBig = true;
                    ShortCutKey = 'F9';
                    ApplicationArea = All;

                    trigger OnAction();
                    begin
                        if not CONFIRM(Text003) then
                            exit;
                        if Rec."Source Type" = Rec."Source Type"::"Out Bound" then
                            SOInspectJnlLine.RUN(Rec)
                        else begin
                            CancelReservation(Rec);
                            InspectJnlLine.RUN(Rec);
                        end;
                        Rec.Status := Rec.Status::"True";
                        CurrPage.SAVERECORD;
                        MESSAGE(Text001, Rec."No.");
                        CurrPage.UPDATE(true);
                    end;
                }
            }
        }
    }

    trigger OnOpenPage();
    begin
        CalculateUndefinedQty;
    end;

    var
        Text001: Label 'Inspection receipt %1 posted successfully.';
        InspectJnlLine: Codeunit "Inspection Jnl.-Post Line";
        SOInspectJnlLine: Codeunit "SO Inspection Jnl.-Post Line";
        QualityType: Option Accepted,"Accepted Under Deviation",Rework,Rejected;
        UndefinedQty: Decimal;
        Text002: Label 'Reservation Status should be Reserve or Tracking.';
        Text003: Label 'Do you want to Post the Inspection Receipt?';

    procedure CalculateUndefinedQty();
    begin
        UndefinedQty := Quantity - "Qty. Accepted" - "Qty. Rejected" - "Qty. Rework" - "Qty. Accepted Under Deviation";
    end;

    procedure CancelReservation(var InspectionReceipt: Record "Inspection Receipt Header");
    var
        ReservationEntry: Record "Reservation Entry";
        ReservationEntry2: Record "Reservation Entry";
        ReservEngineMgt: Codeunit "Reservation Engine Mgt.";
        IBZReservEngineMgt: Codeunit "QC Management";
    begin
        ReservationEntry.SETRANGE("Item No.", InspectionReceipt."Item No.");
        ReservationEntry.SETRANGE("Source Ref. No.", InspectionReceipt."Item Ledger Entry No.");
        if ReservationEntry.FIND('-') then begin
            //02 <<
            ReservationEntry2.SETRANGE("Entry No.", ReservationEntry."Entry No.");
            ReservationEntry2.SETRANGE("Reservation Status", ReservationEntry2."Reservation Status"::Reservation,
            ReservationEntry2."Reservation Status"::Tracking);
            if ReservationEntry2.FIND('-') then begin
                repeat
                    //ReservEngineMgt.CloseReservEntryTracking(ReservationEntry2);
                    IBZReservEngineMgt.CloseReservEntryTracking(ReservationEntry2);
                    COMMIT;
                //02 >>
                until ReservationEntry2.NEXT = 0;
            end;
        end;
    end;
}

