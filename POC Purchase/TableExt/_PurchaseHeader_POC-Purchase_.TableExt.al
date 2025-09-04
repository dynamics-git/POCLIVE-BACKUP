tableextension 50700 "PurchaseHeader_POC-Purchase" extends "Purchase Header"
{
    fields
    {
        field(50700; "Packing Types"; Text[50])
        {
            Caption = 'Packing';
            DataClassification = CustomerContent;
        }
        field(50701; "Your Contract No"; Text[50])
        {
            Caption = 'Your Contract No';
            DataClassification = CustomerContent;
        }
        field(50702; "Broker Contract No"; Text[50])
        {
            Caption = 'Broker Contract No';
            DataClassification = CustomerContent;
        }
        field(50703; "Other Comments No"; Code[20])
        {
            Caption = 'Other Comments No';
            DataClassification = CustomerContent;
            //TableRelation = "Other Comment Header_POC-Purch"."Other Comment No";
        }
        field(50704; "Freight Term Code"; Text[50])
        {
            Caption = 'Freight Term Code';
            DataClassification = CustomerContent;
        }
        field(50705; "Marking No."; Code[20])
        {
            Caption = 'Marking No.';
            DataClassification = CustomerContent;
            // TableRelation = "Marking Header_POC-Sales"."Marking No.";
        }
        field(50706; "Vendor PO Date"; Date)
        {
            Caption = 'Vendor PO Date';
            DataClassification = CustomerContent;
        }
        field(50707; "Equipment Type"; Code[20])
        {
            Caption = 'Equipment Type';
            DataClassification = CustomerContent;
            // TableRelation = "Equipment Type_POC-Log_Shp";
        }
        field(50708; "Specification ID"; Code[20])
        {
            Caption = 'Specification ID';
            DataClassification = CustomerContent;
        }
        field(50709; "PR No."; Code[20])
        {
            Caption = 'PR No.';
            DataClassification = CustomerContent;
        }
        field(50710; "Incoterm"; Code[20])
        {
            Caption = 'Incoterm';
            DataClassification = CustomerContent;
            TableRelation = "Shipment Method";
        }
        field(50711; "Order Type"; Option)
        {
            Caption = 'Order Type';
            DataClassification = CustomerContent;
            OptionMembers = "General","Oil","TOLL";
            // NotBlank = true;
            trigger OnValidate()
            var
                PurchLine: Record "Purchase Line";
            begin
                PurchLine.Reset();
                PurchLine.SetFilter("Document Type", 'Order');
                PurchLine.SetRange("Document No.", rec."No.");
                if PurchLine.FindFirst() then
                    repeat
                        PurchLine."Order Type" := rec."Order Type";
                        PurchLine.Modify();
                    until PurchLine.Next() = 0;
            end;

        }
        field(50712; "Customer No."; Code[20])
        {
            Caption = 'Customer No.';
            DataClassification = CustomerContent;
        }
        field(50713; "Delivery No."; Decimal)
        {
            DataClassification = ToBeClassified;
        }
        field(50714; "WB Ticket No."; code[20])
        {
            DataClassification = ToBeClassified;
        }
        field(50715; "Vehicle/Equipment No."; Code[20])
        {
            DataClassification = ToBeClassified;
        }
        field(50716; "Trans Type"; Option)
        {
            DataClassification = ToBeClassified;
            OptionMembers = "25-PO RECEIVING";
        }
        field(50717; "Brooker"; code[50])
        {
            DataClassification = ToBeClassified;
            TableRelation = Vendor;
        }
        field(50718; Remark; text[2048])
        {
            DataClassification = CustomerContent;
        }

        field(50719; "Destination"; Code[20])
        {
            DataClassification = ToBeClassified;
            // TableRelation = "Port_POC-Log_Shp";
        }
        field(50720; "Reference 3"; Blob)
        {
            DataClassification = ToBeClassified;
        }
        field(50721; "Country Name"; Text[50])
        {
            DataClassification = ToBeClassified;
            Editable = false;
        }
        field(50722; "Terms & Conditions"; Text[1000])
        {
            DataClassification = ToBeClassified;
        }
        // tmy // adarsh // 8-1-25
        field(50723; Closed; Boolean)
        {
            DataClassification = ToBeClassified;
        }
        // tmy // adarsh // 8-1-25

    }
}
