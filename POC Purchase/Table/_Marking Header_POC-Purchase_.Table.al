table 50702 "Marking Header_POC-Purchase"
{
    DataClassification = CustomerContent;
    fields
    {
        field(1; "Marking No."; Code[20])
        {
            Caption = 'Marking No.';
        }
        field(2; "Description"; Text[50]) //ask : for text length
        {
            Caption = 'Description';
        }
    }
}
