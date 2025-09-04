page 50206 "Job Plan Lines"
{
    Caption = 'Job Plan Lines';
    PageType = ListPart;
    SourceTable = "Job Plan Line";
    AutoSplitKey = true;

    layout
    {
        area(content)
        {
            repeater(General)
            {
                field("Task No."; Rec."Task No.")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Task field.';
                }
                field(Description; Rec.Description)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Description field.';
                }
                field("Sequence No."; Rec."Sequence No.")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Sequence No. field.';
                }
                field("Duration"; Rec."Duration")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Duration field.';
                }
            }
        }
    }
    actions
    {
        area(Processing)
        {
            action(Resources)
            {
                ApplicationArea = All;
                Caption = 'Resources';
                Image = Resource;

                trigger OnAction()
                var
                    JobResourceRec: Record "Job Line Resource";
                    JobPlanLineResources: Page "Job Plan Line Resources";
                begin
                    JobResourceRec.SetRange("Job Plan No.", Rec."Job Plan No.");
                    JobResourceRec.SetRange("Line No.", Rec."Line No.");
                    JobPlanLineResources.SetTableView(JobResourceRec);
                    JobPlanLineResources.Editable:=true;
                    JobPlanLineResources.Run();
                end;
            }
        }
    }
}
