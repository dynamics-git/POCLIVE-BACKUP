page 50059 "Yield List"
{
    PageType = List;
    // ApplicationArea = All;
    // UsageCategory = Administration;
    SourceTable = Yield;
    AutoSplitKey = true;
    DelayedInsert = true;

    layout
    {
        area(Content)
        {
            repeater(GroupName)
            {

                field("Oil type"; rec."Oil type")
                {
                    ApplicationArea = All;

                    // trigger OnValidate()
                    // begin
                    //     if "Oil type" =
                    // end;


                }
                field("Ref ID"; rec."Ref ID")
                {
                    ApplicationArea = all;
                }
                field("OIL%"; rec."OIL%")
                {
                    ApplicationArea = all;
                    trigger OnValidate()
                    var
                        Yield: Record Yield;
                    begin
                        Yield.Reset();
                        Yield.SetRange("No.", rec."No.");
                        if Yield.FindFirst() then
                            repeat
                                if (rec."Oil type" = Yield."Oil type") AND (rec."OIL%" = Yield."OIL%") then
                                    Error('The Oil type %1 and the Oil% %1 already exists', rec."Oil type", rec."OIL%");
                            until Yield.Next() = 0;
                        if (rec."Oil type" = rec."Oil type"::CPKO) AND (rec."OIL%" <> rec."OIL%"::"100%") then Error('For Oil Type CPKO the Oil % will always be 100%');
                        if (rec."Oil type" = rec."Oil type"::Blank) AND (rec."OIL%" <> rec."OIL%"::Blank) then Error('For Oil type Blank the Oil % will always be Blank');
                        if (rec."Oil type" = rec."Oil type"::RPS) AND (rec."OIL%" = rec."OIL%"::Blank) then Error('For Oil type RPS the Oil % will always be 60:40 or 50:50 or 100');
                        if (rec."Oil type" = rec."Oil type"::CPO) AND (rec."OIL%" = rec."OIL%"::Blank) then Error('For Oil type CPO the Oil % will always be 60:40 or 50:50 or 100');
                    end;
                }
                field(Yield; rec.Yield)
                {
                    ApplicationArea = all;
                    trigger OnValidate()
                    begin
                        if (rec."Oil type" = rec."Oil type"::Blank) AND (rec."OIL%" = rec."OIL%"::Blank) then Error('Cannot Put Yield if Oil type and Oil% are blank');
                        if (rec."Oil type" = rec."Oil type"::Blank) AND (rec."OIL%" <> rec."OIL%"::Blank) then Error('Cannot Put Yield if Oil% is blank');

                    end;
                }

            }

        }



    }


    actions
    {
        area(Processing)
        {
            action(ActionName)
            {
                ApplicationArea = All;

                trigger OnAction()
                begin

                end;
            }
        }
    }
    trigger OnNewRecord(BelowxRec: Boolean)
    begin
        NewLine();
    end;

    var
        myInt: Integer;
}