table 50107 "Generation Ledger Entry"
{
    Caption = 'Generation Ledger Entry';
    DataClassification = CustomerContent;
    LookupPageId = "Generation Ledger Entries";
    DrillDownPageId = "Generation Ledger Entries";

    fields
    {
        field(1; "Entry No."; Integer)
        {
            Caption = 'Entry No.';
            AutoIncrement = true;
        }
        field(2; "Posting Date"; Date)
        {
            Caption = 'Posting Date';
        }
        field(3; "Document No."; Code[20])
        {
            Caption = 'Document No.';
            TableRelation = "Posted Power Gen. Header";
        }
        field(4; "Document Line No."; Integer)
        {
            Caption = 'Document Line No.';
        }
        field(5; "Turbine Code"; Code[20])
        {
            Caption = 'Turbine Code';
            TableRelation = "Generation Unit";
        }
        field(6; Station; Text[50])
        {
            Caption = 'Station';
        }
        field(7; "Generated MWh"; Decimal)
        {
            Caption = 'Generated MWh';
            DecimalPlaces = 0 : 2;
        }
        field(8; "Hours on Line"; Decimal)
        {
            Caption = 'Hours on Line';
            DecimalPlaces = 0 : 2;
        }
        field(9; "Hourly Capacity (MWh)"; Decimal)
        {
            Caption = 'Hourly Capacity (MWh)';
            DecimalPlaces = 0 : 2;
        }
        field(10; "Daily Capacity (MWh)"; Decimal)
        {
            Caption = 'Daily Capacity (MWh)';
            DecimalPlaces = 0 : 2;
        }
        field(11; Remarks; Text[250])
        {
            Caption = 'Remarks';
        }
        field(20; "User ID"; Code[50])
        {
            Caption = 'User ID';
            DataClassification = EndUserIdentifiableInformation;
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
        key(PK; "Entry No.")
        {
            Clustered = true;
        }
        key(TurbineDate; "Turbine Code", "Posting Date")
        {
            SumIndexFields = "Generated MWh", "Daily Capacity (MWh)";
        }
        key(StationDate; Station, "Posting Date")
        {
            SumIndexFields = "Generated MWh", "Daily Capacity (MWh)";
        }
        key(DocumentKey; "Document No.", "Posting Date")
        {
        }
    }

    var
        DimensionsCaptionTxt: Label '%1 %2', Locked = true;

    procedure ShowDimensions()
    var
        DimensionManagement: Codeunit DimensionManagement;
    begin
        DimensionManagement.ShowDimensionSet("Dimension Set ID", StrSubstNo(DimensionsCaptionTxt, "Entry No.", "Turbine Code"));
    end;
}
