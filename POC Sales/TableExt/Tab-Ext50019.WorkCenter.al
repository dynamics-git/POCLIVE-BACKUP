tableextension 50019 "Work Center" extends "Work Center"
{
    fields
    {
        field(50000; "No. of Machine"; Integer)
        {
            Caption = 'No. of Machine';
            DataClassification = ToBeClassified;
        }
        field(50001; "No. of Labour"; Integer)
        {
            Caption = 'No. of Labour';
            DataClassification = ToBeClassified;
        }
        field(50002; "Production Quantity"; Decimal)
        {
            Caption = 'Production Quantity';
            DataClassification = ToBeClassified;
        }
        field(50003; "Cost Driver"; Option)
        {
            Caption = 'Cost Driver';
            OptionCaption = 'Time,Units';
            OptionMembers = Time,Units;
        }
        field(50004; "Cost Method"; Option)
        {
            Caption = 'Cost Method';
            OptionCaption = 'Labour,Machine';
            OptionMembers = Labour,Machine;
        }
    }
    trigger OnAfterInsert()
    begin
        "Unit Cost Calculation" := "Unit Cost Calculation"::Units;
    end;
}
