page 60002 "Purchase Requisition List"
{
    ApplicationArea = All;
    Caption = 'Purchase Requisitions';
    PageType = List;
    SourceTable = "Purchase Requisition Header";
    UsageCategory = Lists;
    CardPageId = "Purchase Requisition Document";
    Editable = false;
    // SourceTableView = sorting("No.") order(ascending) where(Status = filter(<> 'CLOSED'));

    layout
    {
        area(content)
        {
            repeater(General)
            {
                field("No."; Rec."No.")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the No. field.';
                }
                field("Document Type"; Rec."Document Type")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Document Type field.';
                }
                field("Requisition Date"; Rec."Requisition Date")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Requisition Date field.';
                }
                field("Assigned User Id"; rec."Assigned User Id")
                {
                    ApplicationArea = all;
                }
                field(Status; Rec.Status)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Status field.';
                }
                field("No. Series"; Rec."No. Series")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the No. Series field.';
                }
            }
        }

    }

    trigger OnOpenPage()
    var
        user: Record User;
    begin
        if User.Get(SystemCreatedBy) then
            rec."Assigned User Id" := User."User Name";
    end;

    trigger OnAfterGetRecord()
    var
        user: Record User;
    begin
        if User.Get(SystemCreatedBy) then
            rec."Assigned User Id" := User."User Name";
    end;
}
