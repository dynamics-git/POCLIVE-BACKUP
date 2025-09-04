table 50003 "Other Comment Line_POC-Sales "
{
    DataClassification = CustomerContent;
    fields
    {
        field(1; "Other Comment No"; Code[20])
        {
            Caption = 'Other Comment No';
        }
        field(2; "Line No"; Integer)
        {
            Caption = 'Line No';
        }
        field(3; "Detail"; Text[100])
        {
            Caption = 'Detail';
        }
        field(4; "Detail Value"; Text[100])
        {
            Caption = 'Detail Value';
        }
    }
    keys
    {
        key(Key1; "Other comment No", "Line No")
        {
        }
    }
}
