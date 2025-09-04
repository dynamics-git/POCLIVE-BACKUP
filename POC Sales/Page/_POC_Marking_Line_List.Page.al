//TMY-ashik-1/7/2025
page 60301 "POC Marking Line Sheet"
{
    AutoSplitKey = true;
    Caption = 'Marking Line Sheet';
    DataCaptionFields = "Document Type", "No.";
    DelayedInsert = true;
    LinksAllowed = false;
    MultipleNewLines = true;
    PageType = List;
    SourceTable = "POC Marking Line";
    ApplicationArea = all;
    DeleteAllowed = true;
    UsageCategory = Lists;

    layout
    {
        area(content)
        {
            repeater(Control1)
            {
                ShowCaption = false;
                field(Date; Rec.Date)
                {
                    ApplicationArea = Comments;
                    ToolTip = 'Specifies the date the comment was created.';
                }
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
                field("Line No."; Rec."Line No.")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Line No field.', Comment = '%';
                }
                field("Marking No."; Rec."Marking No.")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Marking No. field.', Comment = '%';
                }
                field(Detail; Rec.Detail)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Detail field.', Comment = '%';
                }
                field("Value"; Rec."Value")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Detail Value field.', Comment = '%';
                }
                field("User ID"; Rec."User ID")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Date field.', Comment = '%';
                }
                field("QC Marking"; "QC Marking")
                {
                    ApplicationArea = all;
                }
                field("Sales Marking"; "Sales Marking")
                {
                    ApplicationArea = all;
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