table 50104 "Power Generation Line"
{
    Caption = 'Power Generation Line';
    DataClassification = CustomerContent;

    fields
    {
        field(1; "Document No."; Code[20])
        {
            Caption = 'Document No.';
            TableRelation = "Power Generation Header";
        }
        field(2; "Line No."; Integer)
        {
            Caption = 'Line No.';
        }
        field(3; "Turbine Code"; Code[20])
        {
            Caption = 'Turbine Code';
            TableRelation = "Generation Unit" where("In Service" = const(true));

            trigger OnValidate()
            begin
                TestStatusOpen();
                GetHeader();
                Station := PGHeader.Station;
                "Generation Date" := PGHeader."Generation Date";

                if "Turbine Code" = '' then begin
                    "Hourly Capacity (MWh)" := 0;
                    "Daily Capacity (MWh)" := 0;
                    "Dimension Set ID" := 0;
                    exit;
                end;

                CheckTurbine();
                CheckTurbineOnceOnDocument();
                UpdateCapacity();
                UpdateDimensionSetID();
                CheckCapacity();
            end;
        }
        field(4; Station; Text[50])
        {
            Caption = 'Station';
            Editable = false;
        }
        field(5; "Generation Date"; Date)
        {
            Caption = 'Generation Date';
            Editable = false;
        }
        field(6; "Hourly Capacity (MWh)"; Decimal)
        {
            Caption = 'Hourly Capacity (MWh)';
            DecimalPlaces = 0 : 2;
            Editable = false;
        }
        field(7; "Daily Capacity (MWh)"; Decimal)
        {
            Caption = 'Daily Capacity (MWh)';
            DecimalPlaces = 0 : 2;
            Editable = false;
        }
        field(8; "Generated MWh"; Decimal)
        {
            Caption = 'Generated MWh';
            DecimalPlaces = 0 : 2;
            MinValue = 0;

            trigger OnValidate()
            begin
                TestStatusOpen();
                if "Generated MWh" <> 0 then
                    TestField("Turbine Code");
                CheckCapacity();
            end;
        }
        field(9; "Hours on Line"; Decimal)
        {
            Caption = 'Hours on Line';
            DecimalPlaces = 0 : 2;
            MinValue = 0;
            MaxValue = 24;

            trigger OnValidate()
            begin
                TestStatusOpen();
            end;
        }
        field(10; Remarks; Text[250])
        {
            Caption = 'Remarks';
        }
        field(480; "Dimension Set ID"; Integer)
        {
            Caption = 'Dimension Set ID';
            TableRelation = "Dimension Set Entry";
            Editable = false;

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
        key(Turbine; "Document No.", "Turbine Code")
        {
        }
    }

    trigger OnInsert()
    begin
        TestStatusOpen();
        GetHeader();
        Station := PGHeader.Station;
        "Generation Date" := PGHeader."Generation Date";
    end;

    trigger OnModify()
    begin
        TestStatusOpen();
    end;

    trigger OnDelete()
    begin
        TestStatusOpen();
    end;

    var
        PGHeader: Record "Power Generation Header";
        PGSetup: Record "Power Generation Setup";
        ExceedsCapacityErr: Label 'Generated MWh %1 for turbine %2 exceeds its daily capacity of %3 MWh.', Comment = '%1 = Generated MWh, %2 = Turbine Code, %3 = Daily Capacity';
        WrongStationErr: Label 'Turbine %1 belongs to station %2, but this document is for station %3.', Comment = '%1 = Turbine Code, %2 = Turbine station, %3 = Document station';
        DuplicateTurbineErr: Label 'Turbine %1 is already on line %2 of this document.', Comment = '%1 = Turbine Code, %2 = Line No.';
        DimensionsCaptionTxt: Label '%1 %2', Locked = true;

    local procedure GetHeader()
    begin
        if PGHeader."No." <> "Document No." then
            PGHeader.Get("Document No.");
    end;

    procedure TestStatusOpen()
    begin
        GetHeader();
        PGHeader.TestStatusOpen();
    end;

    /// <summary>Turbine must exist, be in service, belong to the document's station and have an unblocked dimension value.</summary>
    procedure CheckTurbine()
    var
        GenerationUnit: Record "Generation Unit";
    begin
        TestField("Turbine Code");
        GenerationUnit.Get("Turbine Code");
        GenerationUnit.TestField("In Service", true);
        if GenerationUnit.Station <> Station then
            Error(WrongStationErr, "Turbine Code", GenerationUnit.Station, Station);
        GenerationUnit.CheckTurbineDimensionValue();
    end;

    local procedure CheckTurbineOnceOnDocument()
    var
        OtherLine: Record "Power Generation Line";
    begin
        OtherLine.SetRange("Document No.", "Document No.");
        OtherLine.SetRange("Turbine Code", "Turbine Code");
        OtherLine.SetFilter("Line No.", '<>%1', "Line No.");
        if OtherLine.FindFirst() then
            Error(DuplicateTurbineErr, "Turbine Code", OtherLine."Line No.");
    end;

    procedure UpdateCapacity()
    var
        GenerationUnitCapacity: Record "Generation Unit Capacity";
    begin
        if ("Turbine Code" = '') or ("Generation Date" = 0D) then begin
            "Hourly Capacity (MWh)" := 0;
            "Daily Capacity (MWh)" := 0;
            exit;
        end;
        "Hourly Capacity (MWh)" := GenerationUnitCapacity.GetHourlyCapacity("Turbine Code", "Generation Date");
        "Daily Capacity (MWh)" := "Hourly Capacity (MWh)" * 24;
    end;

    procedure CheckCapacity()
    begin
        if "Generated MWh" > "Daily Capacity (MWh)" then
            Error(ExceedsCapacityErr, "Generated MWh", "Turbine Code", "Daily Capacity (MWh)");
    end;

    /// <summary>Sets the line's Dimension Set ID to hold the TURBINE dimension value equal to the Turbine Code.</summary>
    local procedure UpdateDimensionSetID()
    var
        DimensionValue: Record "Dimension Value";
        TempDimensionSetEntry: Record "Dimension Set Entry" temporary;
        DimensionManagement: Codeunit DimensionManagement;
    begin
        PGSetup.Get();
        PGSetup.TestField("Turbine Dimension Code");
        DimensionValue.Get(PGSetup."Turbine Dimension Code", "Turbine Code");

        TempDimensionSetEntry.Init();
        TempDimensionSetEntry."Dimension Code" := DimensionValue."Dimension Code";
        TempDimensionSetEntry."Dimension Value Code" := DimensionValue.Code;
        TempDimensionSetEntry."Dimension Value ID" := DimensionValue."Dimension Value ID";
        TempDimensionSetEntry.Insert();

        "Dimension Set ID" := DimensionManagement.GetDimensionSetID(TempDimensionSetEntry);
    end;

    procedure ShowDimensions()
    var
        DimensionManagement: Codeunit DimensionManagement;
    begin
        DimensionManagement.ShowDimensionSet("Dimension Set ID", StrSubstNo(DimensionsCaptionTxt, "Document No.", "Turbine Code"));
    end;
}
