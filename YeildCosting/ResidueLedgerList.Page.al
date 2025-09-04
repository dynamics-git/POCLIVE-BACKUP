page 50033 "Residue Ledger List"
{
    PageType = List;
    ApplicationArea = All;
    UsageCategory = Lists;
    SourceTable = "Residue Ledger Entry";
    SourceTableView = where(Status = filter(<> Posted));
    Editable = false;

    layout
    {
        area(Content)
        {
            repeater(GroupName)
            {

                field("Document No."; Rec."Document No.")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Document No. field.';
                }
                field(Description; Rec.Description)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Description field.';
                }
                field("Item No."; Rec."Item No.")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Item No. field.';
                    Caption = 'Dummy Item No.';
                }
                field("Dummy Item"; Rec."Dummy Item")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Dummy Item field.', Comment = '%';
                    Caption = 'Item No.';
                }

                field("Posting Date"; Rec."Posting Date")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Posting Date field.';
                }
                field("Entry Type"; Rec."Entry Type")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Entry Type field.';
                }
                field("Location Code"; Rec."Location Code")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Location Code field.';
                }
                field(Quantity; Rec."Quantity (Base)")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Quantity field.';
                }
                field("Unit Amount"; Rec."Unit Amount")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Unit Amount field.';
                }
                field("Unit Cost"; Rec."Unit Cost")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Unit Cost field.';
                }
                field(Amount; Rec.Amount)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Amount field.';
                }
                field("Output Quantity"; Rec."Output Quantity")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Output Quantity field.';
                }
                field("Unit of Measure Code"; Rec."Unit of Measure Code")
                {
                    ToolTip = 'Specifies the value of the Unit of Measure Code field.', Comment = '%';
                    Caption = 'Base UOM';
                }

                field("Residue Factor"; "Residue Factor")
                {
                    ApplicationArea = all;
                }
                field(Status; Rec.Status)
                { ApplicationArea = All; }

                field("Journal Unposted"; Rec."Journal Unposted")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Journal posted or not';
                }
                field("Gen. Journal Posted"; Rec."Gen. Journal Posted")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Gen. Journal posted or not';
                }

            }
        }
    }
    actions
    {
        area(Processing)
        {
            action(OpenConsumpJnlLine)
            {
                ApplicationArea = All;
                Caption = 'Open Consumpation Journal Line';
                trigger OnAction()
                var
                    MfgSetup: Record "Manufacturing Setup";
                    ConsumpJnlLine: Record "Item Journal Line";
                begin
                    if Rec.Status in [Rec.Status::Open, Rec.Status::Posted] then begin
                        Message('When document Open then nothing to process.');
                        exit;
                    end;

                    MfgSetup.Get();
                    ConsumpJnlLine.Reset;
                    ConsumpJnlLine.SetRange("Journal Template Name", MfgSetup."Residue Cons. Jnl. Template");
                    ConsumpJnlLine.SetRange("Journal Batch Name", MfgSetup."Residue Cons. Jnl. Batch");
                    ConsumpJnlLine.SetRange("Document No.", Rec."Document No.");
                    // ConsumpJnlLine.SetRange("Source No.", Rec."Source No.");
                    // ConsumpJnlLine.SetRange("Residue Adj Line No.", Rec."Line No.");
                    if not ConsumpJnlLine.FindSet() then
                        Error(StrSubstNo('No Consumption Journal exist for the document %1.', ConsumpJnlLine."Document No."));
                    Page.Run(Page::"Consumption Journal", ConsumpJnlLine);
                    // CODEUNIT.Run(CODEUNIT::"Item Jnl.-Post", ConsumpJnlLine);
                end;
            }
            action(PostConsumpJnlLine)
            {
                ApplicationArea = All;
                Caption = 'Posted Consumpation Journal Line';
                trigger OnAction()
                var
                    itemLedgerEntry: Record "Item Ledger Entry";
                    MfgSetup: Record "Manufacturing Setup";
                    CostMgt2: Codeunit "Cost Management";
                    ConsumpJnlLine: Record "Item Journal Line";
                    CostMgt: Codeunit "Cost Management";
                    ItemJnlPostBatchCu: Codeunit "Item Jnl.-Post Batch";
                    ResLedgEntry: Record "Residue Ledger Entry";
                    AssignedLot: Text;
                begin
                    if Rec.Status in [Rec.Status::Open, Rec.Status::Posted] then begin
                        Message('When document Open then nothing to process.');
                        exit;
                    end;
                    MfgSetup.Get();
                    ConsumpJnlLine.Reset;
                    ConsumpJnlLine.SetRange("Journal Template Name", MfgSetup."Residue Cons. Jnl. Template");
                    ConsumpJnlLine.SetRange("Journal Batch Name", MfgSetup."Residue Cons. Jnl. Batch");
                    ConsumpJnlLine.SetRange("Document No.", Rec."Document No.");
                    ConsumpJnlLine.SetRange("Source No.", Rec."Source No.");
                    ConsumpJnlLine.SetRange("Residue Adj Line No.", Rec."Line No.");
                    if ConsumpJnlLine.FindSet() then
                        Error('Consumpation Journal already existed for this residue entry');
                    if Rec.Status in [Rec.Status::"Consumption Created", Rec.Status::Error] then begin
                        itemLedgerEntry.Reset();
                        itemLedgerEntry.SetRange("Document No.", Rec."Document No.");
                        itemLedgerEntry.SetRange("Source No.", Rec."Source No.");
                        itemLedgerEntry.SetRange("Residue Adj Line No.", Rec."Line No.");
                        itemLedgerEntry.SetRange("Residue Adj Entry", true);
                        if itemLedgerEntry.FindFirst() then
                            Error('Consumpation already posted for this residue entry');
                        CostMgt2.CreateConsumpJnl(rec);
                    end;

                    Clear(AssignedLot);
                    ConsumpJnlLine.Reset;
                    ConsumpJnlLine.SetRange("Journal Template Name", MfgSetup."Residue Cons. Jnl. Template");
                    ConsumpJnlLine.SetRange("Journal Batch Name", MfgSetup."Residue Cons. Jnl. Batch");
                    ConsumpJnlLine.SetRange("Document No.", Rec."Document No.");
                    ConsumpJnlLine.SetRange("Source No.", Rec."Source No.");
                    ConsumpJnlLine.SetRange("Residue Adj Line No.", Rec."Line No.");
                    if ConsumpJnlLine.FindSet() then begin
                        repeat
                            CostMgt.CreateResvEntryForConsmpJournal(ConsumpJnlLine, AssignedLot);
                        until ConsumpJnlLine.Next() = 0;
                        Commit();
                        Clear(ItemJnlPostBatchCu);
                        ItemJnlPostBatchCu.SetSuppressCommit(false);
                        ItemJnlPostBatchCu.Run(ConsumpJnlLine);
                        // if Not ItemJnlPostBatchCu.Run(ConsumpJnlLine) then begin
                        // CODEUNIT.Run(CODEUNIT::"Item Jnl.-Post", ConsumpJnlLine);
                        ResLedgEntry.Reset();
                        ResLedgEntry.SetRange("Document No.", ConsumpJnlLine."Document No.");
                        ResLedgEntry.SetRange("Source No.", ConsumpJnlLine."Source No.");
                        ResLedgEntry.SetRange("Journal Created", false);
                        if ResLedgEntry.Findset() then
                            repeat
                                ResLedgEntry.Status := ResLedgEntry.Status::Error;
                                ResLedgEntry.Error := GetLastErrorText();
                                ResLedgEntry.Modify();
                            until ResLedgEntry.Next() = 0;
                        // end;
                    end;
                    // CODEUNIT.Run(CODEUNIT::"Item Jnl.-Post", ConsumpJnlLine);
                end;
            }

            action(DeleteConsumption)
            {
                ApplicationArea = All;
                Caption = 'Delete Consumption';
                Image = Delete;

                trigger OnAction()
                begin
                    rec.DeleteResidue(Rec);
                end;

            }
        }
        area(Promoted)
        {
            group(Category_Process)
            {
                actionref(OpenConsumpJnlLine_Promoted; OpenConsumpJnlLine) { }
                actionref(PostConsumpJnlLine_Promoted; PostConsumpJnlLine) { }
            }
        }
    }
}