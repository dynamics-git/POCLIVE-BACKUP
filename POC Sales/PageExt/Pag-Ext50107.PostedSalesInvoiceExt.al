pageextension 50107 "Posted Sales Invoice Ext" extends "Posted Sales Invoice"
{
    layout
    {
        addafter(Closed)
        {
            field("Custom Info"; Rec."Custom Info")
            {
                ApplicationArea = all;
                Editable = false;
            }
            field("LC No."; rec."LC No.")
            {
                ApplicationArea = all;
                Editable = false;

            }

            //TMY ADARSH 22-1-25
            field("LC Details"; "LC Details")
            {
                ApplicationArea = all;
                Editable = false;
                MultiLine = true;
            }
            field("LC Details 2"; "LC Details 2")
            {
                ApplicationArea = all;
                Editable = false;
                MultiLine = true;
            }
            //TMY ADARSH 22-1-25
        }

    }
    actions
    {
        addafter(Invoice)
        {

            action("LC_page 3")
            {
                Caption = 'Sales Invoice report';
                ApplicationArea = all;
                Promoted = true;
                PromotedCategory = Report;
                PromotedIsBig = true;
                Image = Report;

                trigger OnAction()
                var
                    InvHeader: Record "Sales Invoice Header";
                begin
                    InvHeader.Reset();
                    InvHeader.SetRange("No.", rec."No.");
                    if InvHeader.FindFirst() then
                        report.Run(50223, true, false, InvHeader);
                end;
            }
            action("Show Call off")
            {
                Caption = 'Show Call off';
                ApplicationArea = all;
                Promoted = true;
                PromotedCategory = Report;
                PromotedIsBig = true;
                Image = ViewPage;
                Visible = true;

                trigger OnAction()
                var
                    CallOff: Record "SalesCall-offHdr_POC-Log_Shp";
                // CalloffPage : page "SalesCall-offCard_POC-Log_Shp";
                begin
                    CallOff.Reset();
                    CallOff.SetRange("Sales Order No.", "Order No.");
                    if CallOff.FindFirst() then
                        page.RunModal(page::"SalesCall-offCard_POC-Log_Shp", CallOff)
                end;
            }
        }
    }
    trigger OnAfterGetCurrRecord()
    var
        SingleIns: codeunit "Single Instance";
    begin
        SingleIns.SetValue(rec."Order No.");
        SingleIns.SetValue2(rec."No.");
    end;


}
