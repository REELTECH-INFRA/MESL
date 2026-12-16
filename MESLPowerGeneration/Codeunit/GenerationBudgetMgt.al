codeunit 50103 "Generation Budget Mgt."
{
    var
        BudgetNotOpenErr: Label 'Budget %1 is %2. Reopen it before making changes.', Comment = '%1 = Year, %2 = Status';
        BudgetMissingErr: Label 'There is no generation budget for %1. Create it on the Generation Budgets page first.', Comment = '%1 = Year';
        NoStationsErr: Label 'No stations are set up in the Station table.';
        FactorMissingErr: Label 'There are no budget factors for station %1 in %2 %3. Enter them on the Station Budget Factors page.', Comment = '%1 = Station, %2 = Month name, %3 = Year';
        NoStationErr: Label 'Turbine %1 has no station on Generation Units.', Comment = '%1 = Turbine Code';
        NoLinesErr: Label 'Budget %1 has no lines. Run Calculate Budget first.', Comment = '%1 = Year';
        FactorLinesMsg: Label '%1 factor lines created for %2 (%3 stations × 12 months). Enter the Capacity Factor and Load Factor on each.', Comment = '%1 = Lines created, %2 = Year, %3 = Stations';
        CalculatedMsg: Label 'Budget %1 calculated: %2 lines, total %3 MWh.', Comment = '%1 = Year, %2 = Lines, %3 = Total MWh';

    procedure TestBudgetOpen(BudgetYear: Integer)
    var
        GenerationBudget: Record "Generation Budget";
    begin
        if not GenerationBudget.Get(BudgetYear) then
            Error(BudgetMissingErr, BudgetYear);
        if GenerationBudget.Status <> GenerationBudget.Status::Open then
            Error(BudgetNotOpenErr, BudgetYear, GenerationBudget.Status);
    end;

    /// <summary>Creates a factor line for every station in the Station table and every month of the year, if missing.</summary>
    procedure GenerateFactorLines(BudgetYear: Integer)
    var
        Station: Record Station;
        StationBudgetFactor: Record "Station Budget Factor";
        Month: Integer;
        Created: Integer;
        Stations: Integer;
    begin
        TestBudgetOpen(BudgetYear);
        if not Station.FindSet() then
            Error(NoStationsErr);
        repeat
            Stations += 1;
            for Month := 1 to 12 do
                if not StationBudgetFactor.Get(BudgetYear, Month, Station.Name) then begin
                    StationBudgetFactor.Init();
                    StationBudgetFactor.Year := BudgetYear;
                    StationBudgetFactor.Month := Month;
                    StationBudgetFactor.Station := Station.Name;
                    StationBudgetFactor.Insert(true);
                    Created += 1;
                end;
        until Station.Next() = 0;
        Message(FactorLinesMsg, Created, BudgetYear, Stations);
    end;

    /// <summary>
    /// Creates a line for every in-service turbine and month, keeping Available Days already entered,
    /// and calculates every line.
    /// </summary>
    procedure CalculateBudget(BudgetYear: Integer)
    var
        GenerationUnit: Record "Generation Unit";
        GenerationBudgetEntry: Record "Generation Budget Entry";
        Month: Integer;
        Lines: Integer;
        TotalMWh: Decimal;
    begin
        TestBudgetOpen(BudgetYear);

        GenerationUnit.SetRange("In Service", true);
        if GenerationUnit.FindSet() then
            repeat
                for Month := 1 to 12 do begin
                    if not GenerationBudgetEntry.Get(BudgetYear, Month, GenerationUnit."Turbine Code") then begin
                        GenerationBudgetEntry.Init();
                        GenerationBudgetEntry.Year := BudgetYear;
                        GenerationBudgetEntry.Month := Month;
                        GenerationBudgetEntry."Turbine Code" := GenerationUnit."Turbine Code";
                        GenerationBudgetEntry."Days in Month" := GenerationBudgetEntry.DaysInMonth();
                        GenerationBudgetEntry."Available Days" := GenerationBudgetEntry."Days in Month";
                        GenerationBudgetEntry.Insert(true);
                    end;
                    CalculateLine(GenerationBudgetEntry);
                    GenerationBudgetEntry.Modify(true);
                    Lines += 1;
                    TotalMWh += GenerationBudgetEntry."Budget MWh";
                end;
            until GenerationUnit.Next() = 0;

        Message(CalculatedMsg, BudgetYear, Lines, Round(TotalMWh, 1));
    end;

    /// <summary>Calculates one line from its station's factors for the month.</summary>
    procedure CalculateLine(var GenerationBudgetEntry: Record "Generation Budget Entry")
    var
        GenerationUnit: Record "Generation Unit";
        StationBudgetFactor: Record "Station Budget Factor";
    begin
        GenerationUnit.Get(GenerationBudgetEntry."Turbine Code");
        GenerationBudgetEntry.Station := CopyStr(Format(GenerationUnit.Station), 1, MaxStrLen(GenerationBudgetEntry.Station));
        if GenerationBudgetEntry.Station = '' then
            Error(NoStationErr, GenerationBudgetEntry."Turbine Code");

        if not StationBudgetFactor.Get(GenerationBudgetEntry.Year, GenerationBudgetEntry.Month, GenerationBudgetEntry.Station) then
            Error(FactorMissingErr, GenerationBudgetEntry.Station,
                  Format(DMY2Date(1, GenerationBudgetEntry.Month, GenerationBudgetEntry.Year), 0, '<Month Text>'), GenerationBudgetEntry.Year);

        CalculateLineWith(GenerationBudgetEntry, StationBudgetFactor."Capacity Factor", StationBudgetFactor."Load Factor");
    end;

    /// <summary>
    /// Budget MWh = capacity of the month (hourly capacity in force each day × 24) × Available Days / Days in Month
    ///              × Capacity Factor × Load Factor.
    /// With one capacity all month this is Hourly Capacity × CF × LF × 24 × Available Days, as in MESL's Budget sheet.
    /// </summary>
    procedure CalculateLineWith(var GenerationBudgetEntry: Record "Generation Budget Entry"; CapacityFactor: Decimal; LoadFactor: Decimal)
    var
        GenerationUnitCapacity: Record "Generation Unit Capacity";
        StartDate: Date;
        EndDate: Date;
        MonthCapacityMWh: Decimal;
    begin
        StartDate := DMY2Date(1, GenerationBudgetEntry.Month, GenerationBudgetEntry.Year);
        EndDate := CalcDate('<CM>', StartDate);
        GenerationBudgetEntry."Days in Month" := Date2DMY(EndDate, 1);

        MonthCapacityMWh := GenerationUnitCapacity.CalcCapacityMWh(GenerationBudgetEntry."Turbine Code", StartDate, EndDate);
        GenerationBudgetEntry."Hourly Capacity (MWh)" := Round(MonthCapacityMWh / (24 * GenerationBudgetEntry."Days in Month"), 0.01);
        GenerationBudgetEntry."Capacity Factor" := CapacityFactor;
        GenerationBudgetEntry."Load Factor" := LoadFactor;
        GenerationBudgetEntry."Budget MWh" :=
          Round(MonthCapacityMWh * GenerationBudgetEntry."Available Days" / GenerationBudgetEntry."Days in Month"
                * CapacityFactor * LoadFactor, 0.001);
    end;

    /// <summary>Recalculates the lines of one station and month after its factors change.</summary>
    procedure RecalculateStationMonth(BudgetYear: Integer; BudgetMonth: Integer; StationName: Text[50]; CapacityFactor: Decimal; LoadFactor: Decimal)
    var
        GenerationBudgetEntry: Record "Generation Budget Entry";
    begin
        GenerationBudgetEntry.SetRange(Year, BudgetYear);
        GenerationBudgetEntry.SetRange(Month, BudgetMonth);
        GenerationBudgetEntry.SetRange(Station, StationName);
        if GenerationBudgetEntry.FindSet(true) then
            repeat
                CalculateLineWith(GenerationBudgetEntry, CapacityFactor, LoadFactor);
                GenerationBudgetEntry.Modify(true);
            until GenerationBudgetEntry.Next() = 0;
    end;

    procedure Approve(var GenerationBudget: Record "Generation Budget")
    begin
        GenerationBudget.TestField(Status, GenerationBudget.Status::Open);
        GenerationBudget.CalcFields("No. of Lines");
        if GenerationBudget."No. of Lines" = 0 then
            Error(NoLinesErr, GenerationBudget.Year);
        GenerationBudget.Status := GenerationBudget.Status::Approved;
        GenerationBudget."Approved By" := CopyStr(UserId(), 1, MaxStrLen(GenerationBudget."Approved By"));
        GenerationBudget."Approved At" := CurrentDateTime();
        GenerationBudget.Modify(true);
    end;

    procedure Reopen(var GenerationBudget: Record "Generation Budget")
    begin
        GenerationBudget.Status := GenerationBudget.Status::Open;
        GenerationBudget."Approved By" := '';
        GenerationBudget."Approved At" := 0DT;
        GenerationBudget.Modify(true);
    end;
}