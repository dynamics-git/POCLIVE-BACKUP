report 60110 "Sales trip Line Update"
{
    UsageCategory = ReportsAndAnalysis;
    ApplicationArea = All;
    // DefaultRenderingLayout = LayoutName;
    ProcessingOnly = true;

    dataset
    {
        dataitem("Sales_Trip_Planner_POC-Log_Shp"; "Sales_Trip_Planner_POC-Log_Shp")
        {
            // DataItemTableView = sorting() WHERE("Call-Off No." = filter('SL000000600'));

            trigger OnAfterGetRecord()
            var
                CallOff: Record "SalesCall-offHdr_POC-Log_Shp";
                Port: Record "Port_POC-Log_Shp";
                SalesLine: Record "Sales Line";
                TripPlanLine: Record "Sales_Trip_Planner_POC-Log_Shp";
                stp: code[20];
                country: Record "Country/Region";
                book: Record "Booking Header_POC-Log_Shp";
                trip2: Record "Sales_Trip_Planner_POC-Log_Shp";
            begin
                if "Product Type DG/Non DG" = true then begin
                    book.Reset();
                    book.SetRange("Booking No.", "Booking No.");
                    if book.FindFirst() then begin
                        if book."Dangerous Goods" = true then
                        trip2.Reset();
                        trip2.SetRange("Booking No.", "Booking No.");
                        if trip2.FindFirst() then
                            repeat
                                trip2."Product Type" := trip2."Product Type"::DG;
                            until trip2.Next() = 0;
                        trip2.Modify();
                    end;

                end;
                if "Port update" = true then begin
                    stp := "Document No.";
                    TripPlanLine.Reset();
                    TripPlanLine.SetFilter("Final Destination", '<>%1', '');
                    TripPlanLine.SetRange("Document No.", "Document No.");
                    if TripPlanLine.FindFirst() then
                        Port.Reset();
                    Port.SetRange(Code, TripPlanLine."Final Destination");
                    if Port.FindFirst() then begin
                        TripPlanLine."Final Destination Description" := Port.Description;
                        // TripPlanLine.Modify();
                        country.Reset();
                        country.SetRange(Code, port.Country);
                        if country.FindFirst() then
                            TripPlanLine."Final Destination Country" := country.Name;
                        TripPlanLine.Modify();
                        // TripPlanLine.Reset();
                        // TripPlanLine.SetRange(TripPlanLine."Document No.", "Document No.");
                        // if TripPlanLine.FindFirst() then begin
                        // end;
                    end;

                end;
                //EMCU8334491

                if "Call Off" = true then begin
                    TripPlanLine.Reset();
                    TripPlanLine.SetRange("Document No.", "Document No.");
                    TripPlanLine.SetRange("Line No.", "Line No.");
                    if TripPlanLine.FindSet() then begin
                        CallOff.Reset();
                        CallOff.SetRange("Call-off ID", TripPlanLine."Call-Off No.");
                        if CallOff.FindFirst() then
                            TripPlanLine."Contract No." := CallOff."Contract/Blanket Order No.";
                        TripPlanLine.Modify();
                        // TripPlanLine.ModifyAll("Contract No.");
                        // TripPlanLine.Modify();
                    end;
                end;

                if Sales = true then begin
                    TripPlanLine.Reset();
                    TripPlanLine.SetRange("Document No.", "Document No.");
                    if TripPlanLine.FindFirst() then begin
                        SalesLine.Reset();
                        SalesLine.SetRange("Document No.", TripPlanLine."Sales Order No.");
                        SalesLine.SetRange("Line No.", TripPlanLine."Sales Order Line No.");
                        if SalesLine.FindFirst() then begin
                            TripPlanLine."Unit Cost" := SalesLine."Unit Price";
                            TripPlanLine."Currency Code" := SalesLine."Currency Code";
                            TripPlanLine.Modify();
                        end;
                        // SalesLine.SetFilter("Document Type",'=%1','Order');
                    end;


                end;
            end;
        }
        dataitem("Purchase Line"; "Purchase Line")
        {
            column(PACKED_ITEM; "PACKED ITEM")
            {

            }
        }
        dataitem("Sales Line"; "Sales Line")
        {
            DataItemTableView = sorting() where("Document Type" = filter('Order'));

            trigger OnAfterGetRecord()
            var
                calloff: Record "SalesCall-offHdr_POC-Log_Shp";
                salesline: Record "Sales Line";
            begin
                if "Sales Line Quantity" = true then begin
                    salesline.Reset();
                    salesline.SetRange("Document Type", "Document Type");
                    salesline.SetRange("Document No.", "Document No.");
                    salesline.SetRange("Line No.", "Line No.");
                    if salesline.FindFirst() then
                        calloff.Reset();
                    calloff.SetRange("Call-off ID", salesline."Call-Off No");
                    calloff.SetRange("Sales Line No.", salesline."Line No.");
                    if calloff.FindFirst() then
                        salesline."Original Qty" := calloff.Quantity;
                    salesline.Modify();
                end;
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
                field("Port update"; "Port update")
                {
                    ApplicationArea = all;
                }
                field("Call Off"; "Call Off")
                {
                    ApplicationArea = all;

                }
                field(Sales; Sales)
                {
                    ApplicationArea = all;
                }
                // group(GroupName)
                // {
                //     field(Name; SourceExpression)
                //     {

                //     }
                // }
                field("Sales Line Quantity"; "Sales Line Quantity")
                {
                    ApplicationArea = all;
                }
                field("Product Type DG/Non DG"; "Product Type DG/Non DG")
                {
                    ApplicationArea = all;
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
        myInt: Integer;

        "Port update": Boolean;
        "Call Off": Boolean;
        "Sales": Boolean;

        "Sales Line Quantity": Boolean;

        "Product Type DG/Non DG": Boolean;
}