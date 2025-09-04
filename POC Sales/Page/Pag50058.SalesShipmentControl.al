page 50058 "Sales Shipment Control"
{
    Caption = 'Sales Shipment Control';
    PageType = Card;
    SourceTable = "Shipment Sales Control";
    DataCaptionFields = "Sales Order No";
    UsageCategory = Administration;
    ApplicationArea = All;
    MultipleNewLines = false;
    RefreshOnActivate = true;
    InsertAllowed = false;
    DeleteAllowed = false;



    layout
    {
        area(Content)
        {
            group(General)
            {
                Caption = 'General';

                field("Sales Order No."; Rec."Sales Order No")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the number of the estimate.';
                }
            }
            group("Shipment Control")
            {
                Caption = 'Shipment Control';

                field("Credit Limit Exceeded"; Rec."Credit Limit Exceeded")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Credit Limit Exceeded field.', Comment = '%';
                }
                field("LC Received"; Rec."LC Received")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the LC Received field.', Comment = '%';
                }
                field("LC No."; Rec."LC No.")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the LC No. field.', Comment = '%';
                    Editable = Rec."LC Received";
                }
                field("Overdue Shipment"; Rec."Overdue Shipment")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Overdue Shipment field.', Comment = '%';
                }
            }
        }
    }
    actions
    {
        area(Processing)
        {
            action("Update Sales Order")
            {
                ApplicationArea = All;
                Caption = 'Update Sales Order';
                Image = UpdateShipment;
                Promoted = true;
                PromotedIsBig = true;
                PromotedCategory = Process;
                PromotedOnly = true;

                trigger OnAction()
                begin
                    SalesHeader.Reset();
                    SalesHeader.SetRange("No.", Rec."Sales Order No");
                    IF SalesHeader.FindFirst() then begin
                        IF Rec."Credit Limit Exceeded" then
                            SalesHeader."Credit Limit Exceeded" := TRUE
                        else
                            SalesHeader."Credit Limit Exceeded" := FALSE;
                        IF Rec."LC Received" then
                            SalesHeader."LC Received" := TRUE
                        else
                            SalesHeader."LC Received" := FALSE;
                        IF Rec."LC No." <> '' then
                            SalesHeader."LC No." := Rec."LC No."
                        else
                            SalesHeader."LC No." := '';
                        IF Rec."Overdue Shipment" then
                            SalesHeader."Overdue Shipment" := TRUE
                        else
                            SalesHeader."Overdue Shipment" := FALSE;

                        SalesHeader."Control Page Update" := true;
                        SalesHeader.MODIFY();
                        Message('Sales Order updated successfully.');

                    end;
                end;

            }

            action("Show Document")
            {
                ApplicationArea = All;
                Caption = 'Show Document';
                Image = Document;
                Promoted = true;
                PromotedIsBig = true;
                PromotedCategory = Process;
                PromotedOnly = true;
                RunObject = Page "Sales Order";
                RunPageMode = View;
                RunPageLink = "No." = FIELD("Sales Order No"), "Document Type" = const(Order);
                Visible = Rec."Sales Order No" <> '';

            }

            action("Sync Order")
            {
                ApplicationArea = All;
                Caption = 'Sync Order';

                trigger OnAction()
                begin
                    // IF Rec."Sales Order No" <> '' then begin
                    //     SalesHeader.SetFilter("Document Type", '<> %1', SalesHeader."Document Type"::Quote);
                    //     SalesHeader.SetRange("No.", Rec."Sales Order No");


                    //     IF SalesHeader.FindFirst() then begin
                    //         Rec.Validate("Credit Limit Exceeded", SalesHeader."Credit Limit Exceeded");
                    //         Rec.Validate("Overdue Shipment", SalesHeader."Overdue Shipment");
                    //         Rec.Validate("LC Received", SalesHeader."LC Received");
                    //         Rec.Validate("LC No.", SalesHeader."LC No.");

                    //         Rec.MODIFY();
                    //     end;

                    // end;
                    rec.SyncDoc();


                end;
            }
        }

    }
    var
        SalesHeader: Record "Sales Header";


    // trigger OnAfterGetCurrRecord()
    // begin
    //     IF Rec."Sales Order No" <> '' then begin
    //         SalesHeader.SetFilter("Document Type", '<> %1', SalesHeader."Document Type"::Quote);
    //         SalesHeader.SetRange("No.", Rec."Sales Order No");


    //         IF SalesHeader.FindFirst() then begin
    //             Rec.Validate("Credit Limit Exceeded", SalesHeader."Credit Limit Exceeded");
    //             Rec.Validate("Overdue Shipment", SalesHeader."Overdue Shipment");
    //             Rec.Validate("LC Received", SalesHeader."LC Received");
    //             Rec.Validate("LC No.", SalesHeader."LC No.");

    //             Rec.MODIFY();
    //         end;

    //     end;


    // end;

    trigger OnOpenPage()
    var
        SalesShipControl: Record "Shipment Sales Control";
    begin
        SalesShipControl.DeleteAll();

        SalesShipControl.Reset();
        SalesHeader.Reset();
        SalesHeader.FindLast();
        IF Not SalesShipControl.FindFirst() then begin
            SalesShipControl.Init();
            SalesShipControl.Validate("Sales Order No", SalesHeader."No.");
            SalesShipControl.Validate("Document Type", SalesShipControl."Document Type"::Order);
            SalesShipControl.Validate("Credit Limit Exceeded", SalesHeader."Credit Limit Exceeded");
            SalesShipControl.Validate("LC Received", SalesHeader."LC Received");
            SalesShipControl.Validate("Overdue Shipment", SalesHeader."Overdue Shipment");
            SalesShipControl.Validate("LC No.", SalesHeader."LC No.");
            SalesShipControl.Insert();
        end
        Else begin
            Rec := SalesShipControl;
            Commit();
        end;


    end;

}
