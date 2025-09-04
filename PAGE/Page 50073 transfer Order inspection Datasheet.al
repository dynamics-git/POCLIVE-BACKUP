page 50073 "Tran Odr Inspection data sheet"
{
    // version QC1.00

    //  Software Technologies
    // -----------------------------------------
    // Project : Quality Control Addon
    // QC1.00.00
    // No. Sign          Dev     Date            Description
    // --------------------------------------------------------------------------
    // 01  QC1.00.00     GB   07-20-09  New Page.

    Caption = 'Transfer Order Inspection data sheet';
    CardPageID = "Inspection Data Sheet";
    Editable = false;
    PageType = List;
    SourceTable = "Inspection Datasheet Header";
    ApplicationArea = All;
    UsageCategory = Administration;
    DeleteAllowed = false;
    SourceTableView = where("Production Order No" = filter(<> ''));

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

        }

    }
}

