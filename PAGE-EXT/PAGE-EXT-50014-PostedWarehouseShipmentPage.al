pageextension 50048 "Posted whs ship page ext" extends "Posted Whse. Shipment Subform"
{
    layout
    {
        // Add changes to page layout here
        addafter("Unit of Measure Code")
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
        addafter(Quantity)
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
            }

        }
    }

    actions
    {
        // Add changes to page actions here
        addafter("&Line")
        {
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

    }

    var
        myInt: Integer;

        //TMY/ AYAN / 281124 / adding fields for overshipment.
        SalesAndRecivables: Record "Sales & Receivables Setup";
        IsOverShipOn: Boolean;

    trigger OnOpenPage()
    begin
        IsOverShipOn := false;
        SalesAndRecivables.get();
        If SalesAndRecivables."Overshipment Enable" then IsOverShipOn := true Else IsOverShipOn := false;
    end;
}