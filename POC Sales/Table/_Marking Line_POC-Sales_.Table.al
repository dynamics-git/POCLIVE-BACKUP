table 50001 "Marking Line_POC-Sales"
{
    DataClassification = CustomerContent;
    fields
    {


        field(1; "Marking No."; Code[20])
        {
            Caption = 'Marking No.';
        }
        field(3; "Line No"; Integer)
        {
            Caption = 'Line No';
        }
        field(4; "Detail"; Text[100])
        {
            Caption = 'Detail';
        }
        field(5; "Detail Value"; Text[100])
        {
            Caption = 'Detail Value';
        }
        // field(6;"Marking Id";Guid){
        //     TableRelation = "Marking Header_POC-Sales".SystemId;
        // }


    }
    keys
    {
        key(Key1; "Marking No.", "Line No")
        {
            Clustered = true;
        }
    }
}
