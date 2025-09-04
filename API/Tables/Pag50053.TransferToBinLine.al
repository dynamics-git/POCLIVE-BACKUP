page 50053 "Transfer To Bin Line"
{
    APIGroup = 'poc';
    APIPublisher = 'tecsa';
    APIVersion = 'v1.0';
    Caption = 'transferToBinLine';
    DelayedInsert = true;
    EntityName = 'transferToBinLine';
    EntitySetName = 'transferToBinLines';
    PageType = API;
    SourceTable = "Transfer To Bin Line";
    ODataKeyFields = SystemId;

    layout
    {
        area(Content)
        {
            repeater(General)
            {
                field(ID; Rec.SystemId)
                {
                    Caption = 'SystemId';
                }
                field("LineNo"; Rec."Line No.")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Line No. field.', Comment = '%';
                    // Editable = false;

                }
                field("DocumentNo"; Rec."Document No.")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Document No. field.', Comment = '%';
                    // Editable = false;
                }
                field("ItemNo"; Rec."Item No.")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Item No. field.', Comment = '%';




                }
                field("ItemCategoryCode"; Rec."Item Category Code")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Item Category Code field.', Comment = '%';
                }
                field(Description; Rec.Description)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Description field.', Comment = '%';
                }
                field("Description2"; Rec."Description 2")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Description 2 field.', Comment = '%';
                }
                field("TransferfromCode"; Rec."Transfer-from Code")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Transfer-from Code field.', Comment = '%';
                    // Caption = 'Location';
                }

                field("TransferfromBinCode"; Rec."Transfer-from Bin Code")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Transfer-from Bin Code field.', Comment = '%';


                }
                field("TransferToBinCode"; Rec."Transfer-To Bin Code")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Transfer-To Bin Code field.', Comment = '%';


                }
                field("VehicleEquipmentNo"; "Vehicle/Equipment No.")
                {
                    ApplicationArea = all;
                }
                field("WBTicketNo"; Rec."WB Ticket No.")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the WB Ticket No. field.', Comment = '%';

                }
                field("WBQunatity"; Rec."WB Qunatity ")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the WB Qunatity field.', Comment = '%';
                }
                field(Quantity; Rec.Quantity)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Quantity field.', Comment = '%';
                    trigger OnValidate()
                    begin
                        if rec.Quantity <> 0 then begin
                            rec."Outstanding Quantity" := rec.Quantity;
                        end;
                    end;
                }
                field("QuantityBase"; rec."Quantity (Base)")
                {
                    ApplicationArea = all;
                }
                // field("Outstanding_Qty";"Outstanding Qty. (Base)"){
                //     ApplicationArea = all;
                // }
                field("Outstanding_Quantity"; "Outstanding Quantity")
                {
                    ApplicationArea = all;
                }
                field("ProductNetWeight"; rec."Net Weight")
                {
                    ApplicationArea = all;
                }
                field("ProductGrossWeight"; "Gross Weight")
                {
                    ApplicationArea = all;
                }
                field("PACKEDITEM"; "PACKED ITEM")
                {
                    ApplicationArea = all;
                }
                // field("Outstanding_Quantity"; "Outstanding Qty. (Base)")
                // {
                //     ApplicationArea = all;
                // }
                field("BaseUnitofMeasureCode"; Rec."Base Unit of Measure Code")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Unit of Measure field.', Comment = '%';
                    // Caption = 'Unit of Measure';
                }

                field("SpecID"; Rec."Spec ID")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Spec ID field.', Comment = '%';

                }
                field(Remark; Rec.Remark)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Remark field.', Comment = '%';
                }
                field("JournalTemplateName"; Rec."Journal Template Name")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Journal Template Name field.', Comment = '%';
                    TableRelation = "Item Journal Template";
                    Visible = false;
                }
                field("JournalBatchName"; Rec."Journal Batch Name")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Journal Batch Name field.', Comment = '%';
                    TableRelation = "Item Journal Batch" where("Journal Template Name" = field("Journal Template Name"));
                    Visible = false;
                }
                // tmy adarsh // 23-1-25

                field(Closed; rec.Closed)
                {
                    ApplicationArea = all;
                }

                // tmy adarsh // 23-1-25
            }
        }
    }
}
