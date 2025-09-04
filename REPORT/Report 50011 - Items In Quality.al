report 50411 "Items In Quality"
{
    // version QC1.00

    //  Software Technologies
    // -----------------------------------------
    // Project : Quality Control Addon
    // QC1.00.00
    // No. Sign          Dev     Date            Description
    // --------------------------------------------------------------------------
    // 01  QC1.00.00     GB   07-20-09  New Report.
    DefaultLayout = RDLC;
    RDLCLayout = '.vscode/ReportLayout/Items In Quality.rdlc';
    ApplicationArea = All;
    UsageCategory = ReportsAndAnalysis;

    dataset
    {
        dataitem(Item; Item)
        {
            RequestFilterFields = "No.", "QC Enabled", "Spec ID", "WIP QC Enabled", "WIP Spec ID";
            column(Item__No__; "No.")
            {
            }
            column(Item_Description; Description)
            {
            }
            column(Un_Inspected_QtyCaption; Un_Inspected_QtyCaptionLbl)
            {
            }
            column(Pending_QtyCaption; Pending_QtyCaptionLbl)
            {
            }
            column(Rework_QtyCaption; Rework_QtyCaptionLbl)
            {
            }
            column(Rejected_QtyCaption; Rejected_QtyCaptionLbl)
            {
            }
            dataitem("Inspection Datasheet Header"; "Inspection Datasheet Header")
            {
                DataItemLink = "Item No." = FIELD("No.");
                DataItemTableView = SORTING("Purchase Consignment No.") WHERE("Source Type" = CONST("In Bound"));

                trigger OnAfterGetRecord();
                begin
                    InspectReceiptHeader.SETRANGE("Purchase Consignment", "Inspection Datasheet Header"."Purchase Consignment No.");
                    if not InspectReceiptHeader.FIND('-') then
                        UnInspectedQty := UnInspectedQty + InspectReceiptHeader.Quantity;
                end;
            }
            dataitem("Inspection Receipt Header"; "Inspection Receipt Header")
            {
                DataItemLink = "Item No." = FIELD("No.");
                DataItemTableView = SORTING("No.") WHERE("Source Type" = CONST("In Bound"), Status = CONST("False"));

                trigger OnAfterGetRecord();
                begin
                    PendingQty := PendingQty + "Inspection Datasheet Header".Quantity;
                end;
            }
            dataitem("Inspection Receipt Header2"; "Inspection Receipt Header")
            {
                DataItemLink = "Item No." = FIELD("No.");
                DataItemTableView = SORTING("No.") WHERE("Source Type" = CONST("In Bound"), Status = CONST("True"));

                trigger OnAfterGetRecord();
                begin
                    RejectedQty := RejectedQty + "Inspection Receipt Header2"."Qty. Rejected" -
                      "Inspection Receipt Header2"."Qty. sent to Vendor(Rejected)";
                    ReworkQty := ReworkQty + "Inspection Receipt Header2"."Qty. Rework"
                      - "Inspection Receipt Header2"."Qty. sent to Vendor(Rework)";
                end;
            }
            dataitem("Integer"; "Integer")
            {
                DataItemTableView = SORTING(Number) WHERE(Number = CONST(1));
                column(UnInspectedQty; UnInspectedQty)
                {
                }
                column(PendingQty; PendingQty)
                {
                }
                column(ReworkQty; ReworkQty)
                {
                }
                column(RejectedQty; RejectedQty)
                {
                }
                column(Integer_Number; Number)
                {
                }
            }

            trigger OnAfterGetRecord();
            begin
                UnInspectedQty := 0;
                PendingQty := 0;
                RejectedQty := 0;
                ReworkQty := 0;
            end;
        }
    }

    requestpage
    {

        layout
        {
        }

        actions
        {
        }
    }

    labels
    {
    }

    var
        InspectReceiptHeader: Record "Inspection Receipt Header";
        UnInspectedQty: Decimal;
        PendingQty: Decimal;
        RejectedQty: Decimal;
        ReworkQty: Decimal;
        Un_Inspected_QtyCaptionLbl: Label 'Un Inspected Qty';
        Pending_QtyCaptionLbl: Label 'Pending Qty';
        Rework_QtyCaptionLbl: Label 'Rework Qty';
        Rejected_QtyCaptionLbl: Label 'Rejected Qty';
}

