page 60008 "Purch Req Approval Setup List"
{
    ApplicationArea = All;
    Caption = 'Purchase Requsition Approval Setup';
    PageType = List;
    SourceTable = "Purchase Req Approval Setup";
    UsageCategory = Administration;

    layout
    {
        area(content)
        {
            repeater(General)
            {
                field("User Id"; Rec."User Id")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the User ID field.';
                }
                field("Approver Id"; Rec."Approver Id")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Approver ID field.';
                }
                field("Document Type"; Rec."Document Type")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Document Type field.';
                }
                field("Purchase Amount Approval Limit"; Rec."Purchase Amount Approval Limit")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Purchase Amount Approval Limit field.';
                }
                field("Unlimited Purchase Approval"; Rec."Unlimited Purchase Approval")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Unlimited Purchase Approval field.';
                }
                field("Approval Administrator"; Rec."Approval Administrator")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the Approval Administrator.';
                    // trigger OnValidate()
                    // var
                    //     RecUser: Record "Purchase Req Approval Setup";
                    // begin
                    //     RecUser.SetRange("Approval Administrator", true);
                    //     if Not Rec.IsEmpty then begin
                    //         if RecUser.FindSet() then
                    //             repeat
                    //                 RecUser."Approval Administrator" := false;
                    //                 RecUser.Modify();
                    //             until RecUser.Next() = 0;
                    //     end;
                    // end;
                }

                //110123
                field(Sequence; Rec.Sequence)
                {
                    ApplicationArea = all;
                }
            }
        }
    }
}
