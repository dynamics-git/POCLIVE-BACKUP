page 50012 "Monthly Cost Sheets"
{
    ApplicationArea = All;
    Caption = 'Monthly Cost Sheets';
    PageType = List;
    SourceTable = "Monthly Cost Sheet Line";
    UsageCategory = Administration;
    MultipleNewLines = true;
    AutoSplitKey = true;
    DelayedInsert = true;
    // CardPageId = "Cost Sheet";
    layout
    {
        area(content)
        {
            group(Generals)
            {
                Visible = false;
                field(DocumentFilter; DocumentFilter)
                {
                    Caption = 'Cost Sheet No.';
                    ApplicationArea = All;
                }
                field(StartDateFilter; StartDateFilter)
                {
                    Caption = 'Start Date';
                    ApplicationArea = All;
                }
                field(EndDateFilter; EndDateFilter)
                {
                    Caption = 'End Date';
                    ApplicationArea = All;
                }
            }
            repeater(General)
            {
                field("Document No."; Rec."Document No.")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Document No. field.';
                }
                field("Item No."; Rec."Item No.")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Item No. field.';
                }
                field("Item Name"; Rec."Item Name")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Item Name field.';
                }
                field("Output Type"; Rec."Output Type")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Output Type field.';
                }
                field("Mfg UOM"; Rec."Mfg UOM")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Mfg UOM field.';
                }
                field("Yield %"; Rec."Yield %")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Yield % field.';
                }
                field("Costing %"; Rec."Costing %")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Costing % field.';
                    trigger OnValidate()
                    begin
                        Rec."Calculated Cost" := Rec."Costing %";
                        Rec.Modify();

                    end;
                }
                field("Sales Price"; Rec."Sales Price")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Sales Price field.';
                }
                field("Weighted Average"; Rec."Weighted Average")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Weighted Average field.';
                }
                field("Raw Mat Price @ 1.0 mt"; Rec."Raw Mat Price @ 1.0 mt")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Raw Mat Price @ 1 Mt field.';
                    Visible = false;
                }
                field("Net WA"; Rec."Net WA")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Net WA field.';
                }
                field("Calculated Cost"; Rec."Calculated Cost")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Calculated Cost % field.';
                    Visible = false;
                }
                field("Standard Cost"; Rec."Standard Cost")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Standard Cost field.';
                }
                field(Month; Rec.Month)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Month field.';
                }
                field("Start Date"; Rec."Start Date")
                {
                    Editable = false;
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Start Date field.';
                }
                field("End Date"; Rec."End Date")
                {
                    Editable = false;
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the End Date field.';
                }

            }

        }


    }
    actions
    {
        area(Processing)
        {
            action(CopyStr)
            {
                ApplicationArea = All;
                Promoted = true;
                PromotedCategory = Process;
                PromotedIsBig = true;
                Visible = false;
                Image = Copy;
                Caption = 'Copy Structure';
                trigger OnAction()
                var
                    StrList: Page "Structure List";
                    CostStr: Record "BOM Structure";
                begin
                    if Page.RunModal(Page::"Structure List", CostStr) = Action::LookupOK then begin
                        Rec.CopyStructure(Rec, CostStr.Code);
                        Message('Copied!!!');
                    end;
                end;
            }
            action(Coy)
            {
                ApplicationArea = All;
                Caption = 'Create Cost Line';
                PromotedIsBig = true;
                Promoted = true;
                Image = CopyCostBudget;
                RunObject = report "Copy Cost Structure";
            }

            action(Calculate)
            {
                ApplicationArea = All;
                Promoted = true;
                PromotedCategory = Process;
                PromotedIsBig = true;
                Image = CalculateCost;
                Caption = 'Calculate Std. Cost';
                Visible = false;
                Enabled = false;
                trigger OnAction();
                var
                    MonthlyCostLine: Record "Monthly Cost Sheet Line";
                begin
                    MonthlyCostLine.Reset();
                    MonthlyCostLine.SetRange("Document No.", Rec."Document No.");
                    // MonthlyCostLine.SetRange(Month, Date2DMY(WorkDate(), 2));
                    // MonthlyCostLine.SetRange(Year, Date2DMY(WorkDate(), 3));
                    MonthlyCostLine.Setrange("Output Type", 'RAW MAT');
                    if MonthlyCostLine.IsEmpty then
                        Error('RAW MAT must be defined');
                    Rec.CalcStandardCostLine();
                end;
            }
            action(UpdateLine)
            {
                ApplicationArea = All;
                Caption = 'Update Line';
                Promoted = true;
                PromotedCategory = Process;
                PromotedIsBig = true;
                Image = PriceAdjustment;
                trigger OnAction();
                begin
                    UpdateLines(Rec);
                end;
            }
            action(UpdatePrice)
            {
                ApplicationArea = All;
                Caption = 'Update Sales Price';
                RunObject = report "Update Sales Price";
                Promoted = true;
                PromotedCategory = Process;
                PromotedIsBig = true;
                Image = UpdateUnitCost;
                Visible = false;
                Enabled = false;
            }
            action(ItemSalesPrice)
            {
                ApplicationArea = All;
                Caption = 'Item Sales Price';
                Promoted = true;
                PromotedCategory = Process;
                PromotedIsBig = true;
                Image = UpdateUnitCost;

                trigger OnAction()
                var
                    MCSL: Record "Monthly Cost Sheet Line";
                    ISP: Record "Item Sales Price";
                    ISP2: Record "Item Sales Price";
                    ISP3: Record "Item Sales Price";
                begin
                    // ISP2.Reset();
                    // if ISP2.FindSet() then
                    //     repeat
                    //         ISP2.Delete();
                    //     until ISP2.Next() = 0;

                    MCSL.Reset();
                    if MCSL.FindSet() then begin
                        repeat
                            ISP.Init();
                            ISP."Item No." := MCSL."Item No.";
                            ISP3.Reset();
                            ISP3.SetRange("Item No.", MCSL."Item No.");
                            if not ISP3.FindFirst() then
                                ISP.Insert();
                        until MCSL.Next() = 0;
                    end;
                    Page.Run(50031);
                end;
            }
            action(CalculateCosting)
            {
                ApplicationArea = All;
                Caption = 'Calculate Costing %';
                Promoted = true;
                PromotedCategory = Process;
                PromotedIsBig = true;
                Image = CalculateCost;

                trigger OnAction()
                var
                    MCSL: Record "Monthly Cost Sheet Line";
                    MCSL2: Record "Monthly Cost Sheet Line";
                    MCSL3: Record "Monthly Cost Sheet Line" temporary;
                    TotalWA: Decimal;
                    PrevDocNo: Code[20];
                begin
                    // StartDate := CALCDATE('-CM', WorkDate());
                    // Enddate := CalcDate('CM', WorkDate());
                    MCSL.Reset();
                    MCSL.SetRange(Year, Date2DMY(WorkDate(), 3));
                    MCSL.SetRange(Month, Date2DMY(WorkDate(), 2));
                    if MCSL.FindSet() then;
                    Report.Run(Report::"Calculate Costing %", true, false, MCSL);

                    // Clear(TotalWA);
                    // Clear(PrevDocNo);
                    // MCSL.Reset();
                    // // MCSL.SetRange("Document No.", Rec."Document No.");
                    // MCSL.SetRange(Year, Date2DMY(WorkDate(), 3));
                    // MCSL.SetRange(Month, Date2DMY(WorkDate(), 2));
                    // if MCSL.FindSet() then
                    //     repeat
                    //         MCSL3.Init();
                    //         MCSL3."Document No." := MCSL."Document No.";
                    //         MCSL3.Month := MCSL.Month;
                    //         MCSL3.Year := MCSL.Year;
                    //         if PrevDocNo <> MCSL."Document No." then
                    //             MCSL3.Insert();
                    //         PrevDocNo := MCSL."Document No.";
                    //     until MCSL.Next() = 0;
                    // if MCSL3.FindSet() then
                    //     repeat
                    //         TotalWA := 0;
                    //         MCSL.Reset();
                    //         MCSL.SetRange("Document No.", MCSL3."Document No.");
                    //         MCSL.SetRange(Year, Date2DMY(WorkDate(), 3));
                    //         MCSL.SetRange(Month, Date2DMY(WorkDate(), 2));
                    //         MCSL.SetRange("Output Type", 'Finished');
                    //         if MCSL.FindSet() then begin
                    //             repeat
                    //                 TotalWA += MCSL."Weighted Average";
                    //             until MCSL.Next() = 0;
                    //             MCSL2.Reset();
                    //             MCSL2.SetRange("Document No.", MCSL3."Document No.");
                    //             MCSL2.SetRange(Year, Date2DMY(WorkDate(), 3));
                    //             MCSL2.SetRange(Month, Date2DMY(WorkDate(), 2));
                    //             if MCSL2.FindSet() then
                    //                 repeat
                    //                     if TotalWA <> 0 then begin
                    //                         MCSL2."Costing %" := (MCSL2."Weighted Average" / TotalWA);
                    //                         MCSL2."Calculated Cost" := MCSL2."Costing %";
                    //                     end;
                    //                     if MCSL2."Output Type" = 'RESIDUE' then begin
                    //                         MCSL2."Costing %" := 0;
                    //                         MCSL2."Calculated Cost" := 0;//TMY/ASHIK/30042024
                    //                     end;
                    //                     if MCSL2."Output Type" = 'RAW MAT' then begin
                    //                         MCSL2."Costing %" := 0;
                    //                         MCSL2."Calculated Cost" := 0;//TMY/Ayan/321062024
                    //                     end;

                    //                     MCSL2.Modify();
                    //                 until MCSL2.Next() = 0;
                    //         end;

                    //     until MCSL3.Next() = 0;
                    // Message('Costing % has been calculated');

                end;
            }
        }
    }
    var
        DocumentFilter: Code[20];
        StartDateFilter: Date;
        EndDateFilter: Date;

    local procedure CostSheetFilterOnAfterValidate()
    begin
        CurrPage.SaveRecord();
        SetRecFilters();
    end;

    local procedure StartingDateFilterOnAfterValid()
    begin
        CurrPage.SaveRecord();
        SetRecFilters();
    end;

    procedure SetRecFilters()
    begin
        if DocumentFilter <> '' then
            Rec.Setrange("Document No.", DocumentFilter);
        if StartDateFilter <> 0D then
            Rec.setrange("Start Date", StartDateFilter)
        else
            Rec.SetRange("Start Date");
    end;

}
