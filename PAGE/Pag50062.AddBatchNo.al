page 50062 "Add Batch No."
{
    Caption = 'Add Batch No.';
    PageType = ListPart;
    SourceTable = "Add Batch No Table";
    DeleteAllowed = true;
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
                        InspectionHeader: Record "Inspection Datasheet Header";
                    begin
                        InspectionHeader.Reset();
                        InspectionHeader.SetRange("No.", rec."Document No.");
                        if InspectionHeader.FindFirst() then
                        PostedInsHeader.Reset();
                        PostedInsHeader.SetFilter("Batch No.", '<>%1', '');
                        PostedInsHeader.SetRange("Spec ID",InspectionHeader."Spec ID");
                        if PostedInsHeader.FindFirst() then begin
                            If Page.RunModal(page::"Posted Inspect Data Sheet List", PostedInsHeader) = Action::LookupOK then
                                rec."Posted Inspection No." := PostedInsHeader."No.";
                            rec."Item No." := PostedInsHeader."Item No.";
                            rec."Batch Quantity" := PostedInsHeader.Quantity; // change to quantity from Posted // 2-12-24// TMY ADARSH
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
