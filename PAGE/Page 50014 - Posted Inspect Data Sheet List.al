page 50414 "Posted Inspect Data Sheet List"
{
    // version QC1.00

    //  Software Technologies
    // -----------------------------------------
    // Project : Quality Control Addon
    // QC1.00.00
    // No. Sign          Dev     Date            Description
    // --------------------------------------------------------------------------
    // 01  QC1.00.00     GB   07-20-09  New Page.

    Caption = 'Posted Inspect Data Sheet List';
    CardPageID = "Posted Inspection Data Sheet";
    Editable = false;
    PageType = List;
    SourceTable = "Posted Inspect DatasheetHeader";
    ApplicationArea = All;
    UsageCategory = Administration;

    layout
    {
        area(content)
        {
            repeater(Control1000000000)
            {
                // field("No."; Rec."No.")
                // {
                //     ApplicationArea = All;
                // }
                field("Inspection Data Sheet No."; "Inspection Data Sheet No.")
                {
                    ApplicationArea = all;
                }
                field(Description; Rec.Description)
                {
                    ApplicationArea = All;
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
                field("Posted Date"; Rec."Posted Date")
                {
                    ApplicationArea = All;
                }
                field("Posting Date"; Rec."Posting Date")
                {
                    ApplicationArea = All;
                }
                field("Document Date"; Rec."Document Date")
                {
                    ApplicationArea = All;
                }
                field("Batch No."; rec."Batch No.")
                {
                    ApplicationArea = all;
                }
                field("Vendor Name"; Rec."Vendor Name")
                {
                    ApplicationArea = All;
                }
                field(Address; Rec.Address)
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
                field(Quantity; Rec.Quantity)
                {
                    ApplicationArea = All;
                }
                field("Spec ID"; Rec."Spec ID")
                {
                    ApplicationArea = All;
                }
                field("Inspection Group Code"; Rec."Inspection Group Code")
                {
                    ApplicationArea = All;
                }
                field("Order No."; Rec."Order No")
                {
                    ApplicationArea = All;
                }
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
                // tmy / Adarsh / 18-02-25 ...ading created by and approved by for all inspection list pages
                field("Created By"; "Created By")
                {
                    ApplicationArea = all;
                }
                field("Posted By"; "Posted By")
                {
                    ApplicationArea = all;
                }
                field("Approved by"; "Approved by")
                {
                    ApplicationArea = all;
                }
                // tmy / Adarsh / 18-02-25 ...ading created by and approved byfor all inspection list pages
            }
            // tmy adarsh / 19-2-25 // added batch no, customer name, qty,section,
            field("Customer Name"; "Customer Name")
            {
                ApplicationArea = all;
            }
            field(Section; Section)
            {
                ApplicationArea = all;
            }
            field("Isotank No."; "Isotank No.")
            {
                ApplicationArea = all;
            }
            field("WB Ticket No"; "WB Ticket No")
            {
                ApplicationArea = all;
            }
            field("Vehicle No"; "Vehicle No")
            {
                ApplicationArea = all;
            }

            // tmy adarsh / 19-2-25 // added batch no, customer name, qty,section,

        }
    }

    actions
    {
        area(Creation)
        {
            action("CosQC")
            {
                Caption = 'COA-QC Posted';
                ApplicationArea = all;
                Promoted = true;
                PromotedCategory = Report;
                PromotedIsBig = true;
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
            // TMY / ADARSH / 25-3-25
            action("Cos QC New")
            {
                Caption = 'COA-Tanker';
                ApplicationArea = all;
                Promoted = true;
                PromotedCategory = Report;
                PromotedIsBig = true;
                trigger OnAction()
                var
                    InspectDataHeader: Record "Posted Inspect DatasheetHeader";
                    CosQcRep: Report "Posted COA-QC Tanker";
                begin
                    if InspectDataHeader.Get(rec."No.") then begin
                        InspectDataHeader.SetRecFilter();
                        report.Run(60102, true, false, InspectDataHeader);
                    end;
                end;
            }
            // TMY / ADARSH / 25-3-25
            action("Inspection Datasheet - PO")
            {
                Caption = 'Inspection Datasheet - PO';
                ApplicationArea = all;
                Promoted = true;
                PromotedCategory = Report;
                PromotedIsBig = true;
                RunObject = report "Inspection Datasheet PO 2";
            }
        }
    }
}

