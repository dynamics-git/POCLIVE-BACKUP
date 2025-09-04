page 54001 "POC Other Comments Sheet"
{
    AutoSplitKey = true;
    Caption = 'POC Other Comments Sheet';
    DataCaptionFields = "Document Type", "No.";
    DelayedInsert = true;
    LinksAllowed = false;
    MultipleNewLines = true;
    PageType = List;
    SourceTable = "POC Other Comments Table";

    layout
    {
        area(content)
        {
            repeater(Control1)
            {
                ShowCaption = false;
                // field(Date; Rec.Date)
                // {
                //     ApplicationArea = Comments;
                //     ToolTip = 'Specifies the date the comment was created.';
                // }
                field("Document Type"; Rec."Document Type")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Document Type field.', Comment = '%';
                    Visible = false;
                }
                field("No."; Rec."No.")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Marking No. field.', Comment = '%';
                    Visible = false;
                }
                field("Line No."; rec."Line No")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Line No field.', Comment = '%';
                }
                field("Marking No."; rec."Other Comment No")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Marking No. field.', Comment = '%';
                }
                field(Detail; Rec.Detail)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Detail field.', Comment = '%';
                }
                field("Value"; rec."Detail Value")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Detail Value field.', Comment = '%';
                }
                field("User ID"; Rec."User ID")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Date field.', Comment = '%';
                }

            }
        }
    }

    actions
    {
    }

    trigger OnNewRecord(BelowxRec: Boolean)
    var
        POCMarkingLine: Record "POC Marking Line";
        NextLineNo: Integer;
    begin
        // POCMarkingLine.SetRange("Document Type", Rec."Document Type");
        // POCMarkingLine.SetRange("No.", Rec."No.");
        // POCMarkingLine.SetRange("Marking No.", Rec."Marking No.");
        // if POCMarkingLine.FindLast() then
        //     NextLineNo := POCMarkingLine."Line No." + 10000
        // else
        //     NextLineNo := 1000;
        // Rec."Line No." := NextLineNo;
        Rec."User ID" := UserID;
    end;
}