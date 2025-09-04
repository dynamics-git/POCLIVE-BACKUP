tableextension 50202 "Approvals Activities Cue Ext" extends "Approvals Activities Cue"
{
    fields
    {
        field(50200; "Work Order to Approve"; Integer)
        {
            FieldClass = FlowField;
            CalcFormula = Count("Approval Entry" WHERE("Approver ID"=FIELD("User ID Filter"), "Table ID"=filter(50201), Status=FILTER(Open)));
            Caption = 'Work Order to Approve';
        }
    }
}
