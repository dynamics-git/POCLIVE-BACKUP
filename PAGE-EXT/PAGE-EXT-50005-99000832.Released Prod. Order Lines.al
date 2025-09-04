pageextension 50405 "Released Prod. Order Lines" extends "Released Prod. Order Lines"
{
    layout
    {
        addafter(Description)
        {
            //TMY / AYAN / Added output type in release Prod. Order Line
            field("Output Type"; Rec."Output Type")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the value of the Output Type field.', Comment = '%';
            }
        }

        addafter("Location Code")
        {
            field("WIP QC Enabled"; "WIP QC Enabled") { ApplicationArea = all; Visible = false; }
            field("WIP Spec ID"; "WIP Spec ID") { ApplicationArea = all; Visible = true; }
            field("Quantity Sent to Quality"; "Freequency No. Sent to Quality") { ApplicationArea = all; }
            field("Quantity Sending to Quality"; "Freequency No. Sending to Quality") { ApplicationArea = all; }
            field("Quantity Accepted"; "Quantity Accepted") { ApplicationArea = all; Visible = false; }
            field("Quantity Rejected"; "Quantity Rejected") { ApplicationArea = all; Visible = false; }
            field("Quantity Rework"; "Quantity Rework") { ApplicationArea = all; Visible = false; }
            field("Spec Version Code"; "Spec Version Code") { ApplicationArea = all; Visible = false; }
            field("Plant Code"; "Plant Code") { ApplicationArea = all; }
            field("Section Code"; "Section Code") { ApplicationArea = all; }
            field("Inspection Time"; "Inspection Time") { ApplicationArea = all; }
        }
        addafter("WIP Spec ID")
        {
            field("WIP Source Type"; "WIP Source Type")
            {
                ApplicationArea = all;
            }
            field("QC Type"; "QC Type")
            {
                ApplicationArea = all;

            }
            field(Feed; Rec.Feed)
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the value of the Feed field.', Comment = '%';
            }
            field(Fraction; Rec.Fraction)
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the value of the Fraction field.', Comment = '%';
            }
            field("Feed Tank"; Rec."Feed Tank")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the value of the Feed Tank field.', Comment = '%';
            }
            field("Discharge Tank"; Rec."Discharge Tank")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the value of the Discharge Tank field.', Comment = '%';
            }
            field("Product Code"; Rec."Product Code")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the value of the Product Code field.', Comment = '%';
            }

        }
    }

    actions
    {
        modify(ProductionJournal)
        {
            Visible = not ISFamily and not IsPOCProdJnl;
        }
        addafter(ProductionJournal)
        {
            action(ProdJournal)
            {
                ApplicationArea = all;
                Caption = '&Cost Production Journal';
                Image = Journal;
                Visible = ISFamily;
                trigger OnAction()
                begin
                    ShowProductionJournalCopy();
                    // Tecsa-VK 07092024
                    // if Rec."Line No." = 0 then
                    //     ShowProductionJournalCopy()
                    // else
                    //     Error('Place your cursor in last blank line');
                    // Tecsa-VK 07092024
                end;
            }
            action(POCProdJournal)
            {
                ApplicationArea = all;
                Caption = 'Normal Production Journal';
                Image = Filter;
                Visible = IsPOCProdJnl;
                trigger OnAction()
                begin
                    ShowProductionJournalCopy();
                end;
            }

            action(CreateIns)
            {
                ApplicationArea = All;
                Caption = 'Create Inspection';
                Image = CreateDocument;
                trigger OnAction()
                var
                    InsDataSheet: Codeunit "Inspection Data Sheets";
                begin
                    InsDataSheet.CreateProdLineInspectDataSheet(Rec);
                end;
            }
        }
        // Add changes to page actions here
    }
    local procedure ShowProductionJournalCopy()
    var
        ProdOrder: Record "Production Order";
        ProductionJrnlMgt: Codeunit "Production Journal Mgt";
    begin
        CurrPage.SaveRecord();

        ProdOrder.Get(Status, "Prod. Order No.");

        Clear(ProductionJrnlMgt);
        ProductionJrnlMgt.Handling(ProdOrder, 0);//"Line No."// Tecsa-VK 07092024
    end;

    trigger OnOpenPage()
    begin
        // if ProdHeader.Get(ProdHeader.Status::Released, Rec."Prod. Order No.") then begin
        //     if (ProdHeader."Source Type" = ProdHeader."Source Type"::Family) and (ProdHeader."POC Prod. Journal" = true) then
        //         // ISFamily := true
        //         IsPOCProdJnl := true
        //     else if (ProdHeader."Source Type" = ProdHeader."Source Type"::Family) then
        //         ISFamily := true
        //     else begin
        //         ISFamily := false;
        //         IsPOCProdJnl := false;
        //     end;
        // end;
        UpdateJournalFlags()


    end;

    trigger OnAfterGetCurrRecord()
    begin
        // if ProdHeader.Get(ProdHeader.Status::Released, Rec."Prod. Order No.") then
        //     if ProdHeader."Source Type" = ProdHeader."Source Type"::Family then
        //         ISFamily := true
        //     else
        //         ISFamily := false;

        UpdateJournalFlags()

    end;

    trigger OnAfterGetRecord()
    begin
        // if ProdHeader.Get(ProdHeader.Status::Released, Rec."Prod. Order No.") then
        //     if ProdHeader."Source Type" = ProdHeader."Source Type"::Family then
        //         ISFamily := true
        //     else
        //         ISFamily := false;

        UpdateJournalFlags()

    end;

    local procedure UpdateJournalFlags()
    begin
        Clear(ISFamily);
        Clear(IsPOCProdJnl);

        if ProdHeader.Get(ProdHeader.Status::Released, Rec."Prod. Order No.") then begin
            if (ProdHeader."Source Type" = ProdHeader."Source Type"::Family) and (ProdHeader."POC Prod. Journal") then
                IsPOCProdJnl := true
            else if (ProdHeader."Source Type" = ProdHeader."Source Type"::Family) then
                ISFamily := true;
        end;
    end;

    var
        ISFamily: Boolean;
        IsPOCProdJnl: Boolean;
        ProdHeader: Record "Production Order";
}