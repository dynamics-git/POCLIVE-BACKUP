tableextension 50003 "Customer_POC-Sales" extends Customer
{
    fields
    {
        field(50000; "To Buy Export Credit Insurance"; Text[30])
        {
            Caption = 'To Buy Export Credit Insurance';
            DataClassification = CustomerContent;
        }
        field(50001; "Proposed Amount"; Decimal)
        {
            Caption = 'Proposed Amount';
            DataClassification = CustomerContent;
        }
        field(50002; "Agent/Broker"; Text[30])
        {
            Caption = 'Agent/Broker';
            DataClassification = CustomerContent;
        }
        field(50003; "Broker Commission Rate"; Integer)
        {
            Caption = 'Broker Commission Rate';
            DataClassification = CustomerContent;
        }
        field(50004; "Status"; Option)
        {
            Caption = 'Status';
            OptionMembers = "Open","Pending Approval","Rejected","Approved";
            DataClassification = CustomerContent;
        }
        //CMMS
        field(50005; "Customer Loyalty"; Code[20])
        {
            DataClassification = ToBeClassified;
            Caption = 'Customer Loyalty';
        }
        field(50006; "Spec ID"; Code[20])
        {
            DataClassification = ToBeClassified;
            TableRelation = "Specification Header";
        }

        //TMY / AYAN / 091224 / adding boolean to input cust. qty in over shipment.
        field(50007; "Over Shipment"; Boolean)
        {
            DataClassification = ToBeClassified;
        }
        field(50010; "Type"; Option)
        {
            // Caption = 'Type';
            //TMY/Samia//260923
            Caption = 'Type (Export/Local)';
            // TMY /ADARSH / 30-5-25, need a new option Sundry
            OptionMembers = " ","Export","Local","Sundry";
            Editable = true;
        }
        // tmy adarsh // 17-7-25 // SST fileds requested 

        field(50011; "SST No."; Text[35])
        {
            DataClassification = ToBeClassified;
        }
         field(50012; "Exemption Certificate Number"; Text[35])
        {
            DataClassification = ToBeClassified;
            // ValuesAllowed = '-', ';';
        }
        field(50013; "Exemption Certificate Valid Date From"; Date)
        {
            DataClassification = ToBeClassified;
        }
        
        field(50014; "Exemption Certificate Valid Date to"; Date)
        {
            DataClassification = ToBeClassified;
        }
        // tmy adarsh // 17-7-25 // SST fileds requested 

    }
}
