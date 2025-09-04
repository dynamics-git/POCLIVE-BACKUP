report 50811 "COA-QC VK"
{
    Caption = 'COA-QC VK';
    PreviewMode = PrintLayout;
    ApplicationArea = All;
    UsageCategory = ReportsAndAnalysis;
    DefaultLayout = RDLC;
    RDLCLayout = './src/RDLC/CosQc - Copy (3) VK.rdl';


    dataset
    {
        dataitem("Company Information"; "Company Information")
        {
            column(Description_of_Goods_Logo; "Description of Goods Logo")
            {

            }

            dataitem("Inspection Datasheet Header"; "Inspection Datasheet Header")
            {
                RequestFilterFields = "No.";
                // DataItemTableView = SORTING("No.");
                column(WB_Ticket_No; "WB Ticket No")
                {

                }
                column(CompName; CompName)
                {

                }
                column(Chemist; Chemist)
                {

                }
                column(No_; "No.")
                {

                }
                column(Product; "Item Description")
                {

                }
                // column(Quantity; Quantity)
                // {

                // }
                column(Contract_No; "Sales Order No.")
                {

                }
                column(Remark; Remark) { }
                column(Customer_PO_No_; "Customer PO No.") { }
                column(Vessel_Name; VesselName)
                {

                }
                column(ETD; ETD)
                {

                }
                // hide if boolean is false
                column(COA_with_Test_Method; "COA with Test Method") { }
                // hide if boolean is false

                column(Manufacturing_Date; "Manufacturing Date")
                {

                }
                column(Re_test_Date; "Re-test Date")
                {

                }
                column(Description; Description)
                {

                }
                // tmy adarsh 22-06-24

                column(CoaWithoutSpec; CoaWithoutSpec)
                {

                }
                column(SampleHeading; SampleHeading)
                {

                }
                column(Result_Heading; "Result Heading") { }
                column(CoawithTest; CoawithTest)
                {

                }
                column(Container_No; "ContNo")
                {

                }
                // column(Batch_No_; "Batch No.")
                // {

                // }
                column(CoawithoutContainer; CoawithoutContainer)
                {

                }
                column(Sales_Order_No_; "Sales Order No.")
                {

                }
                column(Vehicle_No; "VehNew")
                {

                }
                column(Isotank; Iso)
                {

                }
                column(ExterDocNo; ExterDocNo)
                {

                }
                // column(Unit_of_Measure_Code; "Unit of Measure Code")
                // {

                // }

                column(Approved_by; "Approved by")
                {

                }

                column(Expiry_Date; "Expiry Date")
                {

                }
                column(Quantity_Loaded; "Quantity Loaded")
                {

                }
                column(Base_Unit_of_Measure; "Base Unit of Measure")
                {

                }

                //                CustAdd1
                //    CustCity
                //    CustPost
                // CustCountry
                column(CustomerName; CustomerName)
                {

                }
                column(CustAdd1; CustAdd1)
                {

                }
                column(CustAdd2; CustAdd2) { }
                column(CustCity; CustCity) { }
                column(CustPost; CustPost) { }
                column(CustCountry; CustCountry) { }
                // tmy adarsh 22-06-24

                column(ReTestBool; ReTestBool)
                {

                }
                column(ExpBool; ExpBool)
                {

                }
                column(DescriptionBool; DescriptionBool)
                {

                }
                column(CustCont; CustCont)
                {

                }
                column(CustPhone; CustPhone)
                {

                }
                column(CustFax; CustFax)
                {

                }
                column(CustEmail; CustEmail)
                {

                }
                column(Blanket_Sales_Order_No; "Blanket Sales Order No")
                {

                }
                column(Contact_Person; "Contact Person")
                {

                }
                column(IsotankBool; Isotank)
                {

                }
                column(Container; Container)
                {

                }
                column(ManufactName; ManufactName)
                {

                }
                column(Dash; Dash)
                {

                }
                column(DateHeading; DateHeading)
                {

                }
                column(Unit_of_Measure_Code3; "Unit of Measure Code") { }

                // tmy adarsh 13-3-25 // need new logo in the report 
                column(BlanketRspo; BlanketRspo) { }
                column(Description_of_Good; "Description of Good") { }
                // tmy adarsh 13-3-25 // need new logo in the report 
                column(Vehicle; Vehicle) { }
                column(Isotank2; Isotank) { }
                column(Vessel; Vessel) { }
                column(NotifyBool; NotifyBool) { }
                column(NotifyHeading; NotifyHeading) { }


                dataitem("Add Batch No Table"; "Add Batch No Table")
                {
                    DataItemLink = "Document No." = field("No.");
                    // DataItemTableView = sorting("Document No.", "Line No.") order(ascending);

                    // column(Batch_No_2; BatchNo)
                    // {

                    // }
                    column(Batch_No_2; "Batch No.")
                    {

                    }
                    column(Batch_Quantity; "Batch Quantity")
                    {

                    }
                    column(Batch_UOM; "Batch UOM")
                    {

                    }

                    dataitem("Posted Inspect Datasheet Line"; "Posted Inspect Datasheet Line")
                    {
                        // DataItemLinkReference = "Add Batch No Table";
                        DataItemLink = "Document No." = field("Posted Inspection No.");
                        DataItemTableView = sorting("Line No.", "Document No.") order(Ascending) where("Character Type" = filter('Standard' | 'Heading')); //Begin

                        // DataItemTableView = sorting("Line No.")
                        column(Document_No_;
                        "Document No.")
                        {

                        }
                        column(Line_No_; "Line No.") { }

                        column(Normal_Value__Text_; "Normal Value (Text)")
                        {

                        }
                        column(LineDescription; Description)
                        {

                        }
                        column(QC_Test_Method; "Test Method")
                        {

                        }
                        column(Character_Type; "Character Type")
                        {

                        }
                        column(Quantity2; Quantity)
                        {

                        }
                        column(Unit_of_Measure_Code2; "Unit of Measure Code")
                        {

                        }
                        column(Batch_No_; BatchNo)
                        {

                        }
                        column(Quantity; Quantity)
                        {

                        }
                        column(Unit_of_Measure_Code; "Unit of Measure Code")
                        {

                        }


                        // column(Unit_of_Measure_Code;"Unit of Measure Code"){

                        // }
                        column(Max__Value__Num_; "Max. Value (Num)")
                        {

                        }
                        column(Min__Value__Num_; "Min. Value (Num)")
                        {

                        }
                        column(Actual_Value__Num_; "Actual Value (Num)")
                        {

                        }
                        column(Actual__Value__Text_; "Actual  Value (Text)")
                        {

                        }
                        column(Specificationtext; Specificationtext) { }
                        column(ActualValue; ActualValue[1]) { }
                        column(ActualValue2; ActualValue[2]) { }
                        column(ActualValue3; ActualValue[3]) { }
                        column(ActualValueloop; ActualValueloop) { }
                        column(BatchCaption1; BatchCaption[1]) { }
                        column(BatchCaption2; BatchCaption[2]) { }
                        column(BatchCaption3; BatchCaption[3]) { }
                        column(BatchQuantity1; BatchQuantity[1]) { }
                        column(BatchQuantity2; BatchQuantity[2]) { }
                        column(BatchQuantity3; BatchQuantity[3]) { }
                        column(BatchUOM1; BatchUOM[1]) { }
                        column(BatchUOM2; BatchUOM[2]) { }
                        column(BatchUOM3; BatchUOM[3]) { }
                        trigger OnAfterGetRecord()
                        var
                            AddBatch: Record "Add Batch No Table";
                            PostInsp: Record "Posted Inspect Datasheet Line";
                            LineNo: Integer;
                        begin
                            Clear(BatchNo);
                            // Clear(VehicleEq);
                            Clear(PrevTick);
                            clear(PrevVeh);
                            Clear(Specificationtext);
                            Clear(ActualValue);
                            if ("Max. Value (Num)" <> 0) AND ("Min. Value (Num)" <> 0) then
                                Specificationtext := Format("Min. Value (Num)") + ' - ' + Format("Max. Value (Num)")
                            else begin
                                if ("Min. Value (Num)" <> 0) then
                                    Specificationtext := Format("Min. Value (Num)") + ' ' + "Normal Value (Text)";
                                if ("Max. Value (Num)" <> 0) then
                                    Specificationtext := Format("Max. Value (Num)") + ' ' + "Normal Value (Text)";
                                // tmy adarsh // need nomal value of min and max is empty //29-4-25 
                                if ("Min. Value (Num)" = 0) and ("Max. Value (Num)" = 0) then
                                    Specificationtext := "Normal Value (Text)";
                                // tmy adarsh // need nomal value of min and max is empty //29-4-25 
                            end;
                            if "Actual Value (Num)" <> 0 then
                                ActualValue[i] := Format("Actual Value (Num)");

                            if "Actual  Value (Text)" <> '' then
                                if ActualValue[i] = '' then
                                    ActualValue[i] := "Actual  Value (Text)"
                                else
                                    ActualValue[i] += ' ' + "Actual  Value (Text)";
                            AddBatch.Reset();
                            AddBatch.SetRange("Posted Inspection No.", "Document No.");
                            if AddBatch.FindFirst() then begin
                                repeat
                                    if PrevTick <> AddBatch."Batch No." then begin
                                        if BatchNo = '' then
                                            BatchNo := AddBatch."Batch No."
                                        else
                                            BatchNo := BatchNo + '     ' + AddBatch."Batch No.";
                                    end;

                                    if PrevTick = AddBatch."Batch No." then begin
                                        if BatchNo = '' then
                                            BatchNo := AddBatch."Batch No."
                                        else
                                            BatchNo := BatchNo + '     ' + AddBatch."Batch No.";
                                    end;
                                    PrevTick := AddBatch."Batch No.";
                                // PrevVeh := AddBatch."Vehicle/Equipment No.";
                                until AddBatch.Next() = 0;
                            end;
                            BatchCaption[i] := UpperCase("Add Batch No Table"."Batch No.");
                            BatchQuantity[i] := "Add Batch No Table"."Batch Quantity";
                            BatchUOM[i] := "Add Batch No Table"."Batch UOM";
                            // "Posted Inspect Datasheet Line".SetFilter("Character Type", '=%1', "Character Type"::Standard);
                        end;
                    }

                    trigger OnAfterGetRecord()
                    var
                        AddBatch: Record "Posted Inspect Datasheet Line";
                    begin
                        Clear(BatchNo);
                        // Clear(VehicleEq);
                        Clear(PrevTick);
                        clear(PrevVeh);
                        AddBatch.Reset();
                        AddBatch.SetRange("Document No.", "Posted Inspection No.");
                        if AddBatch.FindFirst() then begin
                            repeat
                                if PrevTick <> AddBatch."Batch No." then begin
                                    if BatchNo = '' then
                                        BatchNo := AddBatch."Batch No."
                                    else
                                        BatchNo := BatchNo + '     ' + AddBatch."Batch No.";
                                end;

                                if PrevTick = AddBatch."Batch No." then begin
                                    if BatchNo = '' then
                                        BatchNo := AddBatch."Batch No."
                                    else
                                        BatchNo := BatchNo + '     ' + AddBatch."Batch No.";
                                end;
                                PrevTick := AddBatch."Batch No.";
                            // PrevVeh := AddBatch."Vehicle/Equipment No.";
                            until AddBatch.Next() = 0;
                        end;
                        i += 1;
                        if i = 4 then begin
                            i := 1;
                            Clear(BatchCaption);
                            Clear(BatchQuantity);
                            Clear(BatchUOM);
                        end;

                        if i = 1 then
                            ActualValueloop += 1;
                    end;
                }
                // dataitem("Marking Line_POC-Sales"; "Marking Line_POC-Sales") // TMY / ADARSH / 11-3-25 new marking table is used instead of this
                dataitem("POC Marking Line"; "POC Marking Line")

                {
                    DataItemLink = "No." = field("Sales Order No."), "Marking No." = field("Marking No.");
                    DataItemTableView = sorting() where("Sales Marking" = filter(<> true));
                    column(Marking_No_; "Marking No.")
                    {

                    }
                    column(Detail; Detail)
                    {

                    }
                    column(Detail_Value; Value)
                    {

                    }

                }

                dataitem("Description of Goods"; "Description of Goods")
                {
                    DataItemLink = "Call off ID" = field("Sales Call-Off ID ");

                    column(Details; Details)
                    {

                    }
                    column(Details_Value; "Details Value") { }
                }

                // tmy adarsh 22-06-24

                trigger OnAfterGetRecord()
                var
                    SalesOrder: Record "Sales Header";
                    customer: Record Customer;
                    "Country/region": Record "Country/Region";
                    Contact: Record Contact;
                    Company: Record "Company Information";
                    Blanket: Record "Sales Header";
                    Booking: Record "Booking Header_POC-Log_Shp";
                    STP: Record "Sales_Trip_Planner_POC-Log_Shp";
                begin
                    ExpBool := false;
                    ReTestBool := false;
                    // tmy adarsh 13-3-25 // need new logo in the report 
                    BlanketRspo := false;
                    Blanket.Reset();
                    Blanket.SetRange("Document Type", Blanket."Document Type"::"Blanket Order");
                    Blanket.SetRange("No.", "Blanket Sales Order No");
                    if Blanket.FindFirst() then begin
                        if Blanket.RSPO = true then
                            BlanketRspo := true;
                    end;
                    // tmy adarsh 13-3-25 // need new logo in the report 
                    if "Description of Good" = true then begin
                        STP.Reset();
                        stp.SetRange("Call-Off No.", "Sales Call-Off ID ");
                        if stp.FindFirst() then begin
                            Booking.Reset();
                            Booking.SetRange("Booking No.", STP."Booking No.");
                            if Booking.FindFirst() then
                                if Booking."Notify Party for COA/PL" = true then begin
                                    NotifyBool := true;
                                    NotifyHeading := Booking."Notify Party";
                                end;
                        end;
                    end;

                    DateHeading := WorkDate();
                    Dash := '-';
                    if Company.FindFirst() then begin
                        ManufactName := Company.Name;
                    end;

                    if "Description of Good" = true then begin
                        DescriptionBool := "Description of Good";
                    end;

                    if "Re-test Date" = '' then
                        ReTestBool := true;
                    if "Expiry Date" = '' then
                        ExpBool := true;

                    customer.Reset();
                    customer.SetRange("No.", "Customer No.");
                    if customer.FindFirst() then begin
                        CustomerName := customer.Name;
                        CustAdd1 := customer."Address";
                        CustAdd2 := customer."Address 2";
                        CustCity := customer.city;
                        CustPost := customer."Post Code";
                        CustPhone := customer."Phone No.";
                        CustFax := customer."Fax No.";
                        CustEmail := customer."E-Mail";
                        "Country/region".Reset();
                        "Country/region".SetRange(Code, customer."Country/Region Code");
                        if "Country/region".FindFirst() then
                            CustCountry := "Country/region".Name;
                    end;
                    //  Contact.SetRange("No.", customer.Contact);
                    //     if Contact.FindFirst() then begin
                    //         CustCont := Contact.Name;
                    //     end;
                    SalesOrder.Reset();
                    SalesOrder.SetRange("No.", "Sales Order No.");
                    if SalesOrder.FindFirst() then begin
                        ExterDocNo := SalesOrder."External Document No.";

                    end;
                    if Vessel = true then
                        VesselName := "Vessel Name";
                    if Isotank = true then
                        Iso := "Isotank No.";
                    if Container = true then
                        ContNo := "Container No";
                    if Vehicle = true then VehNew := "Vehicle No";
                    CoaWithoutSpec := 0;
                    CoawithTest := 0;
                    CoawithoutContainer := 0;
                    // if ("Description of Good" = false) AND ("Report Title" = '') then
                    SampleHeading := 'CERTIFICATE OF ANALYSIS';
    
                    if "Result Heading" = '' then
                        "Result Heading" := 'ANALYSIS RESULT';


                    // if ("Description of Good" = true) AND ("Report Title" = '') then
                    // SampleHeading := 'CERTIFICATE OF QUALITY';

                    if "Report Title" <> '' then
                        SampleHeading := "Report Title";

                    // else

                    if "COA without Spec" = true then
                        CoaWithoutSpec += 1;

                    if "COA with Test Method" = true then
                        CoawithTest += 1;

                    if "COA without Container No" = true then
                        CoawithoutContainer += 1;

                end;
            }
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
                group(GroupName)
                {
                    field("Description of Good"; "Description of Good")
                    {
                        ApplicationArea = All;
                        Caption = 'COA-LC';

                    }
                    field("Report Title"; "Report Title")
                    {
                        ApplicationArea = all;
                    }
                    field("Result Heading"; "Result Heading")
                    {
                        ApplicationArea = all;
                        Visible = false;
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
                    ApplicationArea = All;

                }
            }
        }
    }
    //     trigger OnPostReport()
    // var
    //     QC: Report "COA-QC VK";
    // begin
    //     QC.Run();
    // end;


    var
        NotifyBool: Boolean;
        NotifyHeading: Text[2048];
        Resultheading: Text[50];
        "Result Heading": Text[50];
        WbTicket: code[30];
        "Report Title": code[300];
        BlanketRspo: Boolean;
        // "Logo2" : blob;l
        // Dash: Text;
        DateHeading: Date;
        Dash: Text;
        PrevTick: text[50];

        PrevVeh: text[50];
        BatchNo: text[2048];
        ManufactName: text[100];
        CustPhone: text[100];
        CustFax: text[100];
        CustEmail: text[100];
        CustCont: text[100];
        DescriptionBool: Boolean;
        "Description of Good": Boolean;
        ReTestBool: Boolean;
        ExpBool: Boolean;
        VehNew: code[20];
        Iso: Code[100];
        ContNo: code[20];

        VesselName: Text[100];
        ExterDocNo: Code[100];

        CustomerName: Text[100];
        CustAdd1: Text[100];
        CustAdd2: Text[50];
        CustCity: Text[30];
        CustPost: Code[20];
        CustCountry: text[50];
        CoawithoutContainer: Integer;
        CoawithTest: Integer;
        CoaWithoutSpec: Integer;
        SampleHeading: text;
        myInt: Integer;
        QcDesc: Text[100];
        QcMax: Decimal;
        QcMin: Decimal;
        QcMethod: Text[50];
        CompName: text[100];
        Product: text[50];
        Qty: Integer;
        Contract: code[50];
        Vessel: Text[50];
        ManuFactDate: Date;
        ReTest: text[30];
        ETDNew: code[20];
        Specificationtext: Text;
        ActualValue: array[3] of Text;
        ActualValueloop: Integer;
        i: Integer;
        BatchCaption: array[3] of Text;
        BatchQuantity: array[3] of Decimal;
        BatchUOM: array[3] of Text;
}