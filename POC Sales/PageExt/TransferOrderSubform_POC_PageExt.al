pageextension 50018 "Transfer Order Subform Ext" extends "Transfer Order Subform"
{
    layout
    {
        modify("Item No.")
        {
            trigger OnAfterValidate()
            var
                Item: Record Item;
                ItemUOM: Record "Item Unit of Measure";
            begin
                // TMY /ADARSH / 14-10-24
                Item.Reset();
                Item.SetRange("No.", rec."Item No.");
                if Item.FindFirst() then begin
                    rec."POC UOM" := Item."POC Unit of Measure";
                end;
                // TMY /ADARSH / 14-10-24

                ItemUOM.Reset();
                ItemUOM.SetRange("Item No.", rec."Item No.");
                if ItemUOM.FindFirst() then
                    rec."Base unit of Measure" := ItemUOM.Code;
                rec.Modify();
            end;
        }
        addafter("Unit of Measure")
        {
            field("Base unit of Measure"; rec."Base unit of Measure")
            {
                ApplicationArea = all;
                Visible = false;
            }
            field("POC UOM"; "POC UOM")
            {
                ApplicationArea = all;
            }
            field("Product Net Weight"; "Product Net Weight")
            {
                ApplicationArea = all;
                Visible = true;
            }
            field("Product Gross Weight"; "Product Gross Weight")
            {
                ApplicationArea = all;
                Visible = true;
            }
            field("Flexibag Tare Weight"; "Flexibag Tare Weight")
            {
                ApplicationArea = all;
                Visible = true;
            }



        }
        // Add changes to page layout here
        addafter(Description)
        {
            // TMY Adarsh / 3-05-24

            field("Delivery No."; rec."Delivery No.")
            {
                ApplicationArea = all;
            }
            field("Vehicle/Equipment No."; rec."Vehicle/Equipment No.")
            {
                ApplicationArea = all;
            }
            field("WB Ticket No."; rec."WB Ticket No.")
            {
                ApplicationArea = all;
            }
            field("Spec ID"; "Spec ID")
            {
                ApplicationArea = all;

            }
            field("Trans Type"; rec."Trans Type")
            {
                Caption = 'Transaction Type';
                ApplicationArea = all;
            }

            // TMY Adarsh / 3-05-24
            field("PACKED ITEM"; Rec."PACKED ITEM")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the value of the PACKED ITEM field.';
                trigger OnLookup(var Text: Text): Boolean
                var
                    PackedItem: Record "Packed Item";
                begin
                    if Page.RunModal(Page::"Packed Item", PackedItem) = Action::LookupOK then
                        Rec."PACKED ITEM" := PackedItem."Code";
                end;
            }
            // tmy adarsh // 23-1-25

            field(Closed; rec.Closed)
            {
                ApplicationArea = all;
            }

            // tmy adarsh // 23-1-25

        }

    }

    actions
    {
        // Add changes to page actions here
        addafter("&Line")
        {
            action("WB Integration Page")
            {
                ApplicationArea = all;
                RunObject = page "Wb Integration Page";
                RunPageLink = "DocumentNo." = FIELD("Document No.");
            }
        }
    }

    var
        myInt: Integer;
}