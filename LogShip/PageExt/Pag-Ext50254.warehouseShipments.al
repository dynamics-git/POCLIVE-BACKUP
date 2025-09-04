// TMY adarsh / 13-5-24
pageextension 50254 "WHS subform Ext" extends "Whse. Shipment Subform"
{
    layout
    {
        // Add changes to page layout here
        addafter("Qty. per Unit of Measure")
        {
            field("WB Ticket No."; rec."WB Ticket No.")
            {
                ApplicationArea = all;
            }
            field("Vehicle/Equipment No."; rec."Vehicle/Equipment No.")
            {
                ApplicationArea = all;
            }
        }
        //TMY/ AYAN / 281124 / adding fields for overshipment.
        addafter("Qty. to Ship")
        {

            field("Original Qty"; Rec."Original Qty")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the value of the Original Qty field.', Comment = '%';
                Visible = IsOverShipOn;
            }
            field(Overshiped; Rec.Overshiped)
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the value of the Overshiped field.', Comment = '%';
                Visible = IsOverShipOn;
            }
            field("Overship Qty"; Rec."Overship Qty")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the value of the Overship Qty field.', Comment = '%';
                Visible = IsOverShipOn;
            }
            field("POC WB Qty"; Rec."POC WB Qty")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the value of the POC WB Qty field.', Comment = '%';
                Visible = IsOverShipOn;
            }
            field("Cust WB Qty"; Rec."Cust WB Qty")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the value of the Cust WB Qty field.', Comment = '%';
                Visible = IsOverShipOn;
                ShowMandatory = IsCustQtyRequired;
            }

        }
    }

    actions
    {
        // Add changes to page actions here
        addafter("&Line")
        {
            action("Sales Trip Plan")
            {
                ApplicationArea = all;
                // RunObject = page "Sales Trip Planner_POC-Log_Shp";
                // RunPageLink = "Sales Order No." = field("Source No.");

                trigger OnAction()
                var
                    salesTripTable: Record "Sales_Trip_Planner_POC-Log_Shp";
                    SalesTripPage: Page "Sales Trip Planner_POC-Log_Shp";
                    salesTrip2: record "Sales_Trip_Planner_POC-Log_Shp";

                begin
                    salesTripTable.Reset();
                    salesTripTable.SetFilter("Sales Order No.", '%1', rec."Source No.");
                    page.RunModal(page::"Sales Trip Planner_POC-Log_Shp", salesTripTable);
                end;

            }
            action("Detailed Description")
            {
                ApplicationArea = all;
                Caption = 'Show Detailed Description';
                Image = ShowList;

                trigger OnAction()
                var
                    Item: Record Item;
                begin
                    Item.Reset();
                    Item.SetRange("No.", rec."Item No.");
                    if Item.FindFirst() then begin
                        Dialog.Message(Item."Detailed Description");
                    end;
                end;
            }


        }
        addafter("&Line")
        {
            group(Overshipment)
            {
                action("Update Line")
                {
                    ApplicationArea = all;
                    Visible = false;
                    trigger OnAction()
                    begin
                        Rec.UpdateOvershipmentQty();
                    end;
                }
            }
        }
    }

    var
        SalesAndRecivables: Record "Sales & Receivables Setup";
        IsOverShipOn: Boolean;

        IsCustQtyRequired: Boolean;


    local procedure CheckIsOvership()
    var
        SalesLine: Record "Sales Line";
    begin
        IsOverShipOn := false;
        SalesAndRecivables.get();
        If SalesAndRecivables."Overshipment Enable" then begin
            if Rec."Source Document" = Rec."Source Document"::"Sales Order" then
                IsOverShipOn := true
            Else
                IsOverShipOn := false;
        end Else
            IsOverShipOn := false;
    end;

    trigger OnOpenPage()
    begin
        CheckIsOvership();

    end;

    trigger OnAfterGetRecord()
    var
        Customer: Record Customer;
        SalesLine: Record "Sales Line";
    begin
        IsCustQtyRequired := false;
        // SalesLine.get(SalesLine."Document Type"::Order, Rec."Source No.", Rec."Source Line No.");
        SalesLine.SetRange("Document Type", SalesLine."Document Type"::Order);
        Salesline.SetRange("Document No.", Rec."Source No.");
        Salesline.SetRange("Line No.", Rec."Source Line No.");
        IF SalesLine.FindFirst() then begin
            If SalesLine."Sell-to Customer No." <> '' then begin
                Customer.Reset();
                Customer.SetRange("No.", SalesLine."Sell-to Customer No.");
                If Customer.FindFirst() then begin
                    If Customer."Over Shipment" then
                        IsCustQtyRequired := true
                    Else
                        IsCustQtyRequired := false;
                end;

            end;
        end;

        CheckIsOvership();

    end;


}