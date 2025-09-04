page 50416 "Posted Inspect. Receipt List"
{
    // version QC1.00

    //  Software Technologies
    // -----------------------------------------
    // Project : Quality Control Addon
    // QC1.00.00
    // No. Sign          Dev     Date            Description
    // --------------------------------------------------------------------------
    // 01  QC1.00.00     GB   07-20-09  New Page.

    Caption = 'Posted Inspect. Receipt List';
    CardPageID = "Posted Inspection Receipt";
    Editable = false;
    PageType = List;
    SourceTable = "Inspection Receipt Header";
    SourceTableView = WHERE(Status = FILTER(true));
    ApplicationArea = All;
    UsageCategory = Administration;

    layout
    {
        area(content)
        {
            repeater(Control1000000000)
            {
                Editable = false;
                field("No."; "No.")
                {
                    ApplicationArea = All;
                }
                field("Receipt No."; "Receipt No.")
                {
                    ApplicationArea = All;
                }
                field("Vendor No."; "Vendor No.")
                {
                    ApplicationArea = All;
                }
                field("Vendor Name"; "Vendor Name")
                {
                    ApplicationArea = All;
                }
                field("Rework Reference No."; "Rework Reference No.")
                {
                    ApplicationArea = All;
                }
                field("Rework Inspect DS Created"; "Rework Inspect DS Created")
                {
                    ApplicationArea = All;
                }
                field("Last Rework Level"; "Last Rework Level")
                {
                    ApplicationArea = All;
                }
                field("Item Ledger Entry No."; "Item Ledger Entry No.")
                {
                    ApplicationArea = All;
                }
                field("Rework Level"; "Rework Level")
                {
                    ApplicationArea = All;
                }
                field("Item No."; "Item No.")
                {
                    ApplicationArea = All;
                }
                field("Purch Line No"; "Purch Line No")
                {
                    ApplicationArea = All;
                }
                field(Quantity; Quantity)
                {
                    ApplicationArea = All;
                }
                field("Qty. Accepted"; "Qty. Accepted")
                {
                    ApplicationArea = All;
                }
                field("Qty. Rejected"; "Qty. Rejected")
                {
                    ApplicationArea = All;
                }
                field(Status; Status)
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
                separator("---")
                {
                    Caption = '---';
                }
                action("Purchase Receipt")
                {
                    Caption = 'Purchase Receipt';
                    Image = Purchase;
                    RunObject = Page "Posted Purchase Receipts";
                    RunPageLink = "No." = FIELD("Receipt No.");
                    ApplicationArea = All;
                }
            }
        }
    }

    var
        CopyDocMgt: Codeunit "Copy Document Mgt.";
        PurchHeader: Record "Purchase Header";
        PurchLine: Record "Purchase Line";
        DocType: Option Quote,"Blanket Order","Order",Invoice,"Return Order","Credit Memo","Posted Receipt","Posted Invoice","Posted Return Shipment","Posted Credit Memo";
        Text000: Label 'Receipt %1 has been converted to Return Order.';
        Text001: Label 'Return Order already created for the Inspection Report %1.';
        Text002: Label 'Inspection Report %1 status is Under Progress.';
        Text003: Label 'Return Order already created for the Inspection Report %1.';
        Text005: Label 'Do you want to create Return Order?';
        CreateOrder: Boolean;
}

