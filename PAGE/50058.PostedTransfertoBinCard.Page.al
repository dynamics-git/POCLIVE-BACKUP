page 50039 "Posted Transfer to Bin Card"
{
    Caption = 'Posted Transfer to Bin Card';
    PageType = Document;
    SourceTable = "Posted Transfer To Bin Header";
    ModifyAllowed = false;
    InsertAllowed = false;
    Editable = false;

    layout
    {
        area(Content)
        {
            Group(General)
            {
                field("No."; Rec."No.")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the No. field.', Comment = '%';
                }
                field("External Document No."; Rec."Source Document No.")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the External Document No. field.', Comment = '%';
                }

                field("Transfer-from Code"; Rec."Transfer-from Code")
                {
                    ApplicationArea = all;
                    Caption = 'Location';
                    ToolTip = 'Specifies the value of the Transfer-from Code field.', Comment = '%';

                }
                field("Posting Date"; Rec."Posting Date")
                {
                    ApplicationArea = all;
                    ToolTip = 'Specifies the value of the Posting Date field.', Comment = '%';
                }
                field("Assigned User ID"; Rec."Assigned User ID")
                {
                    ApplicationArea = all;
                    ToolTip = 'Specifies the value of the Assigned User ID field.', Comment = '%';
                }
                field(Status; Rec.Status)
                {
                    ApplicationArea = all;
                    ToolTip = 'Specifies the value of the Status field.', Comment = '%';
                }



            }
            part(TransferLines; "Posted Transfer To Bin Subform")
            {
                Editable = false;
                Caption = 'Transfer Bin Lines';
                ApplicationArea = all;
                SubPageLink = "Document No." = field("No.");
                UpdatePropagation = Both;
            }
            group("Address & Contact")
            {

                field("Transfer-from Name"; Rec."Transfer-from Name")
                {
                    ApplicationArea = all;
                    ToolTip = 'Specifies the value of the Transfer-to Name field.', Comment = '%';
                }
                field("Transfer-from Name 2"; Rec."Transfer-from Name 2")
                {
                    ApplicationArea = all;
                    ToolTip = 'Specifies the value of the Transfer-to Name 2 field.', Comment = '%';
                }
                field("Transfer-from Address"; Rec."Transfer-from Address")
                {
                    ApplicationArea = all;
                    ToolTip = 'Specifies the value of the Transfer-to Address field.', Comment = '%';
                }
                field("Transfer-from Address 2"; Rec."Transfer-from Address 2")
                {
                    ApplicationArea = all;
                    ToolTip = 'Specifies the value of the Transfer-to Address 2 field.', Comment = '%';
                }
                field("Transfer-from City"; Rec."Transfer-from City")
                {
                    ApplicationArea = all;
                    ToolTip = 'Specifies the value of the Transfer-to City field.', Comment = '%';
                }
                field("Transfer-from Post Code"; Rec."Transfer-from Post Code")
                {
                    ApplicationArea = all;
                    ToolTip = 'Specifies the value of the Transfer-to Post Code field.', Comment = '%';
                }
                field("Transfer-from County"; Rec."Transfer-from County")
                {
                    ApplicationArea = all;
                    ToolTip = 'Specifies the value of the Transfer-to County field.', Comment = '%';
                }
                field("Transfer-from Contact"; Rec."Transfer-from Contact")
                {
                    ApplicationArea = all;
                    ToolTip = 'Specifies the value of the Transfer-to Contact field.', Comment = '%';
                }


            }
            group(Shipment)
            {
                field("Shipment Date"; Rec."Shipment Date")
                {
                    ApplicationArea = all;
                    ToolTip = 'Specifies the value of the Shipment Date field.', Comment = '%';
                }
                field("Shipment Method Code"; Rec."Shipment Method Code")
                {
                    ApplicationArea = all;
                    ToolTip = 'Specifies the value of the Shipment Method Code field.', Comment = '%';
                }
                field("Shipping Agent Service Code"; Rec."Shipping Agent Service Code")
                {
                    ApplicationArea = all;
                    ToolTip = 'Specifies the value of the Shipping Agent Service Code field.', Comment = '%';
                }
                field("Shipping Agent Code"; Rec."Shipping Agent Code")
                {
                    ApplicationArea = all;
                    ToolTip = 'Specifies the value of the Shipping Agent Code field.', Comment = '%';
                }
                field("Receipt Date"; Rec."Receipt Date")
                {
                    ApplicationArea = all;
                    ToolTip = 'Specifies the value of the Receipt Date field.', Comment = '%';
                }
            }
        }


    }
}
