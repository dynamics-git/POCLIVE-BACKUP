tableextension 50000 "Company Information_POC-Sales" extends "Company Information"
{
    fields
    {
        field(50000; "RSPO Certificate Name"; Text[20])
        {
            Caption = 'RSPO Certificate Name';
            DataClassification = CustomerContent;
        }
        field(50001; "RSPO Certificate Number"; Text[20])
        {
            Caption = 'RSPO Certificate Number';
            DataClassification = CustomerContent;
        }
        field(50002; "RSPO Certificate Expiry Date"; Date)
        {
            Caption = 'RSPO Certificate Expiry Date';
            DataClassification = CustomerContent;
        }
        field(50003; "EXEMPTION CERTIFICATE NO"; code[20])
        {
            DataClassification = ToBeClassified;
        }
        // TMY / Adarsh / 13-3-25
        field(50004; "Description of Goods Logo"; blob)
        {
            DataClassification = ToBeClassified;
            SubType = Bitmap;
        }
        // TMY / Adarsh / 13-3-25

    }
}
