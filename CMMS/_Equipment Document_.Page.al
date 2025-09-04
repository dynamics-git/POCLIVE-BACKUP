page 50202 "Equipment Document"
{
    Caption = 'Equipment Document';
    PageType = Document;
    SourceTable = "Fixed Asset";

    layout
    {
        area(content)
        {
            group(Equipment)
            {
                field("No."; Rec."No.")
                {
                    ApplicationArea = All;
                    Caption = 'Equipment No.';
                    ToolTip = 'Specifies the number of the involved entry or record, according to the specified number series.';
                }
                field(Description; Rec.Description)
                {
                    ApplicationArea = All;
                    Caption = 'Equipment Description';
                    ToolTip = 'Specifies a description of the fixed asset.';
                }
                field("FA Class Code"; Rec."FA Class Code")
                {
                    ApplicationArea = All;
                    Caption = 'Class/Category';
                    ToolTip = 'Specifies the class that the fixed asset belongs to.';
                }
                field("FA Location Code"; Rec."FA Location Code")
                {
                    ApplicationArea = All;
                    Caption = 'FA Location Code';
                    ToolTip = 'Specifies the location, such as a building, where the fixed asset is located.';
                }
                field("Model No."; Rec."Model No")
                {
                    ApplicationArea = All;
                    Caption = 'Model No.';
                }
                field(OEM; Rec.OEM)
                {
                    ApplicationArea = All;
                    Caption = 'OEM';
                }
                field("P&ID No."; Rec."P&ID No")
                {
                    ApplicationArea = All;
                    Caption = 'P/ID No.';
                }
                field(Inactive; Rec.Inactive)
                {
                    ApplicationArea = All;
                    Caption = 'Inactive Status';
                }
                // field(Status; Rec.Status)
                // {
                //     ApplicationArea = All;
                //     Caption = 'Status';
                // }
                field("Search Description"; Rec."Search Description")
                {
                    ApplicationArea = All;
                    Caption = 'Search Name';
                    ToolTip = 'Specifies a search description for the fixed asset.';
                }
                field(Criticality; Rec.Criticality)
                {
                    ApplicationArea = All;
                    Caption = 'Criticality';
                }
                field("Area Code"; Rec."Area Code")
                {
                    ApplicationArea = All;
                    Caption = 'Area';
                }
                field("Serial No."; Rec."Serial No.")
                {
                    ApplicationArea = All;
                    Caption = 'Serial No.';
                    ToolTip = 'Specifies the fixed asset''s serial number.';
                }
                field("Process Fluid"; Rec."Process Fluid")
                {
                    ApplicationArea = All;
                    Caption = 'Process Fluid';
                }
                field("Line/Loop No"; Rec."Line/Loop No")
                {
                    ApplicationArea = All;
                    Caption = 'Line/Loop No';
                }
                group(Group1)
                {
                    field("Responsibility Center"; Rec."Responsibility Center")
                    {
                        ApplicationArea = All;
                        Caption = 'Responsibility Center';
                    }
                    field("Warranty Date"; Rec."Warranty Date")
                    {
                        ApplicationArea = All;
                        Caption = 'Warranty Expires On';
                        ToolTip = 'Specifies the warranty expiration date of the fixed asset.';
                    }
                    field("Main Asset/Component"; Rec."Main Asset/Component")
                    {
                        ApplicationArea = All;
                        Caption = 'Main Asset/Component';
                        ToolTip = 'Specifies if the fixed asset is a main fixed asset or a component of a fixed asset.';
                    }
                    field("Component of Main Asset"; Rec."Component of Main Asset")
                    {
                        ApplicationArea = All;
                        Caption = 'Component of Main Asset';
                        ToolTip = 'Specifies the number of the main fixed asset.';
                    }
                    field("Manufacturer Code"; Rec."Manufacturer Code")
                    {
                        ApplicationArea = All;
                        Caption = 'Manufacturer Code';
                    }
                    field("SBU Code"; Rec."SBU Code")
                    {
                        ApplicationArea = All;
                        Caption = 'Sbu Code';
                    }
                    field("SBU2 Code"; Rec."SBU2 Code")
                    {
                        ApplicationArea = All;
                        Caption = 'Sbu2 Code';
                    }
                    field("PO No"; Rec."PO No")
                    {
                        ApplicationArea = All;
                        Caption = 'PO Number';
                    }
                    field("Vendor No."; Rec."Vendor No.")
                    {
                        ApplicationArea = All;
                        Caption = 'Vendor No.';
                        ToolTip = 'Specifies the number of the vendor from which you purchased this fixed asset.';
                    }
                    field("Vendor Desc"; Rec."Vendor Desc")
                    {
                        ApplicationArea = All;
                        Caption = 'Vendor Description';
                    }
                }
                group(Group2)
                {
                    field(Route; Rec.Route)
                    {
                        ApplicationArea = All;
                        Caption = 'Route';
                    }
                    field(Instrumentation; Rec.Instrumentation)
                    {
                        ApplicationArea = All;
                        Caption = 'Instrumentation';
                    }
                    field("Junction Box No"; Rec."Junction Box No")
                    {
                        ApplicationArea = All;
                        Caption = 'Junction Box No';
                    }
                    field("Calibration Range"; Rec."Calibration Range")
                    {
                        ApplicationArea = All;
                        Caption = 'Calibration Range';
                    }
                    field("Modified By"; Rec."Modified By")
                    {
                        ApplicationArea = All;
                        Caption = 'Modified By';
                        Editable = false;
                    }
                    field("Installation Date"; Rec."Installation Date")
                    {
                        ApplicationArea = All;
                        Caption = 'Installation Date';
                    }
                    field("Purchase Price"; Rec."Purchase Price")
                    {
                        ApplicationArea = All;
                        Caption = 'Purchase Price';
                    }
                    field("Priority Code"; Rec."Priority Code")
                    {
                        ApplicationArea = All;
                        Caption = 'Priority Code';
                    }
                    // field("Show in FA"; Rec."Show in FA")
                    // {
                    //     ApplicationArea = All;
                    //     Caption = 'ShowInFA';
                    // }
                    field(SystemModifiedAt; Rec.SystemModifiedAt)
                    {
                        ApplicationArea = All;
                        Caption = 'Last Date Modified';
                    }
                }
                group(Group3)
                {
                    field("Under Maintenance"; Rec."Under Maintenance")
                    {
                        ApplicationArea = All;
                        Caption = 'Under Maintenance';
                    }
                    field("Next Service Date"; Rec."Next Service Date")
                    {
                        ApplicationArea = All;
                        Caption = 'Next Service Date';
                    }
                    field(Lubricant; Rec.Lubricant)
                    {
                        ApplicationArea = All;
                        Caption = 'Lubricant';
                    }
                    // field("Parent Equipment No."; Rec."Parent Equipment No.")
                    // {
                    //     ApplicationArea = All;
                    //     Caption = 'Parent Equipment No.';
                    // }
                    // field("Parent Equipment Description"; Rec."Parent Equipment Description")
                    // {
                    //     ApplicationArea = All;
                    //     Caption = 'Parent Equipment Description';
                    // }
                    field("Additional Info"; Rec."Additional Info")
                    {
                        ApplicationArea = All;
                        Caption = 'Additional Info';
                    }
                }
            }
            part("Bill Of Materials"; "Bill Of Materials")
            {
                SubPageLink = "Equipment No."=field("No.");
                ApplicationArea = All;
                Caption = 'Bill Of Materials';
            }
            part("Child Equipment"; "Child Equipment")
            {
                SubPageLink = "Main Asset/Component"=filter(='Component'), "Component of Main Asset"=field("No.");
                ApplicationArea = All;
                Caption = 'Child Equipment';
            }
        }
    }
    trigger OnAfterGetRecord()
    var
        RecUser: Record User;
        RecGuid: Guid;
        RecVendor: Record "Vendor";
    begin
        RecGuid:=Rec.SystemModifiedBy;
        RecUser.SetRange("User Security ID", RecGuid);
        If RecUser.FindFirst()then begin
            Rec."Modified By":=RecUser."User Name";
        end;
        RecVendor.SetRange("No.", Rec."Vendor No.");
        if RecVendor.FindFirst()then begin
            Rec."Vendor Desc":=RecVendor.Name;
        end;
    end;
    trigger OnNewRecord(BelowxRec: Boolean)
    begin
        Rec.Equipment:=true;
        Rec.Modify();
    end;
}
