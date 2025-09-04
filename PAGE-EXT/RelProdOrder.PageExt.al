pageextension 50153 "Release Prod. Order Ext" extends "Released Production Order"
{
    layout
    {
        // Add changes to page layout here
        addbefore("Source No.")
        {
            field("Batch No."; Rec."Batch No.")
            {
                ApplicationArea = all;
                Visible = true;
                trigger OnValidate()
                var
                    ProdLine: Record "Prod. Order Line";
                begin
                    ProdLine.Reset();
                    ProdLine.SetRange("Prod. Order No.", rec."No.");
                    if ProdLine.FindFirst() then begin
                        ProdLine."Bin Code" := rec."Bin Code";
                        CurrPage.update;
                        ProdLine.Modify();
                    end;
                end;
            }

        }
        addafter("Source No.")
        {
            field("POC Prod. Journal"; Rec."POC Prod. Journal")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the value of the POC Prod. Journal field.', Comment = '%';
                Editable = false;
            }
            field("Packing Description"; Rec."Packing Description")
            {
                ApplicationArea = all;
                Editable = false;
            }

            // field("Sales Order No."; Rec."Sales Order No.")
            // {
            //     ApplicationArea = all;
            // }
        }
        addafter("Starting Date-Time")
        {
            field("Labor Downtime Hour"; Rec."Labor Downtime Hour")
            {
                ApplicationArea = all;
            }
        }
        addafter("Ending Date-Time")
        {
            // field("Labor Downtime Hour"; Rec."Labor Downtime Hour")
            // {
            //     ApplicationArea = all;
            // }
            field("Machine Downtime Hour"; Rec."Machine Downtime Hour")
            {
                ApplicationArea = all;
            }

        }

        addafter("Source No.")
        {

            field("Structure Code"; Rec."Structure Code")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the value of the Structure Code field.', Comment = '%';
            }
        }


        addafter(Posting)
        {
            group(CallOffs)
            {
                Caption = 'Call-Off Info';
                Visible = isCallOffVisable;
                field("Calloff ID"; Rec."Calloff ID")
                {
                    ApplicationArea = all;
                    Editable = false;
                }
                field("Blanket Sales Order No"; Rec."Blanket Sales Order No")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Blanket Sales Order No field.', Comment = '%';
                }
                field("Sales Order No"; Rec."Sales Order No")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Sales Order No field.', Comment = '%';
                }
                field("Spec ID"; Rec."Spec ID")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Spec ID field.', Comment = '%';
                }
            }
        }
    }


    actions
    {
        addafter(RefreshProductionOrder)
        {
            // action("AddCall-Off")
            // {
            //     Caption = 'Add Call-Off';
            //     Image = NewRow;
            //     ApplicationArea = All;
            //     Promoted = true;
            //     PromotedCategory = Process;
            //     PromotedIsBig = true;
            //     //TMY / AYAN / 270525 / adding logic for single call-off
            //     trigger OnAction()
            //     var
            //         CallOffList: Page "SalesCall-offList_POC-Log_Shp";
            //         CallOffTemp: Record "SalesCall-offHdr_POC-Log_Shp";
            //         CallOff: Record "SalesCall-offHdr_POC-Log_Shp";
            //         ExistingCallOff: Record "SalesCall-offHdr_POC-Log_Shp";
            //         ProdOrdNo: Code[20];
            //         TotalQty: Decimal;
            //     begin
            //         Rec.TestField("No.");
            //         ProdOrdNo := Rec."No.";
            //         TotalQty := 0;

            //         // Setup CallOff List for Lookup
            //         CallOffTemp.Reset();
            //         CallOffTemp.SetCurrentKey("Prod. Order No.", "Production Status");
            //         if not gMfSetup."Single Call-off/Prod" then
            //             CallOffTemp.SetFilter("Prod. Order No.", '=%1', ''); // Show only call-offs not linked to any Prod. Order
            //         CallOffList.LookupMode(true);
            //         CallOffList.SetTableView(CallOffTemp);

            //         if CallOffList.RunModal() = Action::LookupOK then begin
            //             CallOffList.SetSelectionFilter(CallOff);

            //             if gMfSetup."Single Call-off/Prod" then begin
            //                 // Check if this Production Order already has a Call-Off
            //                 ExistingCallOff.Reset();
            //                 ExistingCallOff.SetRange("Prod. Order No.", ProdOrdNo);
            //                 if ExistingCallOff.FindFirst() then begin
            //                     Message('A Call-Off is already linked to this Production Order.');
            //                     exit;
            //                 end;

            //                 // Only one call-off is allowed, link the first selected
            //                 if CallOff.FindFirst() then begin
            //                     CallOff."Prod. Order No." := ProdOrdNo;
            //                     CallOff."Production Status" := CallOff."Production Status"::InProgress;
            //                     TotalQty += CallOff.Quantity;
            //                     CallOff.Modify();

            //                     Rec.Quantity := Rec.Quantity + TotalQty;
            //                     Rec.Validate("Calloff ID", CallOff."Call-off ID");
            //                     Rec.Modify();

            //                     Message('Call-Off successfully linked to Production Order.');
            //                 end;
            //             end else begin
            //                 // Multiple Call-Offs allowed
            //                 ExistingCallOff.Reset();
            //                 ExistingCallOff.SetRange("Prod. Order No.", ProdOrdNo);

            //                 if not ExistingCallOff.FindFirst() then begin
            //                     // First time: assign Prod Order No. to all selected
            //                     if CallOff.FindFirst() then
            //                         repeat
            //                             CallOff."Prod. Order No." := ProdOrdNo;
            //                             CallOff."Production Status" := CallOff."Production Status"::InProgress;
            //                             TotalQty += CallOff.Quantity;
            //                             CallOff.Modify();
            //                         until CallOff.Next() = 0;

            //                     Rec.Quantity := Rec.Quantity + TotalQty;
            //                     Rec.Modify();

            //                     Message('The selected Call-Off(s) successfully added.');
            //                 end else begin
            //                     // Add to existing
            //                     if CallOff.FindFirst() then
            //                         repeat
            //                             CallOff."Prod. Order No." := ProdOrdNo;
            //                             CallOff."Production Status" := CallOff."Production Status"::InProgress;
            //                             TotalQty += CallOff.Quantity;
            //                             CallOff.Modify();
            //                         until CallOff.Next() = 0;

            //                     Rec.Quantity := Rec.Quantity + TotalQty;
            //                     Rec.Modify();

            //                     Message('The selected Call-Off(s) successfully added.');
            //                 end;
            //             end;
            //         end else
            //             Message('No Call-Off was selected.');
            //     end;
            // }
            action("AddCall-Off")
            {
                Caption = 'Add Call-Off';
                Image = NewRow;
                ApplicationArea = All;
                Promoted = true;
                PromotedCategory = Process;
                PromotedIsBig = true;

                trigger OnAction()
                var
                    CallOffList: Page "SalesCall-offList_POC-Log_Shp";
                    CallOffTemp: Record "SalesCall-offHdr_POC-Log_Shp";
                    CallOff: Record "SalesCall-offHdr_POC-Log_Shp";
                    ExistingCallOff: Record "SalesCall-offHdr_POC-Log_Shp";
                    SelectedCalloff: Record "Selected Prod Calloffs";
                    NewCalloffEntry: Record "Selected Prod Calloffs";
                    ProdOrdNo: Code[20];
                    TotalQty: Decimal;
                begin
                    Rec.TestField("No.");
                    ProdOrdNo := Rec."No.";
                    TotalQty := 0;

                    // Setup list of call-offs not assigned to Prod Order
                    CallOffTemp.Reset();
                    if not gMfSetup."Single Call-off/Prod" then begin
                        CallOffTemp.SetCurrentKey("Prod. Order No.", "Production Status");
                        CallOffTemp.SetFilter("Prod. Order No.", '=%1', ''); // Only available call-offs
                    end;

                    CallOffList.LookupMode(true);
                    CallOffList.SetTableView(CallOffTemp);

                    if CallOffList.RunModal() = Action::LookupOK then begin
                        CallOffList.SetSelectionFilter(CallOff);

                        if gMfSetup."Single Call-off/Prod" then begin
                            // Prevent multiple call-offs in single mode
                            if CallOff.Count > 1 then begin
                                Message('Only one Call-Off can be selected in single mode.');
                                exit;
                            end;

                            SelectedCalloff.Reset();
                            SelectedCalloff.SetRange("Prod. Order No.", ProdOrdNo);
                            if SelectedCalloff.FindFirst() then begin
                                Message('A Call-Off is already linked to this Production Order.');
                                exit;
                            end;

                            if CallOff.FindFirst() then begin
                                NewCalloffEntry.Init();
                                NewCalloffEntry."Prod. Order No." := ProdOrdNo;
                                NewCalloffEntry."Call-Off ID" := CallOff."Call-Off ID"; // Adjust as needed
                                NewCalloffEntry.Insert(true);

                                Rec.Validate("Calloff ID", CallOff."Call-off ID");
                                Rec.Validate(Quantity, CallOff.Quantity);
                                Message('Call-Off successfully added to Production Order (single mode).');
                            end;

                        end else begin
                            // Multiple call-offs allowed, update headers directly
                            ExistingCallOff.Reset();
                            ExistingCallOff.SetRange("Prod. Order No.", ProdOrdNo);

                            if CallOff.FindFirst() then
                                repeat
                                    CallOff."Prod. Order No." := ProdOrdNo;
                                    CallOff."Production Status" := CallOff."Production Status"::InProgress;
                                    TotalQty += CallOff.Quantity;
                                    CallOff.Modify();
                                until CallOff.Next() = 0;

                            Rec.Quantity := Rec.Quantity + TotalQty;
                            Rec.Modify();

                            Message('The selected Call-Off(s) successfully added.');
                        end;
                    end else
                        Message('No Call-Off was selected.');
                end;
            }

            // action("UndoCall-Off")
            // {
            //     Caption = 'UndoCall-Off';
            //     Image = NewRow;
            //     ApplicationArea = All;
            //     Promoted = true;
            //     PromotedCategory = Process;
            //     PromotedIsBig = true;

            //     trigger OnAction()
            //     begin

            //         SalesCallOff.Reset();
            //         SalesCallOff.SetRange("Prod. Order No.", Rec."No.");
            //         if SalesCallOff.findfirst() then
            //             repeat
            //                 SalesCallOff."Prod. Order No." := '';
            //                 SalesCallOff."Production Status" := SalesCallOff."Production Status"::Open;
            //                 TotalQty := SalesCallOff.Quantity;
            //                 rec.Quantity := rec.Quantity - TotalQty;
            //                 SalesCallOff.Modify();
            //             until SalesCallOff.Next() = 0;
            //         Message('All Call-offs removed!');
            //         SalesCallOff.Reset();
            //         SalesCallOff.SetRange("Prod. Order No.", Rec."No.");
            //         if SalesCallOff.FindFirst() then begin

            //             Rec.Validate(Quantity, Rec.Quantity - TotalQty);
            //             //
            //             Rec.Modify();
            //         end;
            //     end;
            // }

            action("UndoCall-Off")
            {
                Caption = 'Undo Call-Off';
                Image = NewRow;
                ApplicationArea = All;
                Promoted = true;
                PromotedCategory = Process;
                PromotedIsBig = true;

                trigger OnAction()
                var
                    SalesCallOff: Record "SalesCall-offHdr_POC-Log_Shp";
                    SelectedCalloff: Record "Selected Prod Calloffs";
                    TotalQty: Decimal;
                begin
                    if not Confirm('Quantity, Spec ID and Call-Offs will be removed. Do you want to continue?', false) then
                        exit;
                    if gMfSetup."Single Call-off/Prod" then begin
                        // Remove from Selected Prod Calloffs table
                        SelectedCalloff.Reset();
                        SelectedCalloff.SetRange("Prod. Order No.", Rec."No.");
                        if SelectedCalloff.FindSet(true) then
                            repeat
                                SelectedCalloff.Delete();
                            until SelectedCalloff.Next() = 0;

                        Rec."Calloff ID" := '';
                        Rec."Blanket Sales Order No" := '';
                        Rec."Sales Order No" := '';
                        Rec."Spec ID" := '';
                        Rec.Quantity := 0;
                        Rec.Validate("Calloff ID");
                        Rec.Validate("Spec ID");
                        Rec.Validate(Quantity);
                        Rec.Modify();

                        Message('Selected Call-Off(s) removed from custom table!');
                    end else begin
                        // Undo as per standard logic
                        SalesCallOff.Reset();
                        SalesCallOff.SetRange("Prod. Order No.", Rec."No.");
                        if SalesCallOff.FindFirst() then
                            repeat
                                SalesCallOff."Prod. Order No." := '';
                                SalesCallOff."Production Status" := SalesCallOff."Production Status"::Open;
                                TotalQty := SalesCallOff.Quantity;
                                Rec.Quantity := Rec.Quantity - TotalQty;
                                SalesCallOff.Modify();
                            until SalesCallOff.Next() = 0;

                        Message('All Call-Offs removed from Production Order!');

                        SalesCallOff.Reset();
                        SalesCallOff.SetRange("Prod. Order No.", Rec."No.");
                        if SalesCallOff.FindFirst() then begin
                            Rec.Validate(Quantity, Rec.Quantity - TotalQty);
                            Rec.Modify();
                        end;
                    end;
                end;
            }


            action("Selected Call-Off")
            {
                Caption = 'Selected Call-Off';
                Image = List;
                ApplicationArea = All;
                Promoted = true;
                PromotedCategory = Process;
                PromotedIsBig = true;

                // trigger OnAction()
                // var
                //     SCH: Record "SalesCall-offHdr_POC-Log_Shp";
                // begin
                //     SCH.Reset();
                //     SCH.SetRange("Prod. Order No.", Rec."No.");
                //     if SCH.FindSet() then
                //         Page.RunModal(50035, SCH)
                // end;
                trigger OnAction()
                var
                    SCH: Record "SalesCall-offHdr_POC-Log_Shp";
                    SPC: Record "Selected Prod Calloffs";
                begin
                    if gMfSetup."Single Call-off/Prod" then begin
                        SPC.Reset();
                        SPC.SetRange("Prod. Order No.", Rec."No.");
                        if SPC.FindSet() then
                            Page.RunModal(50087, SPC); // Custom table page
                    end else begin
                        SCH.Reset();
                        SCH.SetRange("Prod. Order No.", Rec."No.");
                        if SCH.FindSet() then
                            Page.RunModal(50035, SCH); // Original call-off header page
                    end;
                end;
            }
            action("Batch Qty")
            {
                Caption = 'Batch Qty';
                Image = Comment;
                ApplicationArea = All;
                Promoted = true;
                PromotedCategory = Process;
                PromotedIsBig = true;
                RunObject = page "Batch Qty List";
                RunPageLink = "Production Order No." = field("No.");

                // trigger OnAction()
                // var
                //     BatchQty: Record "Batch Qty";
                // begin
                //     // BatchQty.Reset();
                //     // BatchQty.SetRange("Batch No.", rec."Batch No.");
                //     // if BatchQty.FindFirst() then
                //     Page.RunModal(Page::"Batch Qty List", BatchQty);
                // end;


            }

        }



        // Add changes to page actions here

        //TMY / AYAN / Adding posted residue entry buttion
        addafter("&Warehouse Entries")
        {
            action("&Posted Residue Entries")
            {
                ApplicationArea = Warehouse;
                Caption = '&Posted Residue Entries';
                Image = BinLedger;
                RunObject = Page "Posted Residue Ledger List";
                RunPageLink = "Document No." = field("No.");
                RunPageView = sorting("Journal Template Name", "Journal Batch Name", "Document No.");
                ToolTip = 'View the history of Residue Ledger Entrys. ';
            }
        }
    }

    trigger OnOpenPage()
    begin
        isCallOffVisable := false;
        gMfSetup.Get();
        isCallOffVisable := gMfSetup."Single Call-off/Prod";

    end;

    var
        SalesCallOff: Record "SalesCall-offHdr_POC-Log_Shp";
        TotalQty: Decimal;
        isCallOffVisable: Boolean;

        gMfSetup: Record "Manufacturing Setup";
}