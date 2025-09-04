table 50703 "Marking Line_POC-Purchase"
{
    DataClassification = CustomerContent;
    fields
    {
        field(1; "Marking No."; Code[20])
        {
            Caption = 'Marking No.';
        }
        field(2; "Line No"; Integer)
        {
            Caption = 'Line No';
            Editable = false;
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
        key(Key1; "Marking No.", "Line No")
        {
        }
    }
}
