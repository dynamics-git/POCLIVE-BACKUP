page 50218 "Work Order Line"
{
    Caption = 'Work Order Line';
    PageType = ListPart;
    SourceTable = "Work Order Task Line";
    AutoSplitKey = true;

    layout
    {
        area(content)
        {
            repeater(General)
            {
                field("Task No."; Rec."Task No.")
                {
                    Visible = false;
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Task No. field.';
                }
                field(Type; Rec.Type)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Type field.';
                }
                field("No."; Rec."No.")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the No. field.';
                }
                field(Description; Rec.Description)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Description field.';
                }
                field(LocationCode; Rec.LocationCode)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Location Code field.';
                    TableRelation = Location;
                }
                field(Quantity; Rec.Quantity)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Quantity field.';
                }
                field("Quantity to Post"; Rec."Quantity to Post")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Quantity to Post field.';
                }
                field("Quantity Posted"; Rec."Quantity Posted")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Quantity Posted field.';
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
                field("Unit Cost"; Rec."Unit Cost")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the unit cost field.';
                }
                field(Total; Rec.Total)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Total field.';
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
                    WOResourceRec: Record "Work Order Task Line Resource";
                    WOLineResources: Page "Work Order Line Resources";
                begin
                    WOResourceRec.SetRange("Work Order No.", Rec."Work Order No.");
                    WOResourceRec.SetRange("Line No.", Rec."Line No.");
                    WOLineResources.SetTableView(WOResourceRec);
                    WOLineResources.Editable:=true;
                    WOLineResources.Run();
                end;
            }
        }
    }
}
