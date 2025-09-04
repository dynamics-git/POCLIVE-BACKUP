report 50052 "Call off information"
{
    Caption = 'Call off information';
    RDLCLayout = './src/RDLC/CallOffInfo.rdlc';
    DefaultLayout = RDLC;
    PreviewMode = PrintLayout;
    ApplicationArea = All;
    UsageCategory = ReportsAndAnalysis;

    dataset
    {
        dataitem("Booking Header_POC-Log_Shp"; "Booking Header_POC-Log_Shp")
        {
            // column(Booking_No_; "Booking No.")
            // {

            // }

            // column(Number_of_Equipment; "Number of Equipment")
            // {

            // }
            column(CustName; CustName)
            {

            }
            column(Booking_No_; "Booking No.")
            {

            }

            column(Freight_Cost; "Freight Costing (per Eqpmnt)")
            {

            }
            dataitem("SalesCall-offHdr_POC-Log_Shp"; "SalesCall-offHdr_POC-Log_Shp")
            {
                DataItemLink = "Booking No." = field("Booking No.");
                column(Call_off_ID; "Call-off ID")
                {

                }
                column(Sales_PIC; "Sales PIC")
                {

                }
                column(Sales_Order_No_; "Sales Order No.")
                {

                }

                column(Lot_No_; "Lot No.")
                {

                }
                column(Customer_PO; "Customer PO")
                {

                }
                column(Description; Description)
                {

                }
                column(Product; Description)
                {

                }
                column(Quantity; Quantity)
                {

                }
                column(Equipment_Type; "Equipment Type")
                {

                }
                column(Number_of_Equipment; "Number of Equipment")
                {

                }
                column(Shipment_Method_Code; "Shipment Method Code")
                {

                }
                column(Incoterm_Destination; "Incoterm Destination")
                {

                }
                column(Cust_Requested_Delivery_Date; "Cust Requested Delivery Date")
                {

                }
                column(Cust_Requested_Arrival_Date; "Cust Requested Arrival Date")
                {

                }
                column(Packing_Types; "Packing Types")
                {

                }
                column(Packing_Description; "Packing Description")
                {

                }
                column(Payment_Terms; "Payment Terms")
                {

                }
                column(Remarks_for_Shipping; "Remarks for Shipping")
                {

                }
                column(Remarks_for_Logistic; "Remarks for Logistic")
                {

                }
                column(Unit_of_Measure_Code; "Unit of Measure Code")
                {

                }

                column(Ocean_Freight; "Freight Costing")
                {

                }
                column(Contract_Blanket_Order_No_; "Contract/Blanket Order No.")
                {

                }




            }
            trigger OnAfterGetRecord()
            var
                Cust: Record Customer;
            begin
                Cust.Reset();
                cust.SetRange("No.", "Customer No.");
                if Cust.FindFirst() then
                    CustName := Cust.Name;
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
        CustName: Text[100];
        myInt: Integer;
}