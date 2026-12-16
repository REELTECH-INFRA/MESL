table 50106 "Posted Power Gen. Line"
{
    Caption = 'Posted Power Generation Line';
    DataClassification = CustomerContent;

    fields
    {
        field(1; "Document No."; Code[20])
        {
            Caption = 'Document No.';
            TableRelation = "Posted Power Gen. Header";
        }
        field(2; "Line No."; Integer)
        {
            Caption = 'Line No.';
        }
        field(3; "Turbine Code"; Code[20])
        {
            Caption = 'Turbine Code';
            TableRelation = "Generation Unit";
        }
        field(4; Station; Text[50])
        {
            Caption = 'Station';
        }
        field(5; "Generation Date"; Date)
        {
            Caption = 'Generation Date';
        }
        field(6; "Hourly Capacity (MWh)"; Decimal)
        {
            Caption = 'Hourly Capacity (MWh)';
            DecimalPlaces = 0 : 2;
        }
        field(7; "Daily Capacity (MWh)"; Decimal)
        {
            Caption = 'Daily Capacity (MWh)';
            DecimalPlaces = 0 : 2;
        }
        field(8; "Generated MWh"; Decimal)
        {
            Caption = 'Generated MWh';
            DecimalPlaces = 0 : 2;
        }
        field(9; "Hours on Line"; Decimal)
        {
            Caption = 'Hours on Line';
            DecimalPlaces = 0 : 2;
        }
        field(10; Remarks; Text[250])
        {
            Caption = 'Remarks';
        }
        field(480; "Dimension Set ID"; Integer)
        {
            Caption = 'Dimension Set ID';
            TableRelation = "Dimension Set Entry";

            trigger OnLookup()
            begin
                ShowDimensions();
            end;
        }
    }

    keys
    {
        key(PK; "Document No.", "Line No.")
        {
            Clustered = true;
            SumIndexFields = "Generated MWh";
        }
    }

    var
        DimensionsCaptionTxt: Label '%1 %2', Locked = true;

    procedure ShowDimensions()
    var
        DimensionManagement: Codeunit DimensionManagement;
    begin
        DimensionManagement.ShowDimensionSet("Dimension Set ID", StrSubstNo(DimensionsCaptionTxt, "Document No.", "Turbine Code"));
    end;
}
