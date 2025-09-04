page 50436 "Inspect Prod. Order Routing"
{
    // version QC1.00

    //  Software Technologies
    // -----------------------------------------
    // Project : Quality Control Addon
    // QC1.00.00
    // No. Sign          Dev     Date            Description
    // --------------------------------------------------------------------------
    // 01  QC1.00.00     GB   07-20-09  New Page.

    Caption = 'Prod. Order Routing';
    DataCaptionExpression = Caption;
    PageType = List;
    SourceTable = "Rework Routing Line";
    ApplicationArea = All;
    UsageCategory = Administration;

    layout
    {
        area(content)
        {
            repeater(Control1)
            {
                field("Schedule Manually"; "Schedule Manually")
                {
                    Visible = false;
                    ApplicationArea = All;
                }
                field("Operation No."; "Operation No.")
                {
                    ApplicationArea = All;
                }
                field("Previous Operation No."; "Previous Operation No.")
                {
                    Visible = false;
                    ApplicationArea = All;
                }
                field("Next Operation No."; "Next Operation No.")
                {
                    Visible = false;
                    ApplicationArea = All;
                }
                field(Type; Type)
                {
                    ApplicationArea = All;
                }
                field("No."; "No.")
                {
                    ApplicationArea = All;
                }
                field(Description; Description)
                {
                    ApplicationArea = All;
                }
                field("Starting Date-Time"; "Starting Date-Time")
                {
                    ApplicationArea = All;
                }
                field("Starting Time"; "Starting Time")
                {
                    Visible = false;
                    ApplicationArea = All;

                    trigger OnValidate();
                    begin
                        StartingTimeOnAfterValidate;
                    end;
                }
                field("Starting Date"; "Starting Date")
                {
                    Visible = false;
                    ApplicationArea = All;

                    trigger OnValidate();
                    begin
                        StartingDateOnAfterValidate;
                    end;
                }
                field("Ending Date-Time"; "Ending Date-Time")
                {
                    ApplicationArea = All;
                }
                field("Ending Time"; "Ending Time")
                {
                    Visible = false;
                    ApplicationArea = All;

                    trigger OnValidate();
                    begin
                        EndingTimeOnAfterValidate;
                    end;
                }
                field("Ending Date"; "Ending Date")
                {
                    Visible = false;
                    ApplicationArea = All;

                    trigger OnValidate();
                    begin
                        EndingDateOnAfterValidate;
                    end;
                }
                field("Setup Time"; "Setup Time")
                {
                    ApplicationArea = All;
                }
                field("Run Time"; "Run Time")
                {
                    ApplicationArea = All;
                }
                field("Wait Time"; "Wait Time")
                {
                    ApplicationArea = All;
                }
                field("Move Time"; "Move Time")
                {
                    ApplicationArea = All;
                }
                field("Fixed Scrap Quantity"; "Fixed Scrap Quantity")
                {
                    Visible = false;
                    ApplicationArea = All;
                }
                field("Scrap Factor %"; "Scrap Factor %")
                {
                    Visible = false;
                    ApplicationArea = All;
                }
                field("Send-Ahead Quantity"; "Send-Ahead Quantity")
                {
                    Visible = false;
                    ApplicationArea = All;
                }
                field("Concurrent Capacities"; "Concurrent Capacities")
                {
                    Visible = false;
                    ApplicationArea = All;
                }
                field("Unit Cost per"; "Unit Cost per")
                {
                    Visible = false;
                    ApplicationArea = All;
                }
                field("Expected Operation Cost Amt."; "Expected Operation Cost Amt.")
                {
                    Visible = false;
                    ApplicationArea = All;
                }
                field("Expected Capacity Ovhd. Cost"; "Expected Capacity Ovhd. Cost")
                {
                    Visible = false;
                    ApplicationArea = All;
                }
                field("Expected Capacity Need"; "Expected Capacity Need")
                {
                    Visible = false;
                    ApplicationArea = All;
                }
                field("Routing Status"; "Routing Status")
                {
                    Visible = false;
                    ApplicationArea = All;
                }
            }
        }
    }

    actions
    {
    }

    local procedure StartingTimeOnAfterValidate();
    begin
        CurrPage.UPDATE;
    end;

    local procedure StartingDateOnAfterValidate();
    begin
        CurrPage.UPDATE;
    end;

    local procedure EndingTimeOnAfterValidate();
    begin
        CurrPage.UPDATE;
    end;

    local procedure EndingDateOnAfterValidate();
    begin
        CurrPage.UPDATE;
    end;
}

