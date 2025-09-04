page 50079 "Posted Add batch"
{
    Caption = 'Posted Add Batch';
    PageType = ListPart;
    SourceTable = "Posted Add Batch No Table";
    Editable = true;
    // DeleteAllowed = true;
    AutoSplitKey = true;
    // ModifyAllowed = true;
    MultipleNewLines = true;

    layout
    {
        area(Content)
        {
            repeater(General)
            {
                field("Document No."; Rec."Document No.")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Document No. field.', Comment = '%';

                }
                field("Item No."; rec."Item No.")
                {
                    ApplicationArea = all;
                }
                field("Line No."; Rec."Line No.")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Line No. field.', Comment = '%';
                }
                field("Batch No."; Rec."Batch No.")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Batch No. field.';
                    trigger OnLookup(var Text: Text): Boolean
                    var
                        PostedInsHeader: Record "Posted Inspect DatasheetHeader";
                    begin
                        PostedInsHeader.Reset();
                        // PostedInsHeader.SetRange("Batch No.", rec."Batch No.");
                        PostedInsHeader.SetFilter("Batch No.", '<>%1', '');
                        if PostedInsHeader.FindFirst() then begin
                            If Page.RunModal(page::"Posted Inspect Data Sheet List", PostedInsHeader) = Action::LookupOK then
                                rec."Posted Inspection No." := PostedInsHeader."No.";
                            rec."Item No." := PostedInsHeader."Item No.";
                            rec."Batch Quantity" := PostedInsHeader.Quantity;
                            rec."Batch UOM" := PostedInsHeader."Unit of Measure Code";
                            rec."Batch No." := PostedInsHeader."Batch No.";

                            // rec."Inspection No." := PostedInsHeader."Inspection Data Sheet No.";
                        end;
                    end;
                }
                field("Batch Quantity"; Rec."Batch Quantity")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Batch Quantity field.', Comment = '%';
                }
                field("Batch UOM"; Rec."Batch UOM")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Batch UOM field.', Comment = '%';
                }
                field("Posted Inspection No."; Rec."Posted Inspection No.")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Posted Inspection No. field.', Comment = '%';
                }
            }
        }

    }
    // trigger OnAfterGetRecord()
    // var
    //     AddBatch: Record "Inspection Datasheet Header";

    // begin
    //     AddBatch.Reset();
    //     AddBatch.SetRange("No.", rec."Document No.");
    //     if AddBatch.FindFirst() then
    //         rec."Item No." := AddBatch."Item No.";
    //     CurrPage.Update();
    //     rec.Modify();

    // end;
}
