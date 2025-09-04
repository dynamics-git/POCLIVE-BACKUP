report 60109 "Purchase History"
{
    Caption = 'Purchase History';
    DefaultLayout = RDLC;
    RDLCLayout = './src/RDLC/Purchase History.rdlc';
    //PreviewMode = PrintLayout;
    ApplicationArea = All;
    UsageCategory = ReportsAndAnalysis;


    dataset
    {


        dataitem("Item Ledger Entry"; "Item Ledger Entry")
        {
            DataItemTableView = sorting("Item No.") where("Entry Type" = filter('Purchase'), "Document Type" = filter('Purchase Receipt'));
            RequestFilterFields = "PR No.", "Location Code", "Document Date";

            column(Posting_Date; "Posting Date")
            {

            }
            column(PR_Direct_Unit_Cost; "PR Direct Unit Cost")
            {

            }
            column(Unit_of_Measure_Code; "Unit of Measure Code") { }
            column(Location_Code; "Location Code")
            {

            }
            column(PR_No_; "PR No.")
            {

            }
            column(Item_No_; "Item No.")
            {

            }
            column(Document_Date; "Document Date")
            {

            }
            column(Source_No_; "Source No.")// from here go to vendor table and get the vendor name
            {

            }
            column(Order_No_; OrderNo)
            {

            }
            column(BusDim; BusDim)
            {

            }
            column(ProdDim; ProdDim)
            {

            }
            column(RecDesc; RecDesc)
            {

            }
            column(RecUom; RecUom)
            {

            }
            column(SuppName; SuppName)
            {
            }
            column(Ordered_Quantity; "Ordered Quantity")
            {
            }
            column(Recieved_Quantity; "Recieved Quantity") { }
            column(Original_Quantity; "Original Quantity") { }
            column(PO_Line_Amount; "PO Line Amount") { }
            column(PO_Order_Type; "PO Order Type") { }
            column(TodayDate; TodayDate) { }
            column(Supplier; Supplier) { }


            trigger OnAfterGetRecord()
            var
                PostPurRec: Record "Purch. Rcpt. Line";
                item: Record Item;
                DefaultDim: Record "Default Dimension";
                Vendor: Record Vendor;
                warehouseEntries: Record "Warehouse Entry";
            begin
                TodayDate := WorkDate();
                Vendor.Reset();
                Vendor.SetRange("No.", "Source No.");
                if Vendor.FindSet() then begin
                    SuppName := Vendor.Name;
                end;
                warehouseEntries.Reset();
                warehouseEntries.SetRange("Reference No.", "Document No.");
                if warehouseEntries.FindFirst() then begin
                    OrderNo := warehouseEntries."Source No.";
                end;
                PostPurRec.Reset();
                PostPurRec.SetRange("Document No.", "Document No.");
                if PostPurRec.FindFirst() then begin
                    RecDesc := PostPurRec.Description;
                    RecUom := PostPurRec."Unit of Measure";
                    // RecPoPrice := PostPurRec."Direct Unit Cost";
                    // RecQty := PostPurRec.Quantity;
                    // RecRecieved := PostPurRec.qty
                    // RecLineAmt := PostPurRec.lineam
                end;
                DefaultDim.Reset();
                // DefaultDim.SetFilter("Dimension Code" ,'=%1','BUSINESSGROUP');
                // DefaultDim.SetFilter("Dimension Code" ,'=%1','PRODUCTGRP');
                DefaultDim.SetRange("No.", "Item No.");
                if DefaultDim.FindFirst() then begin
                    repeat
                        if DefaultDim."Dimension Code" = 'BUSINESSGROUP' then
                            BusDim := DefaultDim."Dimension Value Code";
                        if DefaultDim."Dimension Code" = 'PRODUCTGRP' then
                            ProdDim := DefaultDim."Dimension Value Code";
                    until DefaultDim.Next() = 0;
                end;
            end;

            trigger OnPreDataItem()
            begin
                // "Item Ledger Entry".SetRange("Document Date", "Start Date", "End Date");
                if Supplier <> '' then begin
                    "Item Ledger Entry".SetFilter("Source No.", '=%1', Supplier);
                end;
            end;


        }



    }
    // }


    requestpage
    {
        AboutTitle = 'Teaching tip title';
        AboutText = 'Teaching tip content';
        layout
        {
            area(Content)
            {
                group(Vendor)
                {

                    // field(Name; SourceExpression)
                    // {

                    // }
                    // field("Start Date"; "Start Date")
                    // {
                    //     ApplicationArea = all;
                    //     // ShowMandatory = true;
                    //     // ClosingDates = true;
                    // }
                    // field("End Date"; "End Date")
                    // {
                    //     ApplicationArea = all;
                    //     // ShowMandatory = true;
                    //     // Visible = false;
                    // }
                    field(Supplier; Supplier)
                    {
                        ApplicationArea = all;
                        TableRelation = Vendor."No.";
                    }


                    // field(PackedItemFilter; PackedItemFilter)
                    // {
                    //     ApplicationArea = all;
                    // }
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
        OrderNo: Code[20];
        Supplier: code[20];
        TodayDate: Date;
        RecDesc: Text[100];
        RecUom: Text[50];
        RecPoPrice: Decimal;
        RecQty: Decimal;
        SuppName: Text[100];
        BusDim: code[20];
        ProdDim: code[20];
        "Start Date": Date;
        "End Date": Date;

}