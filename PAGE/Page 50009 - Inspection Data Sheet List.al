page 50409 "Inspection Data Sheet List"
{
    // version QC1.00

    //  Software Technologies
    // -----------------------------------------
    // Project : Quality Control Addon
    // QC1.00.00
    // No. Sign          Dev     Date            Description
    // --------------------------------------------------------------------------
    // 01  QC1.00.00     GB   07-20-09  New Page.

    Caption = 'Inspection Data Sheet List';
    CardPageID = "Inspection Data Sheet";
    Editable = false;
    PageType = List;
    SourceTable = "Inspection Datasheet Header";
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
                field("Sales Call-Off ID "; "Sales Call-Off ID ")
                {
                    ApplicationArea = all;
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

                // tmy / Adarsh / 18-02-25 ...ading created by and approved by for all inspection list pages
                field("Created By"; "Created By")
                {
                    ApplicationArea = all;
                }
                field("Approved by"; "Approved by")
                {
                    ApplicationArea = all;
                }
                // tmy / Adarsh / 18-02-25 ...ading created by and approved byfor all inspection list pages

                // tmy adarsh / 19-2-25 // added batch no, customer name, qty,section,
                field("Batch No."; "Batch No.")
                {
                    ApplicationArea = all;
                }
                field("Customer Name"; "Customer Name")
                {
                    ApplicationArea = all;
                }
                field(Quantity; Quantity)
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
                        report.Run(50811, true, true, InspectDataHeader);
                        // report.Run(50807, true, true, InspectDataHeader);
                    end;
                end;
            }
            // tmy / adarsh 25-3-25 .. Not in use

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
                    InspectDataHeader: Record "Inspection Datasheet Header";
                    CosQcRep: Report "COA-QC";
                begin
                    if InspectDataHeader.Get(rec."No.") then begin
                        InspectDataHeader.SetRecFilter();
                        report.Run(50812, true, false, InspectDataHeader);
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
                Visible = false;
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
            // tmy / adarsh 25-3-25 .. Not in use


        }
    }
}

