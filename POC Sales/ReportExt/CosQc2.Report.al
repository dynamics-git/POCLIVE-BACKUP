report 50810 "COA-QC 2"
{
    Caption = 'COA-QC 2';
    PreviewMode = PrintLayout;
    ApplicationArea = All;
    UsageCategory = ReportsAndAnalysis;
    DefaultLayout = RDLC;
    RDLCLayout = './src/RDLC/CosQc2.rdlc';


    dataset
    {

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
            column(Quantity; Quantity)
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
            // tmy adarsh 22-06-24

            column(ReTestBool; ReTestBool)
            {

            }
            column(ExpBool; ExpBool)
            {

            }


            dataitem("Posted Inspect Datasheet Line"; "Posted Inspect Datasheet Line")
            {
                DataItemLinkReference = "Inspection Datasheet Header";
                DataItemLink = "Inspection Doc no." = field("No.");
                column(Document_No_2; "Document No.")
                {

                }
                column(LineDescription; Description)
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

                dataitem("Add Batch No Table"; "Add Batch No Table")

                {
                    DataItemLink = "Posted Inspection No." = field("Document No.");
                    RequestFilterFields = "Document No.";
                    DataItemTableView = SORTING("Document No.", "Line No.");


                    column(Batch_Quantity; "Batch Quantity")
                    {

                    }

                    // column(ActualBatchNum; ActualBatchNum)
                    // {

                    // }


                    // trigger OnAfterGetRecord()
                    // var
                    //     postedLine: Record "Posted Inspect Datasheet Line";
                    // begin
                    //     postedLine.Reset();
                    //     postedLine.SetFilter("Character Code", '<>%1', '');
                    //     postedLine.SetRange("Document No.", "Posted Inspection No.");
                    //     if postedLine.FindFirst() then begin
                    //         repeat
                    //         ActualBatchNum := postedLine."Actual Value (Num)";
                    //         until postedLine.Next() = 0;
                    //     end;
                    // end;



                }




                // dataitem("Posted Inspect DatasheetHeader"; "Posted Inspect DatasheetHeader")
                // {
                //     DataItemLink = "Inspection Data Sheet No." = field("Document No.");
                //     DataItemLinkReference = "Inspection Datasheet Line";
                //     dataitem("Posted Inspect Datasheet Line"; "Posted Inspect Datasheet Line")
                //     {
                //         DataItemLinkReference = "Posted Inspect DatasheetHeader";
                //         DataItemLink = "Document No." = field("No.");
                //         dataitem("Add Batch No Table"; "Add Batch No Table")
                //         {
                //             DataItemLinkReference = "Posted Inspect Datasheet Line";
                //             DataItemLink = "Posted Inspection No." = field("Document No.");

                //             // column(bat)
                //             trigger OnAfterGetRecord()
                //             begin

                //             end;
                //         }
                //         trigger OnAfterGetRecord()
                //         var
                //             AddBatchLine: Record "Add Batch No Table";
                //         begin
                //             AddBatchLine.Reset();
                //             AddBatchLine.SetRange("Inspection No.", "Document No.");
                //             if AddBatchLine.FindFirst() then begin
                //                 ActualBatchNum := "Actual Value (Num)";
                //             end
                //         end;
                //     }
                // }
            }

            // tmy adarsh 22-06-24

            trigger OnAfterGetRecord()
            var
                SalesOrder: Record "Sales Header";
                customer: Record Customer;
                "Country/region": Record "Country/Region";
            begin
                if "Re-test Date" = '' then
                    ReTestBool := true;
                if "Expiry Date" = '' then
                    ExpBool := true;
                // if "Sales Order No." = '' then Error('Sales Order No cannot be Blank');
                SalesOrder.Reset();
                SalesOrder.SetRange("No.", "Sales Order No.");
                if SalesOrder.FindFirst() then begin
                    ExterDocNo := SalesOrder."External Document No.";

                    customer.Reset();
                    customer.SetRange("No.", SalesOrder."Sell-to Customer No.");
                    if customer.FindFirst() then
                        CustomerName := customer.Name;
                    CustAdd1 := customer."Address 2";
                    CustCity := customer.city;
                    CustPost := customer."Post Code";
                    "Country/region".Reset();
                    "Country/region".SetRange(Code, customer."Country/Region Code");
                    if "Country/region".FindFirst() then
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
                    SampleHeading := 'CERTIFICATION OF ANALYSIS';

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
        ActualBatchNum: Decimal;
        ReTestBool: Boolean;
        ExpBool: Boolean;
        VehNew: code[20];
        Iso: Code[20];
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
}