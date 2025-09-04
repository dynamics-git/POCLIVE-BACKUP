#pragma implicitwith disable
page 50056 "Transfer to Bin Line Subform"
{
    Caption = 'Transfer to Bin Line Subform';
    PageType = ListPart;
    SourceTable = "Transfer To Bin Line";
    AutoSplitKey = true;
    MultipleNewLines = true;


    layout
    {
        area(Content)
        {
            repeater(General)
            {
                field("Line No."; Rec."Line No.")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Line No. field.', Comment = '%';
                    Editable = false;
                    Visible = false;

                }
                field("Document No."; Rec."Document No.")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Document No. field.', Comment = '%';
                    Editable = false;
                    Visible = false;
                }
                field("Item No."; Rec."Item No.")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Item No. field.', Comment = '%';
                    Editable = rec."Qty. Shipped" = 0;

                    trigger OnValidate()
                    var
                        Item: Record Item;
                        UOM: Record "Item Unit of Measure";

                    begin

                        Item.Reset();
                        Item.SetRange("No.", Rec."Item No.");
                        if Item.FindFirst() then begin
                            Rec."Item Category Code" := Item."Item Category Code";
                            Rec.Description := Item.Description;
                            Rec."Description 2" := Item."Description 2";
                            rec."Net Weight" := Item."Net Weight";
                            rec."Gross Weight" := Item."Gross Weight";
                            rec."PACKED ITEM" := Item."PACKED ITEM";
                            rec."POC UOM" := Item."POC Unit of Measure";
                            // Rec."Base Unit of Measure Code" := Item."Base Unit of Measure";
                            UOM.Reset();
                            UOm.SetRange("Item No.", Item."No.");
                            if UOM.FindFirst() then begin
                                rec."Base Unit of Measure Code" := UOM.Code;
                                Rec."Unit of Measure" := UOM.Code;
                            end;
                            Rec."Base Unit of Measure Code" := Item."Base Unit of Measure";


                        end;
                    end;



                }
                field("Item Category Code"; Rec."Item Category Code")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Item Category Code field.', Comment = '%';
                    visible = false;
                    Editable = rec."Qty. Shipped" = 0;

                }
                field(Description; Rec.Description)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Description field.', Comment = '%';
                    Editable = rec."Qty. Shipped" = 0;
                }
                field("Description 2"; Rec."Description 2")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Description 2 field.', Comment = '%';
                    Visible = false;
                    Editable = rec."Qty. Shipped" = 0;
                }
                field("Transfer-from Code"; Rec."Transfer-from Code")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Transfer-from Code field.', Comment = '%';
                    Caption = 'Location';
                    Editable = false;
                }

                field("Transfer-from Bin Code"; Rec."Transfer-from Bin Code")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Transfer-from Bin Code field.', Comment = '%';
                    LookupPageId = "Bin Contents";
                    Editable = rec."Qty. Shipped" = 0;
                    trigger OnValidate()
                    var
                        TnsItemTrack: Record "Transfer Item Tracking";
                    begin
                        If Rec."Transfer-from Bin Code" = Rec."Transfer-To Bin Code" then
                            Rec.FieldError("Transfer-from Bin Code", 'Transfer- from Bin Code and Transfer-to Bin Code Can not be same.');

                        TnsItemTrack.Reset();
                        TnsItemTrack.SetRange("Document No.", rec."Document No.");
                        TnsItemTrack.SetRange("Source Line No.", rec."Line No.");
                        TnsItemTrack.SetRange("Item No.", Rec."Item No.");

                        IF TnsItemTrack.FindSet() then begin
                            Rec.FieldError("Transfer-from Bin Code", 'Trasnfer to Bin cannot change due to item tracking line exists, delete the item tracking lines in order to change the BIN'); // TMY / AYAN / 241024 / #Bug-375: Dont allow Transfer to bin change if got item tracking line, throw an error msg "Trasnfer to Bin can't change due to item tracking line exists, delete the item tracking lines in order to change the BIN" 

                        end;
                    end;
                }
                field("Transfer-To Bin Code"; Rec."Transfer-To Bin Code")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Transfer-To Bin Code field.', Comment = '%';
                    Editable = rec."Qty. Shipped" = 0;
                    trigger OnValidate()
                    begin
                        If Rec."Transfer-from Bin Code" = Rec."Transfer-To Bin Code" then
                            Rec.FieldError("Transfer-To Bin Code", 'Transfer-from Bin Code and Transfer-to Bin Code Can not be same.');
                    end;
                }
                field("Vehicle/Equipment No."; rec."Vehicle/Equipment No.")
                {
                    ApplicationArea = all;
                    Editable = rec."Qty. Shipped" = 0;
                }
                field("WB Ticket No."; Rec."WB Ticket No.")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the WB Ticket No. field.', Comment = '%';
                    Editable = rec."Qty. Shipped" = 0;

                }
                field("WB Qunatity "; Rec."WB Qunatity ")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the WB Qunatity field.', Comment = '%';
                    Editable = rec."Qty. Shipped" = 0;
                }
                field("Product Net Weight"; Rec."Net Weight")
                {
                    ApplicationArea = all;
                    Editable = rec."Qty. Shipped" = 0;
                }
                field("Product Gross Weight"; Rec."Gross Weight")
                {
                    ApplicationArea = all;
                    Editable = rec."Qty. Shipped" = 0;
                }
                field("PACKED ITEM"; Rec."PACKED ITEM")
                {
                    ApplicationArea = all;
                    Editable = rec."Qty. Shipped" = 0;
                }

                field("Unit of Measure"; Rec."Unit of Measure")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Unit of Measure field.', Comment = '%';
                    Caption = 'Unit of Measure';
                    Editable = rec."Qty. Shipped" = 0;
                }
                field("Base Unit of Measure"; Rec."Base Unit of Measure Code")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Unit of Measure field.', Comment = '%';
                    Caption = 'Base Unit of Measure';
                    Editable = false;
                    Visible = false;
                }
                field("POC UOM"; Rec."POC UOM")
                {
                    ApplicationArea = all;
                    Editable = false;
                }
                field(Quantity; Rec.Quantity)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Quantity field.', Comment = '%';
                    Editable = (Rec."Qty. Shipped" = 0) AND ((Rec."Qty. to Ship" = rec.Quantity) OR (Rec."Qty. to Ship" = 0)); //TMY / AYAN / 231024 / #Bug-375: 2. QTY column always allow to change if QTY shipped = 0, currently we are cheking if QTY to ship got value not allowing to change also add condition if QTY shipped got value then dont allow to change as well both the field = 0 then always allow to change. 

                    trigger OnValidate()
                    var
                        UOM: Record "Item Unit of Measure";
                    begin
                        //TECSA VK 14.10.2024
                        // Rec."Qty. to Ship" := Rec.Quantity;
                        // Rec."Outstanding Quantity" := Rec.Quantity;
                        // UOM.Reset();
                        // UOm.SetRange("Item No.", Rec."Item No.");
                        // UOM.SetRange(Code, Rec."Unit of Measure");
                        // if UOM.FindFirst() then begin
                        //     Rec."Quantity (Base)" := UOM."Qty. per Unit of Measure" * Rec.Quantity;
                        //     Rec."Qty. to Ship (Base)" := UOM."Qty. per Unit of Measure" * Rec.Quantity;
                        //     Rec."Outstanding Qty. (Base)" := UOM."Qty. per Unit of Measure" * Rec."Outstanding Quantity";
                        // end;
                        //TECSA VK 14.10.2024
                    end;

                }
                field("Quantity (Base)"; rec."Quantity (Base)")
                {
                    ApplicationArea = all;
                    Editable = false;
                    Visible = false;
                }
                field("Qty. to Ship"; Rec."Qty. to Ship")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Qty. to Ship field.', Comment = '%';
                    Editable = rec.Quantity > rec."Qty. Shipped";

                    //TECSA VK 14.10.2024
                    // trigger OnValidate()
                    // var
                    //     UOM: Record "Item Unit of Measure";
                    // begin

                    //     IF Rec."Qty. to Ship" > Rec.Quantity then
                    //         Rec.FieldError(Rec."Qty. to Ship", 'Qty. To Ship can not be greater than Qunatity.');
                    //     IF Rec."Qty. to Ship" > (Rec.Quantity - Rec."Qty. Shipped") then
                    //         Rec.FieldError(Rec."Qty. to Ship", 'Not enough quantity reaining.');
                    //     UOM.Reset();
                    //     UOm.SetRange("Item No.", Rec."Item No.");
                    //     UOM.SetRange(Code, Rec."Unit of Measure");
                    //     if UOM.FindFirst() then begin
                    //         Rec."Qty. to Ship (Base)" := UOM."Qty. per Unit of Measure" * Rec."Qty. to Ship";
                    //     end;

                    //     deleteItemTracking();
                    // end;
                    //TECSA VK 14.10.2024
                }
                field("Qty. to Ship (Base)"; Rec."Qty. to Ship (Base)")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Qty. to Ship (Base) field.', Comment = '%';
                    Editable = false;
                    Visible = false;
                }
                field("Qty. Shipped"; Rec."Qty. Shipped")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Qty. Shipped (Base) field.', Comment = '%';
                    Editable = false;
                    //TECSA VK 14.10.2024
                    // trigger OnValidate()
                    // var
                    //     UOM: Record "Item Unit of Measure";
                    // begin

                    //     UOM.Reset();
                    //     UOm.SetRange("Item No.", Rec."Item No.");
                    //     UOM.SetRange(Code, Rec."Unit of Measure");
                    //     if UOM.FindFirst() then begin
                    //         Rec."Qty. SHipped (Base)" := UOM."Qty. per Unit of Measure" * Rec."Qty. Shipped";
                    //     end;
                    // end;
                    //TECSA VK 14.10.2024

                }
                field("Qty. Shipped (Base)"; Rec."Qty. Shipped (Base)")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Qty. Shipped (Base) field.', Comment = '%';
                    Editable = false;
                    Visible = false;
                }

                field("Outstanding Quantity"; Rec."Outstanding Quantity")
                {
                    ApplicationArea = all;
                    Editable = false;
                    trigger OnValidate()
                    var
                        UOM: Record "Item Unit of Measure";
                    begin
                        UOM.Reset();
                        UOm.SetRange("Item No.", Rec."Item No.");
                        UOM.SetRange(Code, Rec."Unit of Measure");
                        if UOM.FindFirst() then begin
                            Rec."Outstanding Qty. (Base)" := UOM."Qty. per Unit of Measure" * Rec."Outstanding Quantity";
                        end;
                    end;
                }
                field("Outstanding Qty. (Base)"; Rec."Outstanding Qty. (Base)")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Outstanding Qty. (Base) field.', Comment = '%';
                    Editable = false;
                    Visible = false;
                }
                field("Spec ID"; Rec."Spec ID")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Spec ID field.', Comment = '%';
                    Editable = rec."Qty. Shipped" = 0;

                    trigger OnValidate()
                    begin
                        CurrPage.Update();
                        rec.Modify();
                    end;
                }
                field(Remark; Rec.Remark)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Remark field.', Comment = '%';
                }
                field("Trans Type"; rec."Trans Type")
                {
                    ApplicationArea = all;
                    Editable = rec."Qty. Shipped" = 0;
                }

                // tmy adarsh 23-1-25
                field(Closed; Rec.Closed)
                {
                    ApplicationArea = all;
                }
                // tmy adarsh 23-1-25


            }
        }

    }
    actions
    {
        area(Processing)
        {
            action("Wb Integration")
            {
                ApplicationArea = all;
                Image = ListPage;

                trigger OnAction()
                var
                    wbInt: Record "WB Integration API Table";
                begin
                    wbInt.SetFilter(Type, '=%1', '92');
                    wbInt.SetRange("DocumentNo.", rec."Document No.");
                    wbInt.SetRange("Line No.", rec."Line No.");
                    if wbInt.FindFirst() then begin
                        Page.RunModal(Page::"Wb Integration Page", wbInt);
                    end;
                end;
            }

            action("Item Tracking")
            {
                ApplicationArea = all;
                Image = ItemTracking;
                trigger OnAction()
                var
                    TnsItemTrack: Record "Transfer Item Tracking";
                    item: Record Item;
                begin
                    IF Rec."Item No." = '' then
                        Rec.FieldError("Item No.", 'Item No. is empty.');
                    IF rec."Item No." <> '' then begin //TECSA VK 11.10.2024
                        item.get(Rec."Item No.");
                        If item."Item Tracking Code" = '' then //TECSA VK 11.10.2024
                            Error('Item Tracking not required for this item.');
                    end;

                    IF Rec."Transfer-from Code" = '' then
                        Rec.FieldError("Transfer-from Code", 'Location is empty.');
                    IF Rec.Quantity = 0 then
                        Rec.FieldError(Quantity, 'Quantity is empty.');
                    IF Rec."Unit of Measure" = '' then
                        Rec.FieldError("Unit of Measure", 'Unit of Measure is empty.');
                    IF Rec."Qty. to Ship" = 0 then
                        Rec.FieldError("Qty. to Ship", 'Qty To Ship is empty.');


                    TnsItemTrack.Reset();
                    TnsItemTrack.SetRange("Document No.", rec."Document No.");
                    TnsItemTrack.SetRange("Source Line No.", rec."Line No.");
                    if TnsItemTrack.FindFirst() then
                        Page.RunModal(Page::"Transfer Item Tracking", TnsItemTrack)

                    Else begin
                        TnsItemTrack.Init();
                        // TnsItemTrack.TransferFields(rec);
                        TnsItemTrack."Document No." := rec."Document No.";
                        TnsItemTrack."Source Line No." := rec."Line No.";
                        TnsItemTrack."Item No." := rec."Item No.";
                        TnsItemTrack."Location Code" := rec."Transfer-from Code";
                        TnsItemTrack."Bin Code" := rec."Transfer-from Bin Code";
                        TnsItemTrack."Quantity" := rec."Qty. to Ship (Base)";
                        TnsItemTrack."Lot Qty" := 0;

                        TnsItemTrack.Insert();
                        Commit();
                        Page.RunModal(Page::"Transfer Item Tracking", TnsItemTrack);
                    end;


                end;
            }
        }
    }
    Var
        TrToBinHdr: Record "Transfer To Bin Header";


    trigger OnNewRecord(BelowxRec: Boolean)
    begin
        IF Rec."Transfer-from Code" = '' then begin
            TrToBinHdr.Reset();
            TrToBinHdr.SetRange("No.", Rec."Document No.");
            If TrToBinHdr.FindFirst() then
                Rec.Validate("Transfer-from Code", TrToBinHdr."Transfer-from Code");
        end;


    end;

    trigger OnModifyRecord(): Boolean
    var
        TnsItemTrack: Record "Transfer Item Tracking";
    begin
        TnsItemTrack.Reset();
        TnsItemTrack.SetRange("Document No.", rec."Document No.");
        TnsItemTrack.SetRange("Source Line No.", rec."Line No.");
        TnsItemTrack.SetRange("Item No.", Rec."Item No.");

        IF TnsItemTrack.FindSet() then begin
            // repeat
            //     IF TnsItemTrack."Item No." <> Rec."Item No." then
            //         TnsItemTrack.Delete();

            // until TnsItemTrack.Next() = 0;
            Error('Trasnfer to Bin cannot change due to item tracking line exists, delete the item tracking lines in order to change the BIN'); // TMY / AYAN / 241024 / #Bug-375: Dont allow Transfer to bin change if got item tracking line, throw an error msg "Trasnfer to Bin can't change due to item tracking line exists, delete the item tracking lines in order to change the BIN" 
            exit(false)
        end else
            exit(true);


    end;

    trigger OnDeleteRecord(): Boolean
    var
        TnsItemTrack: Record "Transfer Item Tracking";
    begin
        TnsItemTrack.Reset();
        TnsItemTrack.SetRange("Document No.", rec."Document No.");
        TnsItemTrack.SetRange("Source Line No.", rec."Line No.");

        IF TnsItemTrack.FindSet() then
            TnsItemTrack.DeleteAll();

    end;

    local procedure DeleteItemTracking()
    var
        TnsItemTrack: Record "Transfer Item Tracking";
    begin
        TnsItemTrack.Reset();
        TnsItemTrack.SetRange("Document No.", rec."Document No.");
        TnsItemTrack.SetRange("Source Line No.", rec."Line No.");

        IF TnsItemTrack.FindSet() then
            TnsItemTrack.DeleteAll();
    end;

}

#pragma implicitwith restore
