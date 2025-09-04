tableextension 50038 GLAccountExt extends "G/L Account"
{
    fields
    {
        field(50000; "Date Filter 2"; Date)
        {
            Caption = 'Previous month (Current Year)';
            FieldClass = FlowFilter;
        }
        field(50001; "Date Filter 3"; Date)
        {
            Caption = 'Year To Date (Current Year)';
            FieldClass = FlowFilter;
        }
        field(50002; "Date Filter 4"; Date)
        {
            Caption = 'Year To Date (Previous Year)';
            FieldClass = FlowFilter;
        }
        field(50003; "Date Filter 5"; Date)
        {
            Caption = 'Current month (Previous Year)';
            FieldClass = FlowFilter;
        }
    }
}
