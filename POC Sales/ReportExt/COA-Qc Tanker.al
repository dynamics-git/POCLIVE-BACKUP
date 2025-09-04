report 50812 "COA-QC Tanker"
{
    Caption = 'COA-QC Tanker';
    PreviewMode = PrintLayout;
    ApplicationArea = All;
    UsageCategory = ReportsAndAnalysis;
    DefaultLayout = RDLC;
    RDLCLayout = './src/RDLC/Cos Tanker.rdl';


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
                DataItemTableView = SORTING("No.");
                column(CompName; CompName)
                {

                }
                column(No_; "No.")
                {

                }
                column(Product; "Item Description")
                {

                }
                column(Quantity; "Quantity Loaded")
                {

                }
                column(Contract_No; "Sales Order No.")
                {

                }
                column(Vessel_Name; VesselName)
                {

                }
                column(ETD; ETD)
                {

                }
                column(Manufacturing_Date; "Manufacturing Date")
                {

                }
                // hide when boolean is fasle (qc test method)
                column(COA_with_Test_Method; "COA with Test Method") { }
                // hide when boolean is fasle (qc test method)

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
                column(CoawithTest; CoawithTest)
                {

                }
                column(Container_No; "ContNo")
                {

                }
                column(Batch_No_; "Batch No.")
                {

                }
                column(CoawithoutContainer; CoawithoutContainer)
                {

                }
                column(Sales_Order_No_; "Blanket Sales Order No")
                {

                }
                column(Vehicle_No; "VehNew")
                {

                }
                column(Quantity_Loaded; "Quantity Loaded")
                {

                }
                column(Isotank_No_; "Isotank No.")
                {

                }
                column(Isotank; Isotank)
                {

                }
                column(Container; Container)
                {

                }
                column(Vessel; Vessel)
                {

                }
                column(Vehicle; Vehicle)
                {

                }
                column(ExterDocNo; "Customer PO No.")
                {

                }
                column(Unit_of_Measure_Code; "Unit of Measure Code")
                {

                }

                column(Approved_by; "Approved by")
                {

                }


                column(Expiry_Date; "Expiry Date")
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
                column(CustPhone; CustPhone) { }
                column(CustFax; CustFax) { }
                column(CustEmail; CustEmail) { }
                // tmy adarsh 22-06-24

                column(ReTestBool; ReTestBool)
                {

                }
                column(ExpBool; ExpBool)
                {

                }
                column(Dash; Dash)
                {

                }
                column(DateHeading; DateHeading)
                {

                }
                column(Remark; Remark) { }
                column(Chemist; Chemist) { }
                column(BlanketRspo; BlanketRspo) { }


                dataitem("Inspection Datasheet Line"; "Inspection Datasheet Line")
                {
                    DataItemLinkReference = "Inspection Datasheet Header";
                    DataItemLink = "Document No." = field("No.");
                    // DataItemTableView = sorting("Document No.") where("Character Type" = filter(= 'Standard' | 'Heading'));


                    column(Document_No_; "Document No.")
                    {

                    }
                    column(LineDescription; Description)
                    {

                    }

                    column(Line_No_; "Line No.")
                    {

                    }
                    column(Character_Type; "Character Type")
                    {

                    }
                    column(QC_Test_Method; "Test Method")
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
                    column(Normal_Value__Text_; "Normal Value (Text)")
                    {

                    }
                    column(Specificationtext; Specificationtext) { }
                    column(ActualValue; ActualValue) { }

                    trigger OnAfterGetRecord()
                    begin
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
                            ActualValue := Format("Actual Value (Num)");

                        if "Actual  Value (Text)" <> '' then
                            if ActualValue = '' then
                                ActualValue := "Actual  Value (Text)"
                            else
                                ActualValue += ' ' + "Actual  Value (Text)";
                    end;
                }

                // tmy adarsh 22-06-24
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

                trigger OnAfterGetRecord()
                var
                    SalesOrder: Record "Sales Header";
                    customer: Record Customer;
                    "Country/region": Record "Country/Region";
                    Blanket: Record "Sales Header";

                begin
                    // tmy / adarsh // requested rspo logo for tanker report as well / 17-7-25
                    BlanketRspo := false;
                    Blanket.Reset();
                    Blanket.SetRange("Document Type", Blanket."Document Type"::"Blanket Order");
                    Blanket.SetRange("No.", "Blanket Sales Order No");
                    if Blanket.FindFirst() then begin
                        if Blanket.RSPO = true then
                            BlanketRspo := true;
                    end;
                    // tmy / adarsh // requested rspo logo for tanker report as well / 17-7-25

                    DateHeading := WorkDate();
                    Dash := '-';
                    if "Re-test Date" = '' then
                        ReTestBool := true;
                    if "Expiry Date" = '' then
                        ExpBool := true;
                    // if "Sales Order No." = '' then Error('Sales Order No cannot be Blank');
                    SalesOrder.Reset();
                    SalesOrder.SetRange("No.", "Sales Order No.");
                    if SalesOrder.FindFirst() then begin
                        ExterDocNo := SalesOrder."External Document No.";
                    end;
                    customer.Reset();
                    customer.SetRange("No.", "Customer No.");
                    if customer.FindFirst() then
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
                    if "Country/region".FindFirst() then begin
                        CustCountry := "Country/region".Name;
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
                    if Sample = true then
                        SampleHeading := 'SAMPLE OF NO COMMERCIAL VALUE.'

                    else
                        SampleHeading := 'CERTIFICATE OF ANALYSIS';

                    if "COA without Spec" = true then
                        CoaWithoutSpec += 1;

                    if "COA with Test Method" = true then
                        CoawithTest += 1;

                    if "COA without Container No" = true then
                        CoawithoutContainer += 1;

                end;

                // tmy adarsh 22-06-24




                // trigger OnAfterGetRecord()
                // var
                //     InspectDataheader: Record "Inspection Datasheet Header";
                //     compinfo: Record "Company Information";
                // begin
                //     InspectDataheader.Reset();
                //     InspectDataheader.SetRange("No.", "No.");
                //     if InspectDataheader.FindFirst() then begin
                //         repeat
                //             Product := InspectDataheader."Item Description";
                //             Qty := InspectDataheader.Quantity;
                //             Contract := InspectDataheader."Container No";
                //             Vessel := InspectDataheader."Vessel Name";
                //             ManuFactDate := InspectDataheader."Manufacturing Date";
                //             ReTest := InspectDataheader."Re-test Date";
                //             ETDNew := InspectDataheader.ETD;

                //         until InspectDataheader.Next() = 0;
                //     end;
                //     compinfo.get();
                //     CompName := compinfo.Name;
                // end;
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
                    // field(Name; SourceExpression)
                    // {
                    //     ApplicationArea = All;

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
                    ApplicationArea = All;

                }
            }
        }
    }


    var
        BlanketRspo: Boolean;
        CustPhone: text[100];
        CustFax: text[100];
        CustEmail: text[100];
        DateHeading: Date;
        Dash: Text;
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
        ActualValue: Text;
}