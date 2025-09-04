table 50005 "Customer Rating"
{

    Caption = 'Customer Rating';
    DataClassification = CustomerContent;

    fields
    {
        field(1; "Item No."; Code[20])
        {
            Caption = 'Item No.';
            TableRelation = Item;
        }
        field(2; "Customer No."; Code[20])
        {
            Caption = 'Customer No.';
            TableRelation = Customer;
        }
        field(5; Inspected; Decimal)
        {
            CalcFormula = Sum("Inspection Receipt Header".Quantity WHERE("Customer No." = FIELD("Customer No."),
                                                                          "Item No." = FIELD("Item No."),
                                                                          "Posting Date" = FIELD("Date Filter"),
                                                                          "Rework Level" = CONST(0),
                                                                          Status = FILTER(true)));
            Caption = 'Inspected';
            Editable = false;
            FieldClass = FlowField;
        }
        field(6; Accepted; Decimal)
        {
            CalcFormula = Sum("Inspection Receipt Header"."Qty. Accepted" WHERE("Customer No." = FIELD("Customer No."),
                                                                                 "Item No." = FIELD("Item No."),
                                                                                 "Posting Date" = FIELD("Date Filter"),
                                                                                 "Rework Level" = CONST(0),
                                                                                 Status = FILTER(true)));
            Caption = 'Accepted';
            Editable = false;
            FieldClass = FlowField;
        }
        field(7; "Accepted UD"; Decimal)
        {
            CalcFormula = Sum("Inspection Receipt Header"."Qty. Accepted Under Deviation" WHERE("Customer No." = FIELD("Customer No."),
                                                                                                 "Item No." = FIELD("Item No."),
                                                                                                 "Posting Date" = FIELD("Date Filter"),
                                                                                                 "Rework Level" = CONST(0),
                                                                                                 Status = FILTER(true)));
            Caption = 'Accepted UD';
            Editable = false;
            FieldClass = FlowField;
        }
        field(8; Rework; Decimal)
        {
            CalcFormula = Sum("Inspection Receipt Header"."Qty. Rework" WHERE("Customer No." = FIELD("Customer No."),
                                                                               "Item No." = FIELD("Item No."),
                                                                               "Posting Date" = FIELD("Date Filter"),
                                                                               "Rework Level" = CONST(0),
                                                                               Status = FILTER(true)));
            Caption = 'Rework';
            Editable = false;
            FieldClass = FlowField;
        }
        field(9; Reject; Decimal)
        {
            CalcFormula = Sum("Inspection Receipt Header"."Qty. Rejected" WHERE("Customer No." = FIELD("Customer No."),
                                                                                 "Item No." = FIELD("Item No."),
                                                                                 "Posting Date" = FIELD("Date Filter"),
                                                                                 "Rework Level" = CONST(0),
                                                                                 Status = FILTER(true)));
            Caption = 'Reject';
            Editable = false;
            FieldClass = FlowField;
        }
        field(11; "Date Filter"; Date)
        {
            Caption = 'Date Filter';
            FieldClass = FlowFilter;
        }
    }

    keys
    {
        key(Key1; "Item No.", "Customer No.")
        {
        }
    }

    fieldgroups
    {
    }
}

