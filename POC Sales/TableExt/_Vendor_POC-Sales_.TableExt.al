tableextension 50004 "Vendor_POC-Sales" extends Vendor
{
    fields
    {
        field(27003100; "Rework Location"; Code[20])
        {
            Description = 'QC1.00';
            TableRelation = Location;
            DataClassification = CustomerContent;
        }
        field(50000; "Status"; Option)
        {
            Caption = 'Status';
            OptionMembers = "Open","Pending Approval","Rejected","Approved";
            DataClassification = CustomerContent;
        }
        field(50001; "Valid From"; Date)
        {
            Caption = 'Valid From';
            DataClassification = CustomerContent;
        }
        field(50002; "Co. Reg No"; Text[20])
        {
            Caption = 'Co. Reg No';
            DataClassification = CustomerContent;
        }
        field(50003; "Order Type"; Option)
        {
            Caption = 'Order Type';
            OptionMembers = "Manufacturing","PO Contract Tolling","PO- Non-Contract"," Manufacture-Packed Product","PO- Non-Stock";
            DataClassification = CustomerContent;
        }
        field(50004; "Delivery Method"; Code[20])
        {
            Caption = 'Delivery Method';
            DataClassification = CustomerContent;
            TableRelation = "Delivery Method_POC-Sales "."Delivery Method No";
        }
        field(50005; "Your Reference"; Text[35])
        {
            DataClassification = ToBeClassified;
        }
    }
}
