report 60105 "WareHouse Adjustment"
{
    Caption = 'WareHouse Adjustment Checklist';
    DefaultLayout = RDLC;
    RDLCLayout = './src/RDLC/WareHouse Adjustment.rdlc';
    //PreviewMode = PrintLayout;
    ApplicationArea = All;
    UsageCategory = ReportsAndAnalysis;

    dataset
    {
        dataitem("Warehouse Entry"; "Warehouse Entry")
        {
            RequestFilterFields = "Bin Code";
            DataItemTableView = sorting() where("Source Document" = filter(= 'Item Jnl.' | = 'Consumption Jnl.' | = 'Outb. Transfer' | = 'Reclass. Jnl.'));
            column(Source_No_; "Source No.")
            {

            }
            column(Source_Document; "Source Document")
            {

            }
            column(Entry_Type; "Entry Type")
            {

            }
            column(Item_No_; "Item No.")
            {

            }
            column(IfMatch; IfMatch) { }
            column(Description; Description)
            {

            }
            column(ExtDocNo; ExtDocNo)
            {

            }
            column(Registering_Date; "Registering Date")
            {

            }
            column(Quantity; Quantity)
            {

            }
            column(Start_Date; "Start Date")
            {

            }
            column(End_Date; "End Date")
            {

            }
            column(Bin_Code; "Bin Code")
            {

            }
            column(PackedItemFilter; PackedItemFilter) { }
            column(CustomBin; CustomBin) { }
            // column(Business_Area; "Business Area") { }
            column(dateRange; dateRange) { }
            column(Warehouse_Bin_code; "Warehouse Bin code") { }
            column(Business; "Business Area filter") { }
            column(Packed; PackedItemFilter) { }
            column(PostingDateFilter; PostingDateFilter) { }


            // dataitem(Item; Item)


            // {
            //     DataItemLink = "No." = field("Item No.");
            //     RequestFilterFields = "BUSINESS AREA", "PACKED ITEM";
            //     DataItemTableView = sorting("No.") where("BUSINESS AREA" = filter(<> ''), "PACKED ITEM" = filter(<> ''));
            //     column(PACKED_ITEM; "PACKED ITEM")
            //     {

            //     }
            //     column(BUSINESS_AREA; "BUSINESS AREA") { }
            //     // column(Description; Description) { }

            //     // column(BUSINESS_AREA; "BUSINESS AREA") { }
            //     trigger OnAfterGetRecord()
            //     begin
            //         if ("PACKED ITEM" = '') or ("BUSINESS AREA" = '') then
            //             Error('Packed item or Business area is empty for the Item : %1', "No.");
            //     end;
            // }


            trigger OnAfterGetRecord()
            var
                ILE: Record "Item Ledger Entry";
                PostTranShp: Record "Transfer Shipment Header";
                Items: Record Item;
            begin
                Items.Reset();
                Items.SetRange("No.", "Item No.");
                Items.SetRange("BUSINESS AREA", "Business Area filter");
                Items.SetRange("PACKED ITEM", PackedItemFilter);
                if Items.FindFirst() then begin
                    ItemDesc := Items.Description;
                    IfMatch := false;
                    // CalcFields("Item No.");
                    // NewItem := "Item No.";
                    ILE.Reset();
                    ILE.SetRange("Document No.", "Source No.");
                    if ILE.FindFirst() then begin
                        ExtDocNo := ILE.Comment;
                    end;
                end;
            end;
            // end;


            trigger OnPreDataItem()
            var
                Items2: Record Item;
            begin
                PostingDateFilter := "Warehouse Entry".GETFILTER("Registering Date");
                "Warehouse Entry".SetRange("Registering Date", "Start Date", "End Date");
            end;
        }
    }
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
                    field("Start Date"; "Start Date")
                    {
                        ApplicationArea = all;
                    }
                    field("End Date"; "End Date")
                    {
                        ApplicationArea = all;
                    }
                    field("Business Area"; "Business Area filter")
                    {
                        ApplicationArea = all;
                    }
                    field(PackedItemFilter; PackedItemFilter)
                    {
                        ApplicationArea = all;
                        Caption = 'Packed Item';
                    }
                }
            }

        }

        // trigger OnPostReport()
        // var
        //     WhsAdjust: Report "WareHouse Adjustment";
        // begin
        //     WhsAdjust.Run();
        // end;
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
        WhsAdjust: Report "WareHouse Adjustment";
    begin
        WhsAdjust.Run();
    end;

    var
        PostingDateFilter: Text;
        Business: code[50];
        Packed: Code[20];
        dateRange: text;
        CustomBin: Code[100];
        "Warehouse Bin code": code[20];
        IfMatch: Boolean;
        // NewItem: code[20];
        NewItem: code[20];
        NewBuss: Text[100];
        Newpack: Text[100];
        "Business Area filter": Text[100];
        ItemDesc: Text[100];
        PackedItemFilter: Code[20];
        "Start Date": Date;
        "End Date": Date;

        ExtDocNo: text[300];
        myInt: Integer;
}