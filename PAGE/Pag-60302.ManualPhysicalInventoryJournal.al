page 60302 "Manual Phys. Inventory Journal"
{
    AdditionalSearchTerms = 'Manual physical count journal,inventory cycle journal';
    ApplicationArea = Basic, Suite;
    AutoSplitKey = true;
    Caption = 'Manual Physical Inventory Journals';
    // DataCaptionFields = "Journal Batch Name";
    DelayedInsert = true;
    PageType = Worksheet;
    SaveValues = true;
    SourceTable = "Manual Item Journal Line";
    ShowFilter = true;
    UsageCategory = Tasks;

    layout
    {
        area(content)
        {

            field(CurrentJnlBatchName; CurrentJnlBatchName)
            {
                ApplicationArea = Basic, Suite;
                Caption = 'Batch Name';
                Lookup = true;
                ToolTip = 'Specifies the name of the journal batch, a personalized journal layout, that the journal is based on.';

                trigger OnLookup(var Text: Text): Boolean
                var
                    journalBatch: Record "Item Journal Batch";
                begin
                    InvSetup.Get();
                    InvSetup.TestField("Manual Phy Inv Template Name");
                    InvSetup.TestField("Manual Phy Inv Batch Name");

                    journalBatch.Reset();
                    journalBatch.SetRange("Journal Template Name", InvSetup."Manual Phy Inv Template Name");

                    if journalBatch.FindFirst() then begin
                        if Page.RunModal(Page::"Item Journal Batches", journalBatch) = Action::LookupOK then CurrentJnlBatchName := journalBatch.Name;

                        Rec.Reset();
                        Rec.SetFilter("Journal Template Name", '%1|%2', InvSetup."Manual Phy Inv Template Name", '');
                        Rec.SetFilter("Journal Batch Name", '%1|%2', CurrentJnlBatchName, '');
                        if Not Rec.FindSet() then begin
                            Rec.Init();
                        end else
                            Rec.FindSet();
                        CurrPage.Update(false);



                    end;

                end;

            }
            repeater(Control1)
            {
                ShowCaption = false;

                field("Posting Date"; Rec."Posting Date")
                {
                    ApplicationArea = Basic, Suite;
                    ToolTip = 'Specifies the posting date for the entry.';
                    Caption = 'Cut-Off Date';

                }
                field("Entry Type"; rec."Entry Type")
                {
                    ApplicationArea = Basic, Suite;
                    Caption = 'Entry Type';
                    ToolTip = 'Specifies the type of transaction that will be posted from the item journal line.';

                }
                field("Item No."; Rec."Item No.")
                {
                    ApplicationArea = Basic, Suite;
                    ToolTip = 'Specifies the number of the item on the journal line.';
                    Editable = false;
                }
                field(Description; Rec.Description)
                {
                    ApplicationArea = Basic, Suite;
                    ToolTip = 'Specifies a description of the item on the journal line.';
                }
                field("Item Ref. No."; Rec."Item Ref. No.")
                {
                    ToolTip = 'Specifies the value of the Item Ref. No. field.', Comment = '%';
                }
                field("Location Code"; Rec."Location Code")
                {
                    ApplicationArea = Location;
                    ToolTip = 'Specifies the code for the inventory location where the item on the journal line will be registered.';
                    Visible = true;
                    Editable = false;

                }
                field("Bin Code"; Rec."Bin Code")
                {
                    ApplicationArea = Warehouse;
                    ToolTip = 'Specifies the bin where the items are picked or put away.';
                    Visible = true;
                    Editable = false;

                }
                field(Amount; Rec.Amount)
                {
                    ToolTip = 'Specifies the value of the Amount field.', Comment = '%';
                    Visible = false;


                }
                field("Unit Cost"; Rec."Unit Cost")
                {
                    ToolTip = 'Specifies the value of the Unit Cost field.', Comment = '%';
                    Caption = 'Avg Cost';
                    Editable = false;
                }
                field("Qty. (Calculated)"; Rec."Qty. (Calculated)")
                {
                    ApplicationArea = Basic, Suite;
                    ToolTip = 'Specifies the quantity on hand of the item.';
                }
                field("Cost Avg. (Calculated)"; Rec."Cost Avg. (Calculated)")
                {
                    ToolTip = 'Specifies the value of the Cost Avg. (Calculated) field.', Comment = '%';
                    Visible = false;

                }
                field("Qty. (Phys. Inventory)"; Rec."Qty. (Phys. Inventory)")
                {
                    ApplicationArea = Basic, Suite;
                    ToolTip = 'Specifies the quantity on hand of the item as determined from a physical count.';


                }
                field("Cost Avg. (Phys. Inventory)"; Rec."Cost Avg. (Phys. Inventory)")
                {
                    ToolTip = 'Specifies the value of the Cost Avg. (Phys. Inventory) field.', Comment = '%';
                    Visible = false;
                }
                field(Quantity; Rec.Quantity)
                {
                    ApplicationArea = Basic, Suite;
                    Editable = false;
                    ToolTip = 'Specifies the number of units of the item to be included on the journal line.';
                }
            }

        }
    }

    actions
    {

        area(processing)
        {
            group("F&unctions")
            {
                Caption = 'F&unctions';
                Image = "Action";

                action(CalculateInventory)
                {
                    ApplicationArea = all;
                    Caption = 'Calculate &Inventory';
                    Ellipsis = true;
                    Image = CalculateInventory;
                    ToolTip = 'Start the process of counting inventory by filling the journal with known quantities.';

                    trigger OnAction()
                    var
                        ReportObject: Report "Manual Calculate Inventory";
                        ReportID: Integer;
                    begin
                        // rec.Reset();
                        // rec.DeleteAll();
                        // Commit();

                        // Report.RunModal(Report::"Manual Calculate Inventory", true, false);
                        ReportObject.SetCurrentJnlBatchName(CurrentJnlBatchName);
                        ReportID := Report::"Manual Calculate Inventory";
                        ReportObject.RUNMODAL;
                    end;
                }
                action(SendToIJL)
                {
                    ApplicationArea = Basic, Suite;
                    Caption = 'Send To IJL';
                    Ellipsis = true;
                    Image = SendTo;
                    ToolTip = 'Start the process of records to Item Journal Line.';

                    trigger OnAction()
                    begin
                        InvSetup.Get();
                        InvSetup.TestField("Manual Phy Inv Template Name");
                        InvSetup.TestField("Manual Phy Inv Batch Name");
                        if CurrentJnlBatchName <> '' then begin
                            Rec.SetRange("Journal Template Name", InvSetup."Manual Phy Inv Template Name");
                            Rec.SetRange("Journal Batch Name", CurrentJnlBatchName);
                            SendToJournal(Rec);
                        end;
                        CurrPage.Update(false);
                    end;
                }
                action(Print)
                {
                    ApplicationArea = Basic, Suite;
                    Caption = '&Print';
                    Ellipsis = true;
                    Image = Print;
                    ToolTip = 'Prepare to print the document. A report request window for the document opens where you can specify what to include on the print-out.';

                    trigger OnAction()
                    begin
                        REPORT.RunModal(REPORT::"Manual Physical Inventory", true, false, Rec);
                    end;
                }

            }

        }
        area(Promoted)
        {

            group(Category_Category5)
            {
                Caption = 'Prepare', Comment = 'Generated from the PromotedActionCategories property index 4.';

                actionref(CalculateInventory_Promoted; CalculateInventory)
                {
                }
                actionref(SendToIjl_Promoted; SendToIJL)
                {
                }
                actionref(Print_Promoted; Print)
                {
                }

            }

        }
    }

    trigger OnOpenPage()
    begin
        InvSetup.Get();
        CurrentJnlBatchName := InvSetup."Manual Phy Inv Batch Name";
        rec.SetFilter("Journal Batch Name", '%1', CurrentJnlBatchName);
    end;



    var
        CalcQtyOnHand: Report "Manual Calculate Inventory";
        ItemJnlMgt: Codeunit ItemJnlManagement;
        ReportPrint: Codeunit "Test Report-Print";
        ItemAvailFormsMgt: Codeunit "Item Availability Forms Mgt";
        ItemJournalErrorsMgt: Codeunit "Item Journal Errors Mgt.";
        ItemDescription: Text[100];
        BackgroundErrorCheck: Boolean;
        ShowAllLinesEnabled: Boolean;
        IsSaaSExcelAddinEnabled: Boolean;
        EntryTypeErr: Label 'You cannot use entry type %1 in this journal.', Comment = '%1 - Entry Type';
        InvSetup: Record "Inventory Setup";

    protected var
        CurrentJnlBatchName: Code[10];
        EntryType: Enum "Item Journal Entry Type";
        ShortcutDimCode: array[8] of Code[20];
        DimVisible1: Boolean;
        DimVisible2: Boolean;
        DimVisible3: Boolean;
        DimVisible4: Boolean;
        DimVisible5: Boolean;
        DimVisible6: Boolean;
        DimVisible7: Boolean;
        DimVisible8: Boolean;
        PostingDateFilter: Date;
}

