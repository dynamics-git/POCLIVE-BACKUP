report 60106 "Live Stock Report"
{
    Caption = 'Live Stock Report';
    DefaultLayout = RDLC;
    RDLCLayout = './src/RDLC/Live Stock.rdlc';
    //PreviewMode = PrintLayout;
    ApplicationArea = All;
    UsageCategory = ReportsAndAnalysis;

    dataset
    {
        dataitem(Item; Item)
        {
            RequestFilterFields = "No.";
            // DataItemLink = "No." = field("Item No.");
            DataItemTableView = sorting("No.") order(ascending) where("Packed Item" = filter('PAK' | '' | 'EXC'), Inventory = filter(<> 0), "Net Weight" = filter(<> 0));
            column(Item_Category_Code; ItemCatDesc)
            {

            }
            column(Date_Filter; "Date Filter")
            {

            }
            column(Description; Description)
            {

            }
            column(PACKED_ITEM; "PACKED ITEM")
            {

            }
            column(No_; "No.")
            {

            }
            column(QtyPAK; QtyPAK)
            {

            }
            column(UnitPAK; UnitPAK)
            {

            }
            column(SumPAK; SumPAK)
            {

            }
            column(Qty; Qty)
            {

            }
            column(Unit; Unit)
            {

            }
            column(Summ; Summ)
            {

            }
            column(PakColor; PakColor)
            {

            }
            column(QtyColor; QtyColor)
            {

            }
            column(Start_Date; "Start Date")
            {

            }

            dataitem("Default Dimension"; "Default Dimension")
            {
                DataItemLink = "No." = field("No.");
                DataItemTableView = sorting("Dimension Code") where("Dimension Code" = filter(= 'BUSINESSGROUP'));
                RequestFilterFields = "Dimension Value Code";
                RequestFilterHeading = 'Business Group';

                column(Dimension_Value_Code;
                "Dimension Value Code")
                {

                }
            }

            trigger OnAfterGetRecord()
            var
                UOMTable: Record "Item Unit of Measure";
                ILE: Record "Item Ledger Entry";
                Itm: Record Item;
                ItemCat: Record "Item Category";
                UOM2: Record "Item Unit of Measure";
            begin
                UnitPAK := 0;
                QtyPAK := 0;
                SumPAK := 0;
                Summ := 0;
                Qty := 0;
                Unit := 0;
                ILEQty := 0;
                ILEQty2 := 0;
                UomPOC := 0;
                UomBase := 0;
                PakColor := false;
                QtyColor := false;
                ItemCat.Reset();
                ItemCat.SetRange(Code, "Item Category Code");
                if ItemCat.FindFirst() then
                    ItemCatDesc := ItemCat.Description;

                if "PACKED ITEM" = 'PAK' then begin
                    if "Base Unit of Measure" <> 'MT' then begin
                        ILE.Reset();
                        ILE.SetCurrentKey("Item No.", "Posting Date");
                        ILE.SetAscending("Posting Date", false);
                        ILE.SetRange("Item No.", "No.");
                        ILE.SetFilter("Posting Date", '..%1', "Start Date");
                        if ILE.FindSet() then begin
                            repeat
                                ILEQty += ILE.Quantity; // sum of ILE qty
                            until ILE.Next() = 0;
                        end;
                        // need to find invntory by calculation
                        QtyPAK := ILEQty;
                        UOMTable.Reset();
                        UOMTable.SetRange("Item No.", "No.");
                        if UOMTable.FindFirst() then begin
                            repeat
                                if UOMTable.Code = 'MT' then
                                    MTvalue := UOMTable."Qty. per Unit of Measure";
                                PocUomValue := UOMTable."Qty. per Unit of Measure";

                                if UOMTable.Code = "Base Unit of Measure" then
                                    UomBase := UOMTable."Qty. per Unit of Measure";
                            until UOMTable.Next() = 0;
                            // QtyPAK := QtyPAK * PocUomValue / MTvalue;
                            QtyPAK := QtyPAK / PocUomValue;

                        end;

                        if ILEQty = QtyPAK then begin
                            PakColor := True;
                            // QtyPAK := Inventory;
                        end;

                    end;
                    //TMY / ADARSH / CHANGE IN CALCULATION BY THE CILENT 28-5-25
                    // if "Base Unit of Measure" <> 'KGS' then begin
                    // UnitPAK := "Unit Cost" / "Net Weight" * 1000;
                    UnitPAK := "Unit Cost" * 1000;
                end;
                // else begin
                //     // UnitPAK := "Unit Cost" / PocUomValue * 1000;
                //     UnitPAK := "Unit Cost" * 1000;
                // end;
                SumPAK := QtyPAK * UnitPAK;
                // end;
                //TMY / ADARSH / CHANGE IN CALCULATION BY THE CILENT 28-5-25


                if ("PACKED ITEM" = '') OR ("PACKED ITEM" = 'EXC') then begin // changed by Kartika for testing purpose only .. 21-05-25 .. confirmation pending
                    if "Base Unit of Measure" <> 'MT' then begin
                        ILE.Reset();
                        ILE.SetCurrentKey("Item No.", "Posting Date");
                        ILE.SetAscending("Posting Date", false);
                        ILE.SetRange("Item No.", "No.");
                        // PeriodText := ILE.GetFilter("Posting Date");
                        ILE.SetFilter("Posting Date", '..%1', "Start Date");
                        if ILE.FindFirst() then begin
                            // "Start Date" := ILE."Posting Date";
                            repeat
                                ILEQty2 += ILE.Quantity; // sum of ILE qty
                            until ILE.Next() = 0;
                        end;
                        // CalcFields(Inventory); // need to find invntory by calculation
                        Qty := ILEQty2;
                        UOMTable.Reset();
                        UOMTable.SetRange("Item No.", "No.");
                        if UOMTable.FindFirst() then begin
                            repeat
                                if UOMTable.Code = "POC Unit of Measure" then
                                    PocUomValue := UOMTable."Qty. per Unit of Measure";
                                if UOMTable.Code = 'MT' then
                                    QTY := Qty / UOMTable."Qty. per Unit of Measure"; // 1000/0
                            until UOMTable.Next() = 0;
                        end;
                        if ILEQty = QtyPAK then begin
                            QtyColor := True;
                            // QtyPAK := Inventory;
                        end;

                    end;
                    if "Base Unit of Measure" = 'KGS' then begin

                        Unit := "Unit Cost" / PocUomValue * 1000;

                    end
                    else begin
                        No := "No.";
                        Unit := "Unit Cost" / "Net Weight" * 1000;
                    end;
                    Summ := Qty * Unit;
                end;
            end;

            trigger OnPreDataItem()
            begin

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
                    field("Start Date"; "Start Date")
                    {
                        ApplicationArea = all;
                        ShowMandatory = true;
                        // ClosingDates = true;
                    }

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
    trigger OnPostReport()
    var
        LiveStock: Report "Live Stock Report";
    begin

    end;

    var
        UomBase: Decimal;
        UomPOC: Decimal;
        ItemCatDesc: text[100];
        PocUomValue: Decimal;
        MTvalue: Decimal;
        No: Code[20];
        QtyColor: Boolean;
        PakColor: Boolean;
        PeriodText: Text[30];
        ILEQty2: Decimal;
        ILEQty: Decimal;
        SystemDate: Date;
        QtyPAK: Decimal;
        UnitPAK: Decimal;
        SumPAK: Decimal;

        Qty: Decimal;
        Unit: Decimal;
        Summ: Decimal;
        PackedItemFilter: Code[20];
        "Start Date": Date;
        "End Date": Date;

        ExtDocNo: text[300];
        myInt: Integer;
}