report 50054 "Shipping File Front Page"
{
    UsageCategory = Administration;
    Caption = 'Shipping File Front Page';
    ApplicationArea = All;
    DefaultLayout = RDLC;
    RDLCLayout = './src/RDLC/ShipmentReportCopy.rdlc';

    PreviewMode = PrintLayout;
    UseRequestPage = true;

    dataset
    {
        dataitem("Booking Header_POC-Log_Shp"; "Booking Header_POC-Log_Shp")
        {
            column(Booking_No_; "Booking No.")
            {

            }
            column(Number_of_Equipment; "Number of Equipment")
            {

            }
            column(Equipment_Type; "Equipment Type")
            {

            }

            column(Carrier_Booking_No_; "Carrier Booking No.")
            {

            }
            column(Agent_Booking_No_; "Agent Booking No.")
            {

            }
            column(Carrier_; "Carrier ")
            {

            }
            column(Agent_; "Agent ")
            {

            }
            // column(Customer_PO; "Customer PO")
            // {

            // }
            column(Final_Destination; "Final Destination")
            {

            }

            column(Feeder_Vessel; "Feeder Vessel")
            {

            }
            column(Mother_Vessel; "Mother Vessel")
            {

            }
            column(Vessel_Closing; "Vessel Closing")
            {

            }
            column(SI_Cut_off; "SI Cut-off")
            {

            }
            column(BL_AMS_ENS_Cut_off; "BL/AMS/ENS Cut-off")
            {

            }
            column(VGM_Cut_off; "VGM Cut-off")
            {

            }
            column(DG; DG)
            {

            }
            column(PaymentCaption; PaymentCaption)
            {

            }
            column(CalloffNo; CalloffNo)
            {

            }
            column(SorderNo; SorderNo)
            {

            }
            column(Surveyor_Description; "Surveyor Description")
            {

            }
            column(PaymentDate; PaymentDate)
            {

            }
            column(BlankOrd; BlankOrd)
            {

            }
            column(EXP; EXP)
            {

            }
            column(LSD; LSD)
            {

            }
            column(LSDValue; LSDValue)
            {

            }
            column(PaymentDesc; PaymentDesc)
            {

            }
            column(ShipDesc; ShipDesc)
            {

            }
            column(Port_of_Loading; "Port of Loading")
            {

            }
            column(ETA_Port_of_Loading; "ETA Port of Loading")
            {

            }
            column(Duration; Duration1)
            {

            }
            column(NewDate; NewDate)
            {

            }
            column(SampleBool; SampleBool)
            {

            }
            column(Sample_Details; "Sample Details")
            {

            }
            column(Total_No__of_Equipments_Trips; "Total No. of Equipments/Trips")
            {

            }
            // tmy // adarsh //19-01-25
            column(Final_Destination_Description; "Final Destination Description") { }
            column(Port_of_Discharge; "Port of Discharge") { }
            column(Port_of_Discharge_Description; "Port of Discharge Description") { }
            column(PortCountName; PortCountName) { }
            column(PortFinalName; PortFinalName) { }
            // tmy // adarsh //19-01-25
            column(Shipment_Method_Code; "Shipping Method")
            {

            }
            column(Incoterm_Destination; IncoDest)
            {

            }


            dataitem("SalesCall-offHdr_POC-Log_Shp"; "SalesCall-offHdr_POC-Log_Shp")
            {
                DataItemLinkReference = "Booking Header_POC-Log_Shp";
                DataItemLink = "Booking No." = field("Booking No.");
                DataItemTableView = sorting("Sales Order No.") order(ascending);

                // column(Sales_Order_No_; "Sales Order No.")
                // {

                // }
                // column(Call_off_ID; "Call-off ID")
                // {

                // }
                column(Booking_No_2; "Booking No.")
                {

                }

                column(Quantity; Quantity)
                {

                }
                column(Customer_PO; "Customer PO")
                {

                }
                column(Description; ItmDesc)
                {

                }
                column(Packing_Description; "Packing Description")
                {

                }
                column(Customer_Name; "Customer Name")
                {

                }

                column(CustName; CustName)
                {
                    // TMY // ADARSH // need the value from customer card instead of Boooking Header//
                }

                column(Payment_Terms; "Payment Terms")
                {

                }
                column(Contract_No_; "Contract No.")
                {

                }
                column(Unit_of_Measure_Code; "Unit of Measure Code")
                {

                }
                column(Sales_Order_No_; "Sales Order No.")
                {

                }
                column(Contract_Blanket_Order_No_; "Contract/Blanket Order No.")
                {

                }
                column(Call_off_ID; "Call-off ID")
                {

                }
                column(Sno; Sno)
                {

                }
                column(Bsno; Bsno)
                {

                }
                column(CSno; CSno)
                {

                }
                column(Psno; Psno)
                {

                }
                column(Qsno; Qsno)
                {

                }
                column(Custno; Custno)
                {

                }
                column(ItemDescription; ItemDescription)
                {

                }

                column(Incoterm_Year; "Incoterm Year")
                {

                }


                // column(Shipment_Method_Code; "Shipment Method Code")
                // {

                // }

                trigger OnAfterGetRecord()
                var
                    items: Record Item;
                    Dimension: record "Default Dimension";
                    DimensionValue: Record "Dimension Value";
                    portList: Record "Port_POC-Log_Shp";
                    paymentTerms: Record "Payment Terms";
                    NewSales: code[20];
                    prevNo: Integer;
                    nextNo: Integer;
                    Country: Record "Country/Region";


                begin
                    // NewSales := '';
                    if "Sales Order No." <> '' then Sno += 1;
                    // NewSales := "Sales Order No.";
                    if ("Contract/Blanket Order No." <> '') then
                        Bsno += 1;
                    // if "Contract/Blanket Order No." = '' then CurrReport.Skip();
                    if "Call-off ID" <> '' then CSno += 1;
                    if Quantity <> 0 then Qsno += 1;
                    if "Packing Description" <> '' then PSno += 1;
                    if "Customer PO" <> '' then Custno += 1;

                    Dimension.Reset();
                    Dimension.SetRange("No.", "Item No. ");
                    if Dimension.FindFirst() then begin
                        DimensionValue.Reset();
                        DimensionValue.SetRange(Code, Dimension."Dimension Value Code");
                        if DimensionValue.FindFirst() then
                            // if DimensionValue.get(Dimension."Dimension Value Code") then
                            ItemDescription := DimensionValue.Name;
                    end;
                    items.Reset();
                    items.SetRange("No.", "Item No. ");
                    if items.FindFirst() then begin
                        ItmDesc := items.Description;
                    end;


                end;
                // if paymentTerms.get(pay) then begin
                //     PaymentTermName := paymentTerms.Description;
                // end;
                // end;



            }
            trigger OnAfterGetRecord()
            var
                SalesCalloff: Record "SalesCall-offHdr_POC-Log_Shp";
                PaymentTerms: Record "Payment Terms";
                Shipping: Record "Shipment Method";
                Customer: Record Customer;
                portList: Record "Port_POC-Log_Shp";
                Country: Record "Country/Region";
                portList2: Record "Port_POC-Log_Shp";
                Country2: Record "Country/Region";
            begin
                portList.Reset();
                portList.SetRange(Code, "Port of Discharge");
                if portList.FindFirst() then begin
                    Country.Reset();
                    Country.SetRange(Code, portList.Country);
                    if Country.FindFirst() then
                        PortCountName := Country.Name;
                end;
                portList.Reset();
                portList.SetRange(Code, "Incoterm Destination");
                if portList.FindFirst() then begin
                        incoDest := portList.Description;
                end;
                portList2.Reset();
                portList2.SetRange(Code, "Final Destination");
                if portList2.FindFirst() then begin
                    Country2.Reset();
                    Country2.SetRange(Code, portList2.Country);
                    if Country2.FindFirst() then
                        PortFinalName := Country2.Name;
                end;
                NewDate := DT2Date("Vessel Closing");

                if NewDate <> 0D then
                    NewDate := NewDate - 3;
                // Duration1 := 3;
                // Duration2 := 3;
                // Duration3 := 3;

                // // LTO := system.CreateDateTime(Today, Time);
                // LTO := "Vessel Closing" - Duration1 - Duration2 - Duration3;
                // // LTO := LTO - "Vessel Closing";
                // Message('Date is %1', LTO);
                // Testing TMY Adarsh 21-11-24

                // TMY // ADARSH // need the value from customer card instead of Boooking Header//
                if "Sample Request" = true then
                    SampleBool := "Sample Request";
                Customer.Reset();
                Customer.SetRange("No.", "Customer No.");
                if Customer.FindFirst() then
                    CustName := Customer.Name;
                // TMY // ADARSH // need the value from customer card instead of Boooking Header//

                Shipping.Reset();
                Shipping.SetRange(Code, "Shipping Method");
                if Shipping.FindFirst() then begin
                    ShipDesc := Shipping.Description;
                end;
                PaymentTerms.Reset();
                PaymentTerms.SetRange(Code, "Payment Terms");
                if PaymentTerms.FindFirst() then begin
                    PaymentDesc := PaymentTerms.Description;
                end;
                LSDValue := false;
                if "Booking Header_POC-Log_Shp"."Dangerous Goods" = true then
                    DG := 'DG';
                if ("Payment Status " = "Payment Status "::"Payment Received") or ("Payment Status " = "Payment Status "::"Pending Payment") then begin
                    PaymentCaption := 'PAYMENT RECEIVED:';
                    PaymentDate := "Payment Received Date";
                end;

                if ("Payment Status " = "Payment Status "::"LC Received") Or ("Payment Status " = "Payment Status "::"Pending LC") then begin
                    LSDValue := true;
                end;
                // Testing TMY Adarsh 21-11-24

                // Clear(CalloffNo);
                // Clear(SorderNo);
                // Clear(PrevCall);
                // clear(PrevOrder);
                // // ThreeDay := '<-3D>';
                // // System.calc('<-3CD>', "Vessel Closing");
                // // "Vessel Closing" := "Vessel Closing" - ThreeDay;
                // // Clear(LotQuantity);
                // SalesCalloff.Reset();
                // SalesCalloff.SetRange("Booking No.", "Booking No.");
                // // SalesCalloff.SetFilter("Lot No.", '<>%1', '');
                // // SalesCalloff.SetRange(EntryNo, "Label Header".EntryNo);
                // if SalesCalloff.FindSet() then begin
                //     repeat
                //         // if "WBTicket No" <> '' then
                //         //     "WBTicket No" := SalesCalloff."WB Ticket No." + ':' + Format(SalesCalloff."WB Ticket No.");

                //         if PrevOrder <> SalesCalloff."Sales Order No." then begin
                //             if SorderNo = '' then
                //                 SorderNo := '•' + SalesCalloff."Sales Order No."
                //             else
                //                 SorderNo := SorderNo + '•' + SalesCalloff."Sales Order No.";
                //         end;
                //         if PrevOrder = SalesCalloff."Sales Order No." then begin
                //             if SorderNo = '' then
                //                 SorderNo := SalesCalloff."Sales Order No."
                //             else
                //                 SorderNo := SorderNo + '•' + SalesCalloff."Sales Order No.";
                //         end;





                //         if PrevCall <> SalesCalloff."Call-off ID" then begin
                //             if CalloffNo = '' then
                //                 CalloffNo := '•' + SalesCalloff."Call-off ID"
                //             else
                //                 CalloffNo := CalloffNo + '•' + SalesCalloff."Call-off ID";
                //         end;
                //         if PrevCall = SalesCalloff."Call-off ID" then begin
                //             if CalloffNo = '' then
                //                 CalloffNo := ' •  ' + SalesCalloff."Call-off ID"
                //             else
                //                 CalloffNo := CalloffNo + '•' + SalesCalloff."Call-off ID";

                //         end;




                //         if PrevBlank <> SalesCalloff."Contract/Blanket Order No." then begin
                //             if BlankOrd = '' then
                //                 BlankOrd := '•' + SalesCalloff."Contract/Blanket Order No."
                //             else
                //                 BlankOrd := BlankOrd + '•' + SalesCalloff."Contract/Blanket Order No.";
                //         end;

                //         if PrevBlank = SalesCalloff."Contract/Blanket Order No." then begin
                //             if BlankOrd = '' then
                //                 BlankOrd := '•' + SalesCalloff."Contract/Blanket Order No."
                //             else
                //                 BlankOrd := BlankOrd + '•' + SalesCalloff."Contract/Blanket Order No.";
                //         end;
                //         PrevCall := SalesCalloff."Call-off ID";
                //         PrevOrder := SalesCalloff."Sales Order No.";
                //         PrevBlank := SalesCalloff."Contract/Blanket Order No.";
                //     until SalesCalloff.Next() = 0;
                // end;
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

    // rendering
    // {
    //     layout(LayoutName)
    //     {
    //         Type = Excel;
    //         LayoutFile = 'mySpreadsheet.xlsx';
    //     }
    // }

    var
        PortFinalName: Text[50];
        PortCountName: Text[50];
        ItmDesc: text[100];
        Custno: Integer;
        SampleBool: Boolean;
        IncoDest: Text[50];
        ItemDescription2: text[50];
        ItemDescription: text[200];
        CustName: Text[100];
        NewDate: Date;

        Psno: Integer;
        Qsno: Integer;
        Bsno: Integer;
        CSno: Integer;
        Sno: Integer;

        PaymentDate: date;
        Duration1: Duration;
        Duration2: Duration;

        Duration3: Duration;

        LTO: DateTime;
        ShipDesc: Text[100];
        ThreeDay: DateTime;
        PaymentDesc: Text[100];
        PrevBlank: code[20];
        BlankOrd: code[1024];
        LSDValue: Boolean;
        CalloffNo: code[1024];
        PrevCall: code[20];
        SorderNo: code[1024];
        PrevOrder: code[20];
        PaymentCaption: Text[30];
        DG: Text[5];
        myInt: Integer;
}