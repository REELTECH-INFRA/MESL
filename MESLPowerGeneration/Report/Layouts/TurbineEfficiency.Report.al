report 50101 "Turbine Efficiency"
{
    Caption = 'Turbine Efficiency';
    ApplicationArea = All;
    UsageCategory = ReportsAndAnalysis;
    DefaultRenderingLayout = ExcelLayout;

    dataset
    {
        dataitem(GenerationUnit; "Generation Unit")
        {
            DataItemTableView = sorting("Turbine Code");
            RequestFilterFields = Station, "Turbine Code", "In Service";

            dataitem(MonthLoop; Integer)
            {
                DataItemTableView = sorting(Number) where(Number = filter(1 .. 12));

                column(Year; ReportYear) { }
                column(MonthNo; MonthLoop.Number) { }
                column(MonthName; MonthName) { }
                column(DaysInMonth; DaysInMonth) { }
                column(Station; StationName) { }
                column(TurbineCode; GenerationUnit."Turbine Code") { }
                column(TurbineDescription; GenerationUnit.Description) { }
                column(GeneratedMWh; GeneratedMWh) { DecimalPlaces = 0 : 2; }
                column(CapacityMWh; CapacityMWh) { DecimalPlaces = 0 : 2; }

                trigger OnAfterGetRecord()
                var
                    GenerationLedgerEntry: Record "Generation Ledger Entry";
                    GenerationUnitCapacity: Record "Generation Unit Capacity";
                    StartDate: Date;
                    EndDate: Date;
                begin
                    StartDate := DMY2Date(1, MonthLoop.Number, ReportYear);
                    EndDate := CalcDate('<CM>', StartDate);
                    DaysInMonth := Date2DMY(EndDate, 1);
                    MonthName := Format(StartDate, 0, '<Month Text>');

                    // Only count up to the As at Date, so a month in progress is not judged on days still to come.
                    if EndDate > AsAtDate then
                        EndDate := AsAtDate;

                    GeneratedMWh := 0;
                    CapacityMWh := 0;
                    if EndDate < StartDate then
                        exit;

                    GenerationLedgerEntry.SetCurrentKey("Turbine Code", "Posting Date");
                    GenerationLedgerEntry.SetRange("Turbine Code", GenerationUnit."Turbine Code");
                    GenerationLedgerEntry.SetRange("Posting Date", StartDate, EndDate);
                    GenerationLedgerEntry.CalcSums("Generated MWh");
                    GeneratedMWh := GenerationLedgerEntry."Generated MWh";

                    // Capacity counts every calendar day, posted or not, at the capacity in force that day.
                    // Turbines that are not in service carry no capacity, as in MESL's sheet.
                    if GenerationUnit."In Service" then
                        CapacityMWh := GenerationUnitCapacity.CalcCapacityMWh(GenerationUnit."Turbine Code", StartDate, EndDate);
                end;
            }

            trigger OnAfterGetRecord()
            begin
                StationName := Format(GenerationUnit.Station);
            end;
        }
    }

    requestpage
    {
        SaveValues = true;

        layout
        {
            area(Content)
            {
                group(Options)
                {
                    Caption = 'Options';

                    field(ReportYearField; ReportYear)
                    {
                        ApplicationArea = All;
                        Caption = 'Year';
                        MinValue = 2000;
                        MaxValue = 2100;
                        ToolTip = 'Specifies the year to show, for example 2026.';
                    }
                    field(AsAtDateField; AsAtDate)
                    {
                        ApplicationArea = All;
                        Caption = 'As at Date';
                        ToolTip = 'Specifies the last day to include. Leave blank to use the work date, or 31 December for a past year.';
                    }
                }
            }
        }

        trigger OnOpenPage()
        begin
            if ReportYear = 0 then
                ReportYear := Date2DMY(WorkDate(), 3);
            // Not kept between runs, so an old date is not reused by mistake.
            AsAtDate := 0D;
        end;
    }

    rendering
    {
        layout(ExcelLayout)
        {
            Type = Excel;
            LayoutFile = './TurbineEfficiency.xlsx';
            Caption = 'Turbine Efficiency (Excel)';
            Summary = 'Monthly MWh, year-to-date capacity and year-to-date load factor per turbine, in the layout of MESL''s Turbine Efficiency sheet.';
        }
    }

    trigger OnPreReport()
    var
        YearEnd: Date;
    begin
        if ReportYear = 0 then
            ReportYear := Date2DMY(WorkDate(), 3);
        YearEnd := DMY2Date(31, 12, ReportYear);
        if AsAtDate = 0D then
            AsAtDate := WorkDate();
        if AsAtDate > YearEnd then
            AsAtDate := YearEnd;
    end;

    var
        ReportYear: Integer;
        AsAtDate: Date;
        MonthName: Text[30];
        StationName: Text[30];
        GeneratedMWh: Decimal;
        CapacityMWh: Decimal;
        DaysInMonth: Integer;
}