tableextension 50200 "Fixed Asset Ext" extends "Fixed Asset"
{
    fields
    {
        field(50200; Equipment; Boolean)
        {
            Caption = 'Equipment';
            DataClassification = ToBeClassified;
        }
        field(50201; "Model No"; Code[20])
        {
            Caption = 'Model No.';
            DataClassification = ToBeClassified;
        }
        field(50202; OEM; Code[20])
        {
            Caption = 'OEM';
            DataClassification = ToBeClassified;
        }
        field(50203; "P&ID No"; Code[20])
        {
            Caption = 'P&ID No.';
            DataClassification = ToBeClassified;
        }
        // field(50204; Status; Option)
        // {
        //     OptionMembers = "Active","Inactive";
        //     Caption = 'Status';
        //     DataClassification = ToBeClassified;
        // }
        field(50205; Criticality; Option)
        {
            OptionMembers = "High", "Low";
            Caption = 'Criticality';
            DataClassification = ToBeClassified;
        }
        field(50206; "Area Code"; Option)
        {
            OptionMembers = "PROD";
            Caption = 'Area';
            DataClassification = ToBeClassified;
        }
        field(50207; "Process Fluid"; Code[50])
        {
            Caption = 'Process Fluid';
            DataClassification = ToBeClassified;
        }
        field(50208; "Line/Loop No"; Code[20])
        {
            Caption = 'Line\Loop No';
            DataClassification = ToBeClassified;
        }
        field(50209; "Responsibility Center"; Option)
        {
            OptionMembers = "MECH-MAINT";
            Caption = 'Responsibility Center';
            DataClassification = ToBeClassified;
        }
        field(50210; "Manufacturer Code"; Code[20])
        {
            Caption = 'Manufacturer Code';
            DataClassification = ToBeClassified;
        }
        field(50211; "SBU Code"; Code[20])
        {
            Caption = 'Sbu Code';
            DataClassification = ToBeClassified;
        }
        field(50212; "SBU2 Code"; Code[20])
        {
            Caption = 'Sbu2 Code';
            DataClassification = ToBeClassified;
        }
        field(50213; "PO No"; Code[20])
        {
            Caption = 'PO No';
            DataClassification = ToBeClassified;
        }
        field(50214; "Vendor Desc"; Text[100])
        {
            Caption = 'Vendor Description';
            DataClassification = ToBeClassified;
        }
        field(50215; "Route"; Option)
        {
            OptionMembers = " ";
            Caption = 'Route';
            DataClassification = ToBeClassified;
        }
        field(50216; "Instrumentation"; Code[20])
        {
            Caption = 'Instrumentation';
            DataClassification = ToBeClassified;
        }
        field(50217; "Junction Box No"; Code[20])
        {
            Caption = 'Junction Box No';
            DataClassification = ToBeClassified;
        }
        field(50218; "Calibration Range"; Text[50])
        {
            Caption = 'Calibration Range';
            DataClassification = ToBeClassified;
        }
        field(50219; "Installation Date"; Date)
        {
            Caption = 'Installation Date';
            DataClassification = ToBeClassified;
        }
        field(50220; "Purchase Price"; Decimal)
        {
            Caption = 'Purchase Price';
            DataClassification = ToBeClassified;
        }
        field(50221; "Priority Code"; Option)
        {
            OptionMembers = "1", "2", "3";
            Caption = 'Priority Code';
            DataClassification = ToBeClassified;
        }
        // field(50222; "Show in FA"; Boolean)
        // {
        //     Caption = 'ShowInFA';
        //     DataClassification = ToBeClassified;
        // }
        field(50223; "Modified By"; Code[50])
        {
            Caption = 'Modified By';
            DataClassification = ToBeClassified;
        }
        field(50224; "Lubricant"; Code[50])
        {
            Caption = 'Lubricant';
            DataClassification = ToBeClassified;
        }
        // field(50225; "Parent Equipment No."; Code[20])
        // {
        //     Caption = 'Parent Equpment No.';
        //     DataClassification = ToBeClassified;
        //     TableRelation = "Fixed Asset" where(Equipment = filter(<> false));
        //     trigger OnValidate()
        //     var
        //         RecEquipment: Record "Fixed Asset";
        //     begin
        //         RecEquipment.SetRange("Equipment", true);
        //         RecEquipment.SetRange("No.", "Parent Equipment No.");
        //         if RecEquipment.FindFirst() then begin
        //             "Parent Equipment Description" := RecEquipment.Description;
        //         end;
        //     end;
        // }
        // field(50226; "Parent Equipment Description"; Text[50])
        // {
        //     Caption = 'Parent Equpment Description';
        //     DataClassification = ToBeClassified;
        // }
        field(50227; "Additional Info"; Text[100])
        {
            Caption = 'Additional Info';
            DataClassification = ToBeClassified;
        }
    }
}
