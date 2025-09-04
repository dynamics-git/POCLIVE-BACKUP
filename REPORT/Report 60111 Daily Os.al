report 60111 "Daily OS"
{
    Caption = 'Daily Os';
    DefaultLayout = RDLC;
    RDLCLayout = './src/RDLC/Daily OS.rdlc';
    //PreviewMode = PrintLayout;
    ApplicationArea = All;
    UsageCategory = ReportsAndAnalysis;


    dataset
    {


        dataitem("Purchase Line"; "Purchase Line")
        {
            DataItemTableView = sorting("Document Type", "Document No.") where("Document Type" = filter('Order'), Type = filter('Item'), "No." = filter(<> ''), closed = filter(<> true), "Outstanding Quantity" = filter(<> 0));
            RequestFilterFields = "PR No.", "Location Code", "Order Date", "Posting Group";

            column(Unit_of_Measure_Code; "Unit of Measure Code") { }
            column(Location_Code; "Location Code")
            {

            }
            // column(Closed; Closed) { }
            column(Delivery_Date_To; "Planned Receipt Date")
            {

            }
            // column(Planned_Receipt_Date;"Planned Receipt Date"){}
            column(No_; "No.")
            {

            }
            column(Description; Description)
            {

            }
            column(Buy_from_Vendor_No_; "Buy-from Vendor No.")
            {
            }
            column(Buy_from_Vendor_Name; vendName) { }

            column(Document_No_; "Document No.") { }
            column(Quantity; Quantity) { }
            column(Unit_of_Measure; "Unit of Measure")
            {

            }
            column(Outstanding_Quantity; NewOutQty) { }
            column(Direct_Unit_Cost; "Direct Unit Cost")
            {

            }
            column(AmtOrdExl; AmtOrdExl) { }
            column(PR_No_; "PR No.")
            {

            }

            column(Order_No_; "Order No.")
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
            column(CompName; CompName) { }
            column(NowDate; NowDate) { }
            column(UsrId; UsrId) { }

            column(Closed; Closed) { }



            trigger OnAfterGetRecord()
            var
                PostPurRec: Record "Purch. Rcpt. Line";
                item: Record Item;
                DefaultDim: Record "Default Dimension";
                Vendor: Record Vendor;
                warehouseEntries: Record "Warehouse Entry";
                purchHeader: Record "Purchase Header";
                PostedPurch: Record "Purch. Rcpt. Line";

            begin
                PostedPurchQty := 0;
                NewOutQty := 0;
                UsrId := UserId;
                NowDate := WorkDate();
                PostedPurch.Reset();
                PostedPurch.SetRange("Order No.", "Document No.");
                PostedPurch.SetRange("Order Line No.", "Line No.");
                PostedPurch.SetFilter("Posting Date", '..%1', "As of Date");
                if PostedPurch.FindFirst() then begin
                    repeat
                        PostedPurchQty += PostedPurch.Quantity;
                    until PostedPurch.Next() = 0;
                end;
                NewOutQty := Quantity - PostedPurchQty;
                AmtOrdExl := "Outstanding Quantity" * "Direct Unit Cost";
                purchHeader.Reset();
                purchHeader.SetRange("No.", "Document No.");
                if purchHeader.FindFirst() then begin
                    vendName := purchHeader."Buy-from Vendor Name";
                end;
            end;

            trigger OnPreDataItem()
            var

                CompInfor: Record "Company Information";
            begin
                CompInfor.get();
                if CompInfor.FindFirst() then begin
                    CompName := CompInfor.Name;
                end;

            end;


        }




    }

    // }


    requestpage
    {
        AboutTitle = 'Teaching tip title';
        AboutText = 'Teaching tip content';
        SaveValues = true;
        layout
        {
            area(Content)
            {
                group("Date Filter")
                {

                    field("As of Date"; "As of Date")
                    {
                        ApplicationArea = all;
                    }
                    // field("Start Date"; "Start Date")
                    // {
                    //     ApplicationArea = all;
                    //     ShowMandatory = true;
                    //     // ClosingDates = true;
                    // }
                    // field("End Date"; "End Date")
                    // {
                    //     ApplicationArea = all;
                    //     ShowMandatory = true;
                    //     Visible = false;
                    // }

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
    trigger OnPostReport()
    var

    begin

    end;


    var
        NewOutQty: Decimal;
        "As of Date": date;
        PostedPurchQty: Decimal;
        UsrId: text;
        NowDate: date;
        CompName: Text[100];
        vendName: Text[100];
        AmtOrdExl: Decimal;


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