page 50061 "Posted Transfer To Bin Subform"
{
    Caption = 'Posted Transfer To Bin Card';
    PageType = ListPart;
    SourceTable = "Posted Transfer to bin line";
    AutoSplitKey = true;
    MultipleNewLines = true;
    ModifyAllowed = false;


    layout
    {
        area(Content)
        {
            repeater(General)
            {
                field("Line No."; Rec."Line No.")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Line No. field.', Comment = '%';
                    Editable = false;

                }
                field("Document No."; Rec."Document No.")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Document No. field.', Comment = '%';
                    Editable = false;
                }
                field("Sourche Documment No."; Rec."Source Documment No.")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Sourche Documment No. field.', Comment = '%';
                }
                field("Sourche No."; Rec."Source Line No.")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Sourche No. field.', Comment = '%';
                }

                field("Item No."; Rec."Item No.")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Item No. field.', Comment = '%';


                    trigger OnValidate()
                    var
                        Item: Record Item;
                        UOM: Record "Item Unit of Measure";
                    begin

                        Item.Reset();
                        Item.SetRange("No.", Rec."Item No.");
                        if Item.FindFirst() then begin
                            Rec."Item Category Code" := Item."Item Category Code";
                            Rec.Description := Item.Description;
                            Rec."Description 2" := Item."Description 2";
                            rec."Net Weight" := Item."Net Weight";
                            rec."Gross Weight" := Item."Gross Weight";
                            rec."PACKED ITEM" := Item."PACKED ITEM";
                            // TMY /ADARSH / 14-10-24
                            rec."POC UOM" := Item."POC Unit of Measure";
                            // Rec."Base Unit of Measure Code" := Item."Base Unit of Measure";
                            UOM.Reset();
                            UOm.SetRange("Item No.", Item."No.");
                            if UOM.FindFirst() then
                                rec."Base Unit of Measure Code" := UOM.Code;

                        end;
                    end;
                }
                field("Item Category Code"; Rec."Item Category Code")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Item Category Code field.', Comment = '%';
                }
                field(Description; Rec.Description)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Description field.', Comment = '%';
                }
                field("Description 2"; Rec."Description 2")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Description 2 field.', Comment = '%';
                }
                field("Transfer-from Code"; Rec."Transfer-from Code")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Transfer-from Code field.', Comment = '%';
                    Caption = 'Location';
                }

                field("Transfer-from Bin Code"; Rec."Transfer-from Bin Code")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Transfer-from Bin Code field.', Comment = '%';

                    trigger OnValidate()
                    begin
                        If Rec."Transfer-from Bin Code" = Rec."Transfer-To Bin Code" then
                            Rec.FieldError("Transfer-from Bin Code", 'Transfer- from Bin Code and Transfer-to Bin Code Can not be same.');

                    end;
                }
                field("Transfer-To Bin Code"; Rec."Transfer-To Bin Code")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Transfer-To Bin Code field.', Comment = '%';

                    trigger OnValidate()
                    begin
                        If Rec."Transfer-from Bin Code" = Rec."Transfer-To Bin Code" then
                            Rec.FieldError("Transfer-To Bin Code", 'Transfer-from Bin Code and Transfer-to Bin Code Can not be same.');
                    end;
                }
                field("Vehicle/Equipment No."; rec."Vehicle/Equipment No.")
                {
                    ApplicationArea = all;
                }
                field("WB Ticket No."; Rec."WB Ticket No.")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the WB Ticket No. field.', Comment = '%';

                }
                field("WB Qunatity "; Rec."WB Qunatity ")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the WB Qunatity field.', Comment = '%';
                }
                field("Product Net Weight"; "Net Weight")
                {
                    ApplicationArea = all;
                }
                field("Product Gross Weight"; "Gross Weight")
                {
                    ApplicationArea = all;
                }
                field("PACKED ITEM"; "PACKED ITEM")
                {
                    ApplicationArea = all;
                }
                field(Quantity; Rec.Quantity)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Quantity field.', Comment = '%';
                    trigger OnValidate()
                    begin
                        if rec.Quantity <> 0 then rec."Outstanding Quantity" := rec.Quantity;
                    end;
                }
                field("Unit of Measure"; Rec."Unit of Measure")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Unit of Measure field.', Comment = '%';
                }
                field("Base Unit of Measure"; Rec."Base Unit of Measure Code")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Unit of Measure field.', Comment = '%';
                    Caption = 'Base Unit of Measure';
                }
                field("POC UOM"; "POC UOM")
                {
                    ApplicationArea = all;
                }
                field("Quantity (Base)"; rec."Quantity (Base)")
                {
                    ApplicationArea = all;
                    Editable = false;
                }
                field("Spec ID"; Rec."Spec ID")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Spec ID field.', Comment = '%';
                    trigger OnValidate()
                    begin
                        CurrPage.Update();
                        rec.Modify();
                    end;
                }
                field(Remark; Rec.Remark)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Remark field.', Comment = '%';
                }
                field("Trans Type"; rec."Trans Type")
                {
                    ApplicationArea = all;
                }

            }
        }
    }

}
