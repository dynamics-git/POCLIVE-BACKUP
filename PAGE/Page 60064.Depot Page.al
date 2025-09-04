page 50064 "Depot List Page"
{
    // Caption = 'Add Batch No.';
    PageType = ListPart;
    SourceTable = Depot;
    DeleteAllowed = true;
    AutoSplitKey = true;
    // ModifyAllowed = true;
    MultipleNewLines = true;
    ModifyAllowed = true;

    layout
    {
        area(Content)
        {
            repeater(General)
            {
                field("Sales Call off"; "Sales Call off")
                {
                    ApplicationArea = all;
                }
                field("Container No."; "Container No.")
                {
                    ApplicationArea = all;
                }
                field(Depot; rec.Depot)
                {
                    ApplicationArea = all;
                    trigger OnLookup(var Text: Text): Boolean
                    var
                        depotOpt: Record "Depot Options";
                    begin
                        depotOpt.Reset();
                        if depotOpt.FindFirst() then
                            if Page.RunModal(Page::"Depot Option Page", depotOpt) = Action::LookupOK then
                                rec.Depot := depotOpt.Depot;
                    end;

                    trigger OnValidate()
                    var
                        depotOpt: Record "Depot Options";

                    begin
                        depotOpt.Reset();
                        depotOpt.SetRange(Depot, rec.Depot);
                        if not depotOpt.FindFirst() then
                            Error('%1 is not Valid', rec.Depot);
                    end;
                }
                // field("Line No."; Rec."Line No.")
                // {
                //     ApplicationArea = All;
                //     ToolTip = 'Specifies the value of the Line No. field.', Comment = '%';
                // }
                field(Charges; Charges)
                {
                    ApplicationArea = all;
                    Visible = false;

                }
                field("Depot Location"; "Depot Location")
                {
                    ApplicationArea = all;
                    Visible = false;
                }
                field("Currency Code"; "Currency Code")
                {
                    ApplicationArea = all;
                    Visible = false;
                }



            }
        }


    }
    actions
    {
        area(Processing)
        {
            action("Insert Container No.")
            {
                ApplicationArea = All;
                Caption = 'Insert Container No.';
                // Promoted = true;
                // PromotedCategory = Process;
                Image = Post;
                Visible = true;

                trigger OnAction()
                var
                    Stp: Record "Sales_Trip_Planner_POC-Log_Shp";
                begin
                    Stp.Reset();
                    stp.SetRange("Booking No.", rec."Booking No.");
                    if Stp.Find('-') then begin
                        repeat
                            rec.Init();
                            rec."Container No." := Stp."Vehicle/Equipment No.";
                            rec."Sales Call off" := Stp."Call-Off No.";
                            rec."Line No." += 10000;
                            rec.Insert();
                        until
                        stp.Next() = 0;
                    end;
                end;
            }


        }
    }

}
