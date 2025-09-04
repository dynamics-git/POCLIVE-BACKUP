page 50448 "Inspec. DS Approval List"
{
    // version QC1.00

    //  Software Technologies
    // -----------------------------------------
    // Project : Quality Control Addon
    // QC1.00.00
    // No. Sign          Dev     Date            Description
    // --------------------------------------------------------------------------
    // 01  QC1.00.00     GB   07-20-09  New Page.

    Caption = 'Inspection Data Sheet Approval List';
    CardPageID = "Inspection Data Sheet Approval";
    Editable = false;
    PageType = List;
    SourceTable = "Inspection Datasheet Header";
    SourceTableView = where("Approval Status" = filter(Pending | Approved | Rejected));
    ApplicationArea = All;
    UsageCategory = Administration;
    DeleteAllowed = true;

    layout
    {
        area(content)
        {
            repeater(Control1000000000)
            {
                field("No."; Rec."No.")
                {
                    ApplicationArea = All;
                }
                field(Description; Rec.Description)
                {
                    ApplicationArea = All;
                }
                field("Posting Date"; Rec."Posting Date")
                {
                    ApplicationArea = All;
                }
                field("Spec ID"; Rec."Spec ID")
                {
                    ToolTip = 'Specifies the value of the Spec ID field.', Comment = '%';
                }
                field("Source Type"; Rec."Source Type")
                {
                    ToolTip = 'Specifies the value of the Source Type field.', Comment = '%';
                }
                field("Batch No."; "Batch No.")
                {
                    ApplicationArea = all;
                }
                field("Production Order No"; Rec."Production Order No")
                {
                    ToolTip = 'Specifies the value of the Production Order No field.', Comment = '%';
                }
                field("Production Batch No."; Rec."Production Batch No.")
                {
                    ToolTip = 'Specifies the value of the Production Batch No. field.', Comment = '%';
                }
                field("Approval Status"; Rec."Approval Status")
                {
                    ToolTip = 'Specifies the value of the Status field.';
                }
                field(SystemCreatedAt; SystemCreatedAt)
                {
                    ApplicationArea = all;
                }
                field("Rework Level"; Rec."Rework Level")
                {
                    ApplicationArea = All;
                }
                field("Rework Reference No."; Rec."Rework Reference No.")
                {
                    ApplicationArea = All;
                }
                field("Item Ledger Entry No."; Rec."Item Ledger Entry No.")
                {
                    ApplicationArea = All;
                }
                field("Lot No."; Rec."Lot No.")
                {
                    ApplicationArea = All;
                }
                field("Inspection Group Code"; Rec."Inspection Group Code")
                {
                    ApplicationArea = All;
                }
                field("Sales Order No."; Rec."Sales Order No.")
                {
                    ApplicationArea = All;
                }
                field("Purchase Order No."; Rec."Purchase Order No.")
                {
                    ApplicationArea = All;
                }
                field("Vendor No."; Rec."Vendor No.")
                {
                    ApplicationArea = All;
                }
                field("Item No."; Rec."Item No.")
                {
                    ApplicationArea = All;
                }
                field("Item Description"; Rec."Item Description")
                {
                    ApplicationArea = All;
                }
                // field("Sales Order No."; "Sales Order No.")
                // {
                //     ApplicationArea = All;
                // }
                field("Receipt No."; Rec."Receipt No.")
                {
                    ApplicationArea = All;
                }
                field("Prod. Order No."; Rec."Prod. Order No.")
                {
                    ApplicationArea = All;
                }
                field("Operation No."; Rec."Operation No.")
                {
                    ApplicationArea = All;
                }
            }
        }
    }

    actions
    {
        area(Reporting)
        {
            action("CosQC")
            {
                Caption = 'COA-QC';
                ApplicationArea = all;
                Promoted = true;
                PromotedCategory = Report;
                PromotedIsBig = true;
                trigger OnAction()
                var
                    InspectDataHeader: Record "Inspection Datasheet Header";
                    CosQcRep: Report "COA-QC";
                begin
                    InspectDataHeader.Reset();
                    InspectDataHeader.SetRange("No.", rec."No.");
                    if InspectDataHeader.FindFirst() then begin
                        report.Run(50807, true, true, InspectDataHeader);
                    end;
                end;
            }
            action("Inspection Datasheet - PO")
            {
                Caption = 'Inspection Datasheet - PO';
                ApplicationArea = all;
                Promoted = true;
                PromotedCategory = Report;
                PromotedIsBig = true;
                RunObject = report "Inspection Datasheet PO 2";
                // trigger OnAction()
                // var
                //     InspectDataHeader: Record "Inspection Datasheet Header";
                //     POReport: Report "Inspection Datasheet PO 2";
                //     items : Record Item;
                //     run
                // begin


                // end;
            }

        }
    }
}

