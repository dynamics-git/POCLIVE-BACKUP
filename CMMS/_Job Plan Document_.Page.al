page 50207 "Job Plan Document"
{
    Caption = 'Job Plan Document';
    PageType = Document;
    SourceTable = "Job Plan Header";

    layout
    {
        area(content)
        {
            group(General)
            {
                field("Job Plan No."; Rec."Job Plan No.")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Job Plan No. field.';

                    trigger OnAssistEdit()
                    begin
                        rec.AssistEdit(xRec);
                        CurrPage.Update();
                    end;
                }
                field("Duration"; Rec."Duration")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Duration field.';
                }
                field(Description; Rec.Description)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Description field.';
                }
            }
            part("Job Plan Lines"; "Job Plan Lines")
            {
                SubPageLink = "Job Plan No."=field("Job Plan No.");
                ApplicationArea = All;
            }
        }
    }
}
