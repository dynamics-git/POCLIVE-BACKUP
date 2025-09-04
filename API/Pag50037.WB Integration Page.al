page 50037 "Wb Integration Page"
{
    ApplicationArea = All;
    Caption = 'WB Integration Page';
    PageType = List;
    SourceTable = "WB Integration API Table";
    UsageCategory = Administration;
    MultipleNewLines = true;
    DeleteAllowed = false;
    // DelayedInsert = true;
    InsertAllowed = false;
    Editable = true;
    AutoSplitKey = false;
    ModifyAllowed = false;


    layout
    {
        area(content)
        {
            repeater(General)
            {
                field("DocumentNo."; rec."DocumentNo.")
                {
                    ApplicationArea = all;
                    //Editable = false;


                }
                field("Type"; Rec."Type")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Type field.';
                }
                field("Line No."; Rec."Line No.")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Line No. field.';
                    //Editable = false;

                }
                field("Qty From WB"; Rec."Qty From WB")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Qty From WB field.';
                    //Editable = false;

                }
                // field("Original Quantity"; "Original Quantity")
                // {
                //     ApplicationArea = all;
                // }
                field("Delivery No."; Rec."Delivery No.")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Delivery No. field.';
                    //Editable = false;

                }
                field("Vehicle/Equipment No."; Rec."Vehicle/Equipment No.")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Vehicle/Equipment No. field.';
                    //Editable = false;

                }
                field("WB Ticket No."; Rec."WB Ticket No.")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the WB Ticket No. field.';
                    //Editable = false;

                }
                field("Bin Code"; rec."Bin Code")
                {
                    ApplicationArea = all;
                    trigger OnLookup(var Text: Text): Boolean
                    var
                        BIN: Record Bin;
                    begin
                        BIN.Reset();

                        if BIN.FindFirst() then begin
                            if Page.RunModal(Page::"Bin List", BIN) = Action::LookupOK then Rec."Bin Code" := BIN."Code"
                        end;
                    end;

                    trigger OnValidate()
                    var
                        BIN2: Record Bin;
                    begin
                        BIN2.reset();
                        BIN2.SetRange(Code, rec."Bin Code");
                        if not bin2.FindFirst() then
                            Error('This BIN Code %1 does not belongs to any BIN code ', rec."Bin Code");
                    end;
                }
                field("Bin Code to"; rec."Bin Code to")
                {
                    ApplicationArea = all;
                    trigger OnLookup(var Text: Text): Boolean
                    var
                        BIN: Record Bin;
                    begin
                        BIN.Reset();

                        if BIN.FindFirst() then begin
                            if Page.RunModal(Page::"Bin List", BIN) = Action::LookupOK then Rec."Bin Code" := BIN."Code"
                        end;
                    end;

                    trigger OnValidate()
                    var
                        BIN2: Record Bin;
                    begin
                        BIN2.reset();
                        BIN2.SetRange(Code, rec."Bin Code");
                        if not bin2.FindFirst() then
                            Error('This BIN Code %1 does not belongs to any BIN code ', rec."Bin Code");
                    end;
                }
                field("Inspection No."; "Inspection No.")
                {
                    ApplicationArea = all;
                }
                field("Inspection Deleted"; "Inspection Deleted")
                {
                    ApplicationArea = all;
                }
                field("Tanker No."; "Tanker No.")
                {
                    ApplicationArea = all;
                }
                field("Isotank No."; "Isotank No.")
                {
                    ApplicationArea = all;
                }
                field(Mill; Mill)
                {
                    ApplicationArea = all;
                }
                field(Closed; Closed)
                {
                    ApplicationArea = all;
                    Editable = true;
                }


            }
        }
    }
    actions
    {
        area(Processing)
        {
            action("Create Inspection")
            {
                trigger OnAction()
                begin
                    rec.CreateInspectionDataSheets();
                end;
            }
            action("Show Inspection")
            {
                trigger OnAction()
                var
                    Insp: Record "Inspection Datasheet Header";
                begin
                    Insp.Reset();
                    Insp.SetRange("No.", rec."Inspection No.");
                    if FindFirst() then
                        page.Run(page::"Inspection Data Sheet", Insp)
                    else
                        Error('Inspection for this Line does not exists');
                end;
            }

            //tmy // ADARSH // 4-2-25 // delete the created inspection if user inserts the wrong data from API
            action("Remove Inspection")
            {
                ApplicationArea = all;
                trigger OnAction()
                var
                    inspect: Record "Inspection Datasheet Header";
                begin
                    inspect.Reset();
                    inspect.SetRange("No.", rec."Inspection No.");
                    if inspect.FindFirst() then begin
                        if Confirm('Are you sure you want to delete Inspection ' + rec."Inspection No." + '?', false) then
                            inspect.Delete();
                        rec."Inspection Deleted" := true;
                        rec.Modify();
                    end
                    else
                        Message('Inspection cannot be found');
                end;
            }

            action(Closed)
            {
                ApplicationArea = all;
                trigger OnAction()
                begin
                    if rec.Closed = false then
                        rec.Closed := true
                    else
                        rec.Closed := false;

                    rec.Modify();
                end;
            }
            // TMY / ADARSH / 4-5-
        }
    }
}
