report 50104 "Power Generation Budget"
{
    Caption = 'Power Generation Budget';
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
                column(AvailableDays; AvailableDays) { DecimalPlaces = 0 : 1; }
                column(HourlyCapacity; HourlyCapacity) { DecimalPlaces = 0 : 2; }
                column(CapacityFactor; CapacityFactor) { DecimalPlaces = 0 : 4; }
                column(LoadFactor; LoadFactor) { DecimalPlaces = 0 : 4; }
                column(BudgetMWh; BudgetMWh) { DecimalPlaces = 0 : 3; }
                column(BudgetStatus; BudgetStatusText) { }

                trigger OnAfterGetRecord()
                var
                    GenerationBudgetEntry: Record "Generation Budget Entry";
                    StartDate: Date;
                begin
                    StartDate := DMY2Date(1, MonthLoop.Number, ReportYear);
                    DaysInMonth := Date2DMY(CalcDate('<CM>', StartDate), 1);
                    MonthName := Format(StartDate, 0, '<Month Text>');

                    AvailableDays := 0;
                    HourlyCapacity := 0;
                    CapacityFactor := 0;
                    LoadFactor := 0;
                    BudgetMWh := 0;
                    if GenerationBudgetEntry.Get(ReportYear, MonthLoop.Number, GenerationUnit."Turbine Code") then begin
                        AvailableDays := GenerationBudgetEntry."Available Days";
                        HourlyCapacity := GenerationBudgetEntry."Hourly Capacity (MWh)";
                        CapacityFactor := GenerationBudgetEntry."Capacity Factor";
                        LoadFactor := GenerationBudgetEntry."Load Factor";
                        BudgetMWh := GenerationBudgetEntry."Budget MWh";
                    end;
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
                        ToolTip = 'Specifies the budget year to show, for example 2026.';
                    }
                }
            }
        }

        trigger OnOpenPage()
        begin
            if ReportYear = 0 then
                ReportYear := Date2DMY(WorkDate(), 3);
        end;
    }

    rendering
    {
        layout(ExcelLayout)
        {
            Type = Excel;
            LayoutFile = './Budget_by_Station_sample_2026.xlsx';   // change to where you saved the file
            Caption = 'Power Generation Budget (Excel)';
            Summary = 'Budget by station: capacity factor, load factor, available days and MWh per turbine, plus a summary by month.';
        }
    }

    trigger OnPreReport()
    var
        GenerationBudget: Record "Generation Budget";
    begin
        if ReportYear = 0 then
            ReportYear := Date2DMY(WorkDate(), 3);
        if GenerationBudget.Get(ReportYear) then
            BudgetStatusText := Format(GenerationBudget.Status)
        else
            BudgetStatusText := NoBudgetTxt;
    end;

    var
        ReportYear: Integer;
        MonthName: Text[30];
        StationName: Text[50];
        DaysInMonth: Integer;
        AvailableDays: Decimal;
        HourlyCapacity: Decimal;
        CapacityFactor: Decimal;
        LoadFactor: Decimal;
        BudgetMWh: Decimal;
        BudgetStatusText: Text[30];
        NoBudgetTxt: Label 'Not created';
}