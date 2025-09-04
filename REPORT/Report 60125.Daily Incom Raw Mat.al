report 60125 "Daily Incomming Raw Material"
{
    Caption = 'Daily Incomming Raw Material';
    DefaultLayout = RDLC;
    RDLCLayout = './src/RDLC/Daily Incomming Raw Material.rdlc';
    //PreviewMode = PrintLayout;
    ApplicationArea = All;
    UsageCategory = ReportsAndAnalysis;


    dataset
    {
        dataitem("Purch. Rcpt. Line"; "Purch. Rcpt. Line")
        {
            RequestFilterFields = "Posting Date","Posting Group";
            DataItemTableView = sorting() where(Type = filter('Item'));
            column(Posting_Date; "Posting Date") { }
            column(Posting_Group; "Posting Group") { }
            column(No_; "No.") { }
            column(Line_No_; "Line No.") { }
            column(Description; Description) { }
            // column(Buy_from_Vendor_No_;"Buy-from Vendor No."){} // show its name
            column(Document_No_; "Document No.") { }
            column(Buy_from_Vendor_No_; "Buy-from Vendor No.") { }
            column(Order_No_; "Order No.") { }
            column(WbTicketNo; WbTicketNo) { }
            column(Unit_Cost__LCY_; "Unit Cost (LCY)") { }
            column(PoQty; PoQty) { }
            column(PoAmt; PoAmt) { }
            column(curCode; curCode) { }
            column(Unit_of_Measure_Code; "Unit of Measure Code") { }
            column(Quantity; Quantity) { }
            column(ReceivedQty; ReceivedQty) { }
            column(SupplierName; SupplierName) { }
            trigger OnPreDataItem()
            var
                IncludeZeroQuantity: Boolean;
            begin
                IncludeZeroQuantity := "Remaining Qty = 0";
                if not IncludeZeroQuantity then
                    SetFilter(Quantity, '<>0');
                // "Purch. Rcpt. Line".SetRange("Posting Group", "Inventory Posting Group");
            end;

            trigger OnAfterGetRecord()
            var
                WhsRcptLine: Record "Posted Whse. Receipt Line";
                POLine: Record "Purchase Line";
                glLedset: Record "General Ledger Setup";
                Vendor: Record Vendor;
                PurchRcpt: Record "Purch. Rcpt. Line";
            begin
                if "Remaining Qty = 0" = true then
                    PoQty := 0;
                PoAmt := 0;
                ReceivedQty := "Unit Cost (LCY)" * Quantity;
                WhsRcptLine.Reset();
                WhsRcptLine.SetRange("Source No.", "Order No.");
                WhsRcptLine.SetRange("Posted Source No.", "Document No.");
                if WhsRcptLine.FindFirst() then begin
                    WbTicketNo := WhsRcptLine."WB Ticket No.";
                end;
                newdoc := "Order No.";
                newline := "Order Line No.";
                DocNo := "Document No.";
                POLine.Reset();
                POLine.SetFilter("Document Type", '=%1', POLine."Document Type"::Order);
                POLine.SetRange("Document No.", "Order No.");
                POLine.SetRange("Line No.", "Order Line No.");
                POLine.SetRange("No.", "No.");
                if POLine.FindFirst() then
                    PoQty := POLine.Quantity;
                if not POLine.FindFirst() then begin
                    PoQty := Quantity;
                end;

                PoAmt := "Unit Cost (LCY)" * PoQty;

                if "Currency Code" = '' then begin
                    glLedset.Get();
                    if glLedset.FindFirst() then begin
                        curCode := glLedset."LCY Code";
                    end
                    else
                        curCode := "Currency Code";
                end;
                Vendor.Reset();
                Vendor.SetRange("No.", "Buy-from Vendor No.");
                if Vendor.FindFirst() then
                    SupplierName := Vendor.Name;
            end;
        }
    }
    requestpage
    {
        AboutTitle = 'Teaching tip title';
        AboutText = 'Teaching tip content';
        layout
        {
            area(Content)
            {
                group("Date Filter")
                {
                    field("Remaining Qty = 0"; "Remaining Qty = 0")
                    {
                        ApplicationArea = all;
                    }
                    // field("Inventory Posting Group"; "Inventory Posting Group")
                    // {
                    //     ApplicationArea = all;
                    //     TableRelation = "Inventory Posting Group".Code;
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
    var
        "Remaining Qty = 0": Boolean;

        "Inventory Posting Group": Code[20];
        DocNo: Code[20];
        newdoc: code[20];
        NewLine: Integer;
        SupplierName: Text[100];
        ReceivedQty: Decimal;
        curCode: Code[10];
        PoAmt: Decimal;
        PoQty: Decimal;
        WbTicketNo: code[20];
}
