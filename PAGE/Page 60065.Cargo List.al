page 50065 "Cargo List Page"
{
    // Caption = 'Add Batch No.';
    PageType = ListPart;
    SourceTable = Cargo;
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

                field("Location Code"; "Location Code")
                {
                    ApplicationArea = all;
                }

                field("Cargo Location"; "Cargo Location")
                {
                    ApplicationArea = all;
                }
                field("Number of Equipments"; "Number of Equipments")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Batch No. field.';
                    Visible = false;
                }
                field("Container No."; "Container No.")
                {
                    ApplicationArea = all;
                }
                field("Sales Call off"; "Sales Call off")
                {
                    ApplicationArea = all;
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
                            rec."Cargo Location" := stp."Bin Code";
                            rec."Location Code" := stp."Loading Location";
                            rec."Line No." += 10000;
                            rec.Insert();
                        until stp.Next() = 0;
                    end;
                end;
            }


        }
    }
}
