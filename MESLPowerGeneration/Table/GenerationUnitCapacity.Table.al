table 50102 "Generation Unit Capacity"
{
    Caption = 'Generation Unit Capacity';
    DataClassification = CustomerContent;
    LookupPageId = "Generation Unit Capacities";
    DrillDownPageId = "Generation Unit Capacities";

    fields
    {
        field(1; "Turbine Code"; Code[20])
        {
            Caption = 'Turbine Code';
            TableRelation = "Generation Unit";
            NotBlank = true;
        }
        field(2; "Starting Date"; Date)
        {
            Caption = 'Starting Date';
            NotBlank = true;
        }
        field(3; "Hourly Capacity (MWh)"; Decimal)
        {
            Caption = 'Hourly Capacity (MWh)';
            DecimalPlaces = 0 : 2;
            MinValue = 0;

            trigger OnValidate()
            begin
                "Daily Capacity (MWh)" := "Hourly Capacity (MWh)" * 24;
            end;
        }
        field(4; "Daily Capacity (MWh)"; Decimal)
        {
            Caption = 'Daily Capacity (MWh)';
            DecimalPlaces = 0 : 2;
            Editable = false;
        }
    }

    keys
    {
        key(PK; "Turbine Code", "Starting Date")
        {
            Clustered = true;
        }
    }

    var
        NoCapacityErr: Label 'No hourly capacity is set up for turbine %1 on %2. Add a line in Generation Unit Capacities.', Comment = '%1 = Turbine Code, %2 = Date';

    /// <summary>Returns the hourly capacity in force on AtDate: the latest record whose Starting Date is on or before it.</summary>
    procedure GetHourlyCapacity(TurbineCode: Code[20]; AtDate: Date): Decimal
    var
        HourlyCapacity: Decimal;
    begin
        if not FindHourlyCapacity(TurbineCode, AtDate, HourlyCapacity) then
            Error(NoCapacityErr, TurbineCode, AtDate);
        exit(HourlyCapacity);
    end;

    procedure FindHourlyCapacity(TurbineCode: Code[20]; AtDate: Date; var HourlyCapacity: Decimal): Boolean
    var
        GenerationUnitCapacity: Record "Generation Unit Capacity";
    begin
        HourlyCapacity := 0;
        if (TurbineCode = '') or (AtDate = 0D) then
            exit(false);
        GenerationUnitCapacity.SetRange("Turbine Code", TurbineCode);
        GenerationUnitCapacity.SetRange("Starting Date", 0D, AtDate);
        if not GenerationUnitCapacity.FindLast() then
            exit(false);
        HourlyCapacity := GenerationUnitCapacity."Hourly Capacity (MWh)";
        exit(true);
    end;

    procedure CalcCapacityMWh(TurbineCode: Code[20]; FromDate: Date; ToDate: Date): Decimal
    var
        GenerationUnitCapacity: Record "Generation Unit Capacity";
        NextCapacity: Record "Generation Unit Capacity";
        SegmentStart: Date;
        SegmentEnd: Date;
        TotalMWh: Decimal;
    begin
        if (TurbineCode = '') or (FromDate = 0D) or (ToDate < FromDate) then
            exit(0);

        GenerationUnitCapacity.SetRange("Turbine Code", TurbineCode);
        GenerationUnitCapacity.SetRange("Starting Date", 0D, ToDate);
        if not GenerationUnitCapacity.FindSet() then
            exit(0);

        repeat
            // This capacity applies from its Starting Date until the day before the next one.
            NextCapacity.Copy(GenerationUnitCapacity);
            if NextCapacity.Next() = 0 then
                SegmentEnd := ToDate
            else
                SegmentEnd := NextCapacity."Starting Date" - 1;

            SegmentStart := GenerationUnitCapacity."Starting Date";
            if SegmentStart < FromDate then
                SegmentStart := FromDate;
            if SegmentEnd > ToDate then
                SegmentEnd := ToDate;

            if SegmentEnd >= SegmentStart then
                TotalMWh += GenerationUnitCapacity."Hourly Capacity (MWh)" * 24 * (SegmentEnd - SegmentStart + 1);
        until GenerationUnitCapacity.Next() = 0;

        exit(TotalMWh);
    end;
}
