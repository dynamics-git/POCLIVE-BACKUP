report 50008 "Update Sales Trip Planner"
{
    ApplicationArea = All;
    Caption = 'Update Sales Trip Planner';
    UsageCategory = Administration;
    ProcessingOnly = true;
    dataset
    {
        dataitem("Sales_Trip_Planner_POC-Log_Shp"; "Sales_Trip_Planner_POC-Log_Shp")
        {

            trigger OnAfterGetRecord()
            var
                SalesLine: Record "Sales Line";
            begin
                SalesShipmentHeader.Reset();
                SalesShipmentHeader.SetRange("Order No.", "Sales_Trip_Planner_POC-Log_Shp"."Sales Order No.");
                if SalesShipmentHeader.FindSet() then
                    repeat
                        SalesTripPlanner.Reset();
                        SalesTripPlanner.SetRange("Sales Order No.", "Sales_Trip_Planner_POC-Log_Shp"."Sales Order No.");
                        SalesTripPlanner.SetRange("Sales Order Line No.", "Sales_Trip_Planner_POC-Log_Shp"."Sales Order Line No.");
                        if SalesTripPlanner.FindSet() then
                            repeat
                                SalesTripPlanner."Delivered Quantity" := SalesTripPlanner."Quantity loaded";
                                SalesTripPlanner.Modify();
                            until SalesTripPlanner.Next() = 0;
                    until SalesShipmentHeader.Next() = 0;

            end;
        }
    }
    requestpage
    {
        layout
        {
            area(content)
            {
                group(GroupName)
                {
                }
            }
        }
        actions
        {
            area(processing)
            {
            }
        }
    }

    var
        SalesTripPlanner: Record "Sales_Trip_Planner_POC-Log_Shp";
        SalesShipmentHeader: Record "Sales Shipment Header";
}
