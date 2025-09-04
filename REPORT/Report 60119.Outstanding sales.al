report 60119 "OUT CONTRACT & OIL Sales"
{
    Caption = 'OUTSTANDING CONTRACTS & OIL PURCHASE POSITION SALES';
    DefaultLayout = RDLC;
    RDLCLayout = './src/RDLC/OUTSTANDING SALES.rdlc';
    //PreviewMode = PrintLayout;
    ApplicationArea = All;
    UsageCategory = ReportsAndAnalysis;


    // TMY / ADARSH / NEED to send PR / for the changes 03-06-25
    dataset
    {
        dataitem("Company Information"; "Company Information")
        {
            DataItemTableView = sorting("Primary Key");
            column(COMPANYNAME; COMPANYNAME)
            {
            }
            column(Name; Name)
            { }
            column(Address; Address)
            { }
            column(Address_2; "Address 2")
            { }
            column(City; City)
            { }
            column(County; County)
            { }
            column(Phone_No_; "Phone No.")
            { }
            column(Fax_No_; "Fax No.")
            { }
            column(E_Mail; "E-Mail")
            { }

            // column(Home_Page; "Home Page")
            // { }

            column(Picutre; "Company Information".Picture)
            {
            }

            dataitem("Sales Line"; "Sales Line")
            {
                DataItemTableView = sorting() where(type = filter('Item'), "Outstanding Quantity" = filter(> 0), closed = filter(false));
                RequestFilterFields = "Document Type", "Blanket Order No.";

                column(Document_No_; "Document No.") { }
                column(ItemDesc; ItmDesc) { }
                column(No_; "No.") { }
                column(Description; ItemNo) { }
                column(Blanket_Order_No_; "Blanket Order No.") { }
                column(Outstanding_Quantity; "Outstanding Quantity") { }
                column(NEW; NEW) { }
                column(Show_Total; "Show Total") { }

                dataitem(Yield; Yield)
                {
                    DataItemLink = "No." = field("No.");
                    // DataItemTableView = sorting("No.");
                    column(Oil_type;
                    "Oil type")
                    {

                    }
                    column(OIL_; "OIL%") { }
                    column(YieldNew; Yield) { }
                    column(BlankQty; BlankQty) { }
                    column(BlankYield; BlankYield) { }
                    column(Oty100; Oty100) { }
                    column(Yield100; Yield100) { }
                    column(oilreq100; oilreq100) { }
                    column(BlankOilreq; BlankOilreq) { }

                    // Columns for 100% Oil


                    // Columns for CPO with 50:50 Oil Ratio
                    column(CPOQty50; CPOQty50) { }
                    column(CPOYield50; CPOYield50) { }
                    column(CPOOilreq50; CPOOilreq50) { }

                    // Columns for CPO with 60:40 Oil Ratio
                    column(CPOQty60; CPOQty60) { }
                    column(CPOYield60; CPOYield60) { }
                    column(CPOOilreq60; CPOOilreq60) { }

                    // Columns for RPS with 50:50 Oil Ratio
                    column(RPSQty50; RPSQty50) { }
                    column(RPSYield50; RPSYield50) { }
                    column(RPSOilreq50; RPSOilreq50) { }

                    // Columns for RPS with 60:40 Oil Ratio
                    column(RPSQty60; RPSQty60) { }
                    column(RPSYield60; RPSYield60) { }
                    column(RPSOilreq60; RPSOilreq60) { }
                    column(BlankBool; BlankBool) { }

                    // column(BlankQty; BlankQty) { }
                    // column(BlankYield; BlankYield) { }


                    trigger OnAfterGetRecord()
                    var
                        AllZero: Boolean;
                        salesLine: Record "Sales Line";
                    begin
                        Oty100 := 0;
                        Yield100 := 0;
                        oilreq100 := 0;

                        // Variables for CPO with 50:50 Oil Ratio
                        CPOQty50 := 0;
                        CPOYield50 := 0;
                        CPOOilreq50 := 0;

                        // Variables for CPO with 60:40 Oil Ratio
                        CPOQty60 := 0;
                        CPOYield60 := 0;
                        CPOOilreq60 := 0;

                        // Variables for RPS with 50:50 Oil Ratio
                        RPSQty50 := 0;
                        RPSYield50 := 0;
                        RPSOilreq50 := 0;

                        // Variables for RPS with 60:40 Oil Ratio
                        RPSQty60 := 0;
                        RPSYield60 := 0;
                        RPSOilreq60 := 0;

                        //blank
                        BlankOilreq := 0;
                        BlankQty := 0;
                        BlankYield := 0;
                        // for oil type 100 only
                        CASE "Oil type" OF
                            ("Oil type"::Blank):
                                BEGIN
                                    BlankQty := "Sales Line"."Outstanding Quantity";
                                end;
                        end;

                        if "OIL%" = "OIL%"::"100%" then begin
                            if ("Oil type" = "Oil type"::CPKO) OR
                            ("Oil type" = "Oil type"::CPO) OR
                            ("Oil type" = "Oil type"::RPS) then
                                Oty100 := "Sales Line"."Outstanding Quantity";
                            Yield100 := Yield;
                            if Oty100 <> 0 then
                                oilreq100 := Oty100 / Yield100;
                        end;
                        //CPO oil type
                        CASE "Oil type" OF
                            ("Oil type"::CPO):
                                BEGIN
                                    if "OIL%" = "OIL%"::"50:50" then begin
                                        CPOQty50 := "Sales Line"."Outstanding Quantity";
                                        CPOYield50 := Yield;
                                        IF CPOYield50 <> 0 THEN
                                            CPOOilreq50 := CPOQty50 / CPOYield50;
                                    end;
                                    if "OIL%" = "OIL%"::"60:40" then begin
                                        CPOQty60 := "Sales Line"."Outstanding Quantity";
                                        CPOYield60 := Yield;
                                        IF CPOYield60 <> 0 THEN
                                            CPOOilreq60 := CPOQty60 / CPOYield60;
                                    end;
                                END;
                        END;
                        //CPO oil type

                        //RPS Oil Type
                        CASE "Oil type" OF
                            ("Oil type"::RPS):
                                BEGIN
                                    if "OIL%" = "OIL%"::"50:50" then begin
                                        RPSQty50 += "Sales Line"."Outstanding Quantity";
                                        RPSYield50 := Yield;
                                        if RPSYield50 <> 0 then
                                            RPSOilreq50 := RPSQty50 / RPSYield50;
                                    end;

                                    if "OIL%" = "OIL%"::"60:40" then begin
                                        RPSQty60 := "Sales Line"."Outstanding Quantity";
                                        RPSYield60 := Yield;
                                        IF RPSYield60 <> 0 THEN
                                            RPSOilreq60 := RPSQty60 / RPSYield60;
                                    end;
                                END;

                        END;


                    end;

                }
                trigger OnAfterGetRecord()
                var
                    Item: Record Item;
                begin
                    Item.Reset();
                    Item.SetRange("No.", "No.");
                    if item.FindFirst() then begin
                        ItmDesc := Item.Description;
                        ItemNo := Item."No.";
                    end;
                end;
            }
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
                    field("Show Total"; "Show Total")
                    {
                        ApplicationArea = all;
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
        Outstanding: Report "OUT CONTRACT & OIL Sales";
    begin
        Outstanding.Run();
    end;

    var
        "Show Total": Boolean;

        ItemNo: code[20];
        ItmDesc: Text[100];
        totalQty: Decimal;
        NEW: Text;
        OilType: Text;
        BlankBool: Boolean;

        // Variables for 100% Oil
        Oty100: Decimal;
        Yield100: Decimal;
        oilreq100: Decimal;

        // Variables for CPO with 50:50 Oil Ratio
        CPOQty50: Decimal;
        CPOYield50: Decimal;
        CPOOilreq50: Decimal;

        // Variables for CPO with 60:40 Oil Ratio


        // Variables for RPS with 50:50 Oil Ratio
        RPSQty50: Decimal;
        RPSYield50: Decimal;
        RPSOilreq50: Decimal;

        // Variables for RPS with 60:40 Oil Ratio
        RPSQty60: Decimal;
        RPSYield60: Decimal;
        RPSOilreq60: Decimal;
        CPOQty60: Decimal;
        CPOYield60: Decimal;
        CPOOilreq60: Decimal;
        CPKOQty: Decimal;
        CPKOYield: Decimal;
        CPKOOilreq: Decimal;
        CPOQty: Decimal;
        CPOYield: Decimal;
        CPOOilreq: Decimal;
        RPSQty: Decimal;
        RPSYield: Decimal;
        RPSOilreq: Decimal;
        BlankQty: Decimal;
        BlankYield: Decimal;
        BlankOilreq: Decimal;


}