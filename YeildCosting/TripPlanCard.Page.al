page 50020 "Trip Plan Card"
{
    PageType = Document;
    SourceTable = "Sales Trip Plan Header";
    Caption = 'Trip Plan Card';

    layout
    {
        area(Content)
        {
            group(GroupName)
            {

                field("Code"; Rec."Code")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Code field.';
                }
                field("Booking No"; Rec."Booking No")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Booking No field.';
                    TableRelation = "Booking Header_POC-Log_Shp";
                    //Booking Line-POC-Log_Shp
                    trigger OnValidate()
                    var
                        booking: Record "Booking Header_POC-Log_Shp";
                        TripPlan: Record "Sales Trip Plan Header";

                    begin
                        checkSalesOrder();
                        // TripPlan.Reset();
                        // TripPlan.SetRange("Booking No", rec."Booking No");
                        // if TripPlan.FindFirst() then 
                        // Error('This booking No. is already used in another Trip Plan');
                        booking.Reset();
                        booking.SetRange("Booking No.", rec."Booking No");
                        if booking.FindFirst() then
                        rec."Carrier Booking No." := booking."Carrier Booking No.";
                        rec."Agent Booking No." := booking."Agent Booking No.";
                        booking."Sales Trip No." := rec.Code;
                        booking.Modify();
                        if (booking."Agent Booking No." = '') Or (booking."Carrier Booking No." = '') then Error('Agent Booking No and Carrier booking no cannot be Blank');
                    end;
                }
                field("Carrier Booking No."; Rec."Carrier Booking No.")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Carrier Booking No. field.';
                    trigger OnValidate()
                    var
                        salesTripLine: record "Sales_Trip_Planner_POC-Log_Shp";
                    begin
                        if rec."Carrier Booking No." <> '' then begin
                            salesTripLine.Reset();
                            salesTripLine.SetRange("Document No.", rec.code);
                            if salesTripLine.FindFirst() then begin
                                salesTripLine."Carrier Ref. Booking No." := rec."Carrier Booking No.";
                                salesTripLine.Modify();
                            end;
                        end;
                    end;
                }
                field("Agent Booking No."; Rec."Agent Booking No.")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Agent Booking No. field.';
                }
                field("Document Date"; Rec."Document Date")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Document Date field.';
                }

            }
            part(Lines; "Sales Trip Planner_POC-Log_Shp")
            {
                Caption = 'Trip Lines';
                ApplicationArea = All;
                Enabled = true;
                UpdatePropagation = Both;
                SubPageLink = "Document No." = field(Code), "Booking No." = field("Booking No");

            }

        }
    }

    actions
    {
        area(Processing)
        {
            action(FreightCharge)
            {
                ApplicationArea = All;
                PromotedCategory = Process;
                PromotedIsBig = true;
                Promoted = true;
                Image = CreateDocument;
                Caption = 'Create Freight Charge';
                trigger OnAction()
                Var
                    FreightHdr: Record "Freight Charge Header";
                    FreightLine: Record "Charges Sub_POC-Sales";
                    TripPlanLine: Record "Sales_Trip_Planner_POC-Log_Shp";
                    FreightCard: Page "Freight Charge";
                begin
                    //Create Auto Freight Charges
                    FreightHdr.Reset();
                    FreightHdr.SetRange(FreightHdr."Trip Plan No", Rec.Code);
                    if FreightHdr.FindFirst() then
                        Error('Freight Charge already created');
                    FreightCode := '';
                    FreightHdr.Init();
                    FreightHdr."Trip Plan No" := Rec.Code;
                    if FreightHdr.Insert(true) then begin
                        FreightCode := FreightHdr.Code;
                        TripPlanLine.Reset();
                        TripPlanLine.SetRange("Document No.", Rec.Code);
                        if TripPlanLine.FindSet() then
                            repeat
                                FreightLine.Init();
                                FreightLine."Document No." := FreightHdr.Code;
                                FreightLine."Booking No." := TripPlanLine."Booking No.";
                                FreightLine."Line No." := LineNo + 1000;
                                FreightLine."CallOff ID" := TripPlanLine."Call-Off No.";
                                FreightLine.Insert(true);
                                LineNo := FreightLine."Line No.";
                            until TripPlanLine.Next() = 0;
                        Clear(FreightCard);
                        if FreightCode <> '' then begin
                            FreightHdr.Reset();
                            FreightHdr.SetRange(Code, FreightCode);
                            FreightCard.SetTableView(FreightHdr);
                            FreightCard.Run();
                        end;
                    end;
                end;
            }
        }
    }

    var
        LineNo: Integer;
        FreightCode: Code[20];


    local procedure checkSalesOrder()
    var
        salesTripLine: Record "Sales_Trip_Planner_POC-Log_Shp";
        booking: Record "Booking Header_POC-Log_Shp";
        SalesCallOff: Record "SalesCall-offHdr_POC-Log_Shp";
        salesLine: Record "Sales Line";
        SalesHeader: Record "Sales Header";
        PaymentTerms: Record "Payment Terms";

    begin
        IF Rec."Booking No" <> '' then begin
            booking.Reset();
            booking.SetRange("Booking No.", Rec."Booking No");
            IF booking.FindFirst() then begin
                SalesCallOff.Reset();
                SalesCallOff.SetRange("Booking No.", booking."Booking No.");
                IF SalesCallOff.FindSet() then
                    repeat
                        salesLine.Reset();
                        salesLine.SetRange("Document Type", salesLine."Document Type"::Order);
                        salesLine.SetRange("Call-Off No", SalesCallOff."Call-off ID");
                        if salesLine.FindSet() then
                            repeat
                                SalesHeader.Reset();
                                SalesHeader.SetRange("No.", salesLine."Document No.");
                                IF SalesHeader.FindSet() then begin
                                    IF SalesHeader."Credit Limit Exceeded" then begin
                                        Message('Sales Order %1 Credit Limit Exceeded', SalesHeader."No.");
                                        Rec.Validate("Booking No", '');
                                    end;
                                    IF SalesHeader."Overdue Shipment" then begin
                                        Message('Sales Order %1 has overdue shipment', SalesHeader."No.");
                                        Rec.Validate("Booking No", '');
                                    end;
                                    IF SalesHeader."Payment Terms Code" <> '' then begin
                                        PaymentTerms.Reset();
                                        PaymentTerms.SetRange(Code, SalesHeader."Payment Terms Code");
                                        IF PaymentTerms.FindFirst() then begin
                                            IF PaymentTerms."LC Received" then begin
                                                IF NOT SalesHeader."LC Received" then begin
                                                    Message('LC not received in Sales Order %1.', SalesHeader."No.");
                                                    Rec.Validate("Booking No", '');
                                                end;
                                                IF (SalesHeader."LC Received") AND (SalesHeader."LC No." = '') then begin
                                                    Message('LC No. cannot be blank in Sales Order %1', SalesHeader."No.");
                                                    Rec.Validate("Booking No", '');
                                                end;
                                            end;
                                        end;
                                    end;
                                end;
                            until salesLine.Next() = 0;
                    until SalesCallOff.Next() = 0;

            end;
        end;

    end;



}