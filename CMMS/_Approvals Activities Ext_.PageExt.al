pageextension 50202 "Approvals Activities Ext" extends "Approvals Activities"
{
    layout
    {
        addafter("Requests to Approve")
        {
            field("Work Order to Approve"; Rec."Work Order to Approve")
            {
                ApplicationArea = Suite;
                ToolTip = 'Specifies requests for work order document that you must approve for other users before they can proceed.';

                trigger OnDrillDown()
                var
                    RequestToApprovePage: Page "Requests to Approve";
                    RequestToApproveRecord: Record "Approval Entry";
                begin
                    RequestToApproveRecord.SetFilter("Table ID", '50201');
                    RequestToApprovePage.SetTableView(RequestToApproveRecord);
                    RequestToApprovePage.Run();
                end;
            }
        }
    }
}
