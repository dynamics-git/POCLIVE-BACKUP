pageextension 50112 "General Journal Ext" extends "General Journal"
{
    layout
    {
        // Add changes to page layout here
        addafter(Comment)
        {
            field("Reference 1"; Rec."Reference 1")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the value of the CUS/SUPP field.', Comment = '%';
            }
            field("Reference 2"; Rec."Reference 2")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the value of the SKU/ITEM field.', Comment = '%';
            }
            field("Reference 3"; Rec."Reference 3")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the value of the EVC field.', Comment = '%';
            }
        }
        //TMMY / AYAN / 301024 / BUG379 -  General Journal Add Field Item No Source No
        addafter("Document No.")
        {

            field("Item No."; Rec."Item No.")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the value of the Item No. field.', Comment = '%';
            }
            field("Source No."; Rec."Source No.")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the value of the Source No. field.', Comment = '%';
            }

        }
    }

    actions
    {
        // Add changes to page actions here
        addafter(Post)
        {
            action(CreateJnl)
            {
                ApplicationArea = All;
                Caption = 'Create Residue Jnl';
                Image = CreateLine;
                Promoted = true;
                PromotedCategory = Process;
                trigger OnAction()
                var
                    ResidueToGenJnl: Codeunit "Cost Management";
                    ResidueEntryRecRef: RecordRef;
                    ResidueEntry: Record "Value Entry";
                    GenLedSetup: Record "General Ledger Setup";
                begin
                    //TMY / AYAN / 281024 / Bug377 - Adding gen journal batch selection in gen led setup.
                    GenLedSetup.get();
                    GenLedSetup.TestField("Residue Template Name");
                    GenLedSetup.TestField("Residue Batch Name");
                    IF GenLedSetup."Residue Template Name" <> Rec."Journal Template Name" then
                        Error('Journal Template not matching with Residue Template Name in General Ledger Setup.');
                    IF GenLedSetup."Residue Batch Name" <> Rec."Journal Batch Name" then
                        Error('Journal Batch not matching with Residue Batch Name in General Ledger Setup.');
                    ResidueEntry.SetFilter("Residue Adj Entry Created", '=%1', true);
                    ResidueEntry.SetFilter("Residue Gen. Jnl Created", '=%1', false);
                    ResidueEntry.SetFilter("Residue Gen. Jnl Posted", '=%1', false);
                    If ResidueEntry.FindSet() then
                        ResidueToGenJnl.CreateAutoGeneralJournalFromResidueEntries(ResidueEntry)
                    Else
                        Error('No entries found With Residue Adj Entry Created.');


                    // ResidueEntry.SetFilter("Output Type", '=%1', 'RESIDUE');
                    // If ResidueEntry.FindSet() then
                    //     ResidueToGenJnl.CreateAutoGeneralJournalFromResidueEntries(ResidueEntry)
                    // Else
                    //     Error('No entries found with Output type = RESIDUE');


                    // IF Not ResidueEntry.FindFirst() then begin
                    //     ResidueEntry.SetFilter("Residue Adj Entry Created", '=%1 & =%2', true, false);
                    //     ResidueEntry.SetFilter("Output Type", '=%1', 'RESIDUE');
                    // end;

                    // If ResidueEntry.FindSet() then
                    //     ResidueToGenJnl.CreateAutoGeneralJournalFromResidueEntries(ResidueEntry)
                    // Else
                    //     Error('No entries found');





                    // if PAGE.RunModal(PAGE::"Value Entries", ResidueEntry) = ACTION::LookupOK then begin
                    //     CurrPage.SetSelectionFilter(ResidueEntry);
                    //     if ResidueEntry.IsEmpty() then
                    //         Error('No entries selected.');
                    //     // Convert ResidueEntry record to RecordRef
                    //     ResidueEntryRecRef.GetTable(ResidueEntry);
                    //     ResidueToGenJnl.CreateGeneralJournalFromResidueEntries(ResidueEntryRecRef);
                    // end;
                end;
            }
        }
    }

    var
        myInt: Integer;
}