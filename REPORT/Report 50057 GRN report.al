report 50057 "GRN Report"
{
    Caption = 'GRN Report';
    DefaultLayout = RDLC;
    RDLCLayout = './src/RDLC/GRN Report.rdlc';
    //PreviewMode = PrintLayout;
    ApplicationArea = All;
    UsageCategory = ReportsAndAnalysis;

    dataset
    {
        dataitem("Warehouse Entry"; "Warehouse Entry")
        {
            // RequestFilterFields = "Bin Code";
            DataItemTableView = sorting("Entry No.") where("Entry Type" = filter('Positive Adjmt.'),
            "Source Document" = filter('P. Order'),
             "Whse. Document Type" = filter('Receipt'));
            column(Source_No_; "Source No.")
            {

            }
            column(Source_Document; "Source Document")
            {

            }
            column(Entry_Type; "Entry Type")
            {

            }
            column(Item_No_; "Item No.")
            {

            }
            column(Description; Description)
            {

            }
            column(ExtDocNo; ExtDocNo)
            {

            }
            column(Registering_Date; "Registering Date")
            {

            }
            column(Quantity; Quantity)
            {

            }
            column(Start_Date; "Start Date")
            {

            }
            column(End_Date; "End Date")
            {

            }
            column(Dimensions; Dimensions)
            {

            }
            column(Bin_Code; "Bin Code")
            {

            }
            column(PRNo; PRNo)
            {

            }
            column(VendorDo; VendorDo)
            {

            }
            column(User_ID; "User ID")
            {

            }
            column(SystemCreatedAt; SystemCreatedAt)
            {

            }
            column(Lot_No_; "Lot No.")
            {

            }
            column(Whse__Document_No_; "Whse. Document No.")
            {

            }
            column(AssgnUser; AssgnUser)
            {

            }
            column(Unit_of_Measure_Code; "Unit of Measure Code")
            {

            }
            // dataitem(Item; Item)
            // {
            //     DataItemLink = "No." = field("Item No.");
            //     // RequestFilterFields = "PACKED ITEM";

            //     column(PACKED_ITEM; "PACKED ITEM")
            //     {

            //     }


            dataitem("Default Dimension"; "Default Dimension")
            {
                DataItemLinkReference = "Warehouse Entry";
                DataItemTableView = sorting("Dimension Code") where("Dimension Code" = filter(= 'BUSINESSGROUP'));
                DataItemLink = "No." = field("Item No.");
                RequestFilterFields = "Dimension Value Code";
                RequestFilterHeading = 'Business Group';
                column(Dimension_Value_Code;
                "Dimension Value Code")
                {

                }
            }
            // trigger OnAfterGetRecord()
            // var
            // begin
            // end;

            // }
            trigger OnAfterGetRecord()
            var
                ILE: Record "Item Ledger Entry";
                PostTranShp: Record "Transfer Shipment Header";
                Items: Record Item;
                WhsRcpt: Record "Posted Whse. Receipt Header";
                PurchLine: Record "Purchase header";
                Default: Record "Default Dimension";
            begin
                Items.Reset();
                Items.SetRange("No.", "Item No.");
                if Items.FindFirst() then
                Default.Reset();
                // Default.SetFilter("Dimension Code", Dimensions);
                Default.SetRange("No.", Items."No.");
                if Default.FindFirst() then begin
                    PurchLine.Reset();
                    // PurchLine.SetRange("Document Type",PurchLine."Document Type"::);
                    PurchLine.SetRange("No.", "Source No.");
                    if PurchLine.FindFirst() then begin
                        PRNo := PurchLine."PR No.";
                    end;
                    WhsRcpt.Reset();
                    WhsRcpt.SetRange("No.", "Whse. Document No.");
                    if WhsRcpt.FindFirst() then begin
                        VendorDo := WhsRcpt."Vendor Shipment No.";
                        AssgnUser := WhsRcpt."Assigned User ID";
                    end;
                end;
            end;


            trigger OnPreDataItem()
            begin
                "Warehouse Entry".SetRange("Registering Date", "Start Date", "End Date");
                // PackedItemFilter := Item."PACKED ITEM";
                PRNo := '';
                VendorDo := '';
                AssgnUser := '';

            end;



        }
    }

    requestpage
    {
        AboutTitle = 'Teaching tip title';
        AboutText = 'Teaching tip content';
        layout
        {
            area(Content)
            {
                group("Date Filter")
                {

                    // field(Name; SourceExpression)
                    // {

                    // }
                    field("Start Date"; "Start Date")
                    {
                        ApplicationArea = all;
                        ShowMandatory = true;
                    }
                    field("End Date"; "End Date")
                    {
                        ApplicationArea = all;
                        ShowMandatory = true;
                    }

                    // field(Dimensions; Dimensions)
                    // {
                    //     ApplicationArea = all;
                    //     TableRelation = "Default Dimension"."No." where("Dimension Code" = filter('BUSINESSGROUP'));
                        // trigger OnValidate()
                        // var
                        //     DimValue: Record "Default Dimension";
                        // begin
                        //         DimValue.Reset();
                        //         DimValue.SetRange(m);
                        // end;


                        // trigger OnLookup(var Text: Text): Boolean
                        // var
                        //     DimValue: Record "Default Dimension";
                        //     DimList: Page "Default Dimensions";
                        //     SelctionFltr: CodeUnit SelectionFilterManagement;
                        //     RecRef: RecordRef;
                        // begin
                        //     DimValue.Reset();
                        //     DimValue.SetRange("Dimension Code", 'BUSINESSGROUP');
                        //     if PAGE.RunModal(PAGE::"Default Dimensions", DimValue) = ACTION::LookupOK then begin
                        //         // Initialize RecordRef with the current record
                        //         RecRef.GetTable(DimValue);
                        //         // Retrieve the selected dimension values as a filter string
                        //         Dimensions := SelctionFltr.GetSelectionFilter(RecRef, DimValue.FieldNo(DimValue."Dimension Value Code"));
                        //     end;
                        // end;

                    // }

                    // field(NewDim; NewDim)
                    // {
                    //     ApplicationArea = all;
                    //     TableRelation = "Default Dimension"."Dimension Code" where("Dimension Code" = Filter(= 'BUSINESSGROUP'));
                    // }
                }
            }
        }

        actions
        {
            area(processing)
            {
                action(LayoutName)
                {

                }
            }
        }
    }

    // rendering
    // {
    //     layout(LayoutName)
    //     {
    //         Type = Excel;
    //         LayoutFile = 'mySpreadsheet.xlsx';
    //     }
    // }

    var
        NewDim: code[20];
        AssgnUser: code[50];
        VendorDo: code[35];
        PRNo: Code[20];
        Dimensions: Code[20];
        "Start Date": Date;
        "End Date": Date;

        ExtDocNo: text[300];
        myInt: Integer;
}