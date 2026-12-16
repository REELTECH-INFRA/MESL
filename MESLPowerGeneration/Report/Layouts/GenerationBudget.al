report 50102 "Generation Budget vs Actual"
{
    Caption = 'Generation Budget vs Actual';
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

                column(Year; ReportYear)
                {
                }
                column(MonthNo; MonthLoop.Number)
                {
                }
                column(MonthName; MonthName)
                {
                }
                column(DaysInMonth; DaysInMonth)
                {
                }
                column(AsAtMonth; AsAtMonth)
                {
                }
                column(AsAtText; AsAtText)
                {
                }
                column(Station; StationName)
                {
                }
                column(TurbineCode; GenerationUnit."Turbine Code")
                {
                }
                column(TurbineDescription; GenerationUnit.Description)
                {
                }
                column(BudgetMWh; BudgetMWh)
                {
                    DecimalPlaces = 0 : 2;
                }
                column(BudgetToDateMWh; BudgetToDateMWh)
                {
                    DecimalPlaces = 0 : 2;
                }
                column(ActualMWh; ActualMWh)
                {
                    DecimalPlaces = 0 : 2;
                }

                trigger OnAfterGetRecord()
                var
                    GenerationBudgetEntry: Record "Generation Budget Entry";
                    GenerationLedgerEntry: Record "Generation Ledger Entry";
                    StartDate: Date;
                    EndDate: Date;
                begin
                    StartDate := DMY2Date(1, MonthLoop.Number, ReportYear);
                    EndDate := CalcDate('<CM>', StartDate);
                    DaysInMonth := Date2DMY(EndDate, 1);
                    MonthName := Format(StartDate, 0, '<Month Text>');

                    // Full-month budget, as held in Generation Budget.
                    BudgetMWh := GenerationBudgetEntry.GetBudgetMWh(ReportYear, MonthLoop.Number, GenerationUnit."Turbine Code");

                    // Budget to the As at Date: whole months before it, a share of the month it falls in, nothing after.
                    if AsAtDate >= EndDate then
                        BudgetToDateMWh := BudgetMWh
                    else
                        if AsAtDate < StartDate then
                            BudgetToDateMWh := 0
                        else
                            BudgetToDateMWh := Round(BudgetMWh * (AsAtDate - StartDate + 1) / DaysInMonth, 0.01);

                    // Actual: posted generation up to the As at Date.
                    ActualMWh := 0;
                    if AsAtDate >= StartDate then begin
                        if EndDate > AsAtDate then
                            EndDate := AsAtDate;
                        GenerationLedgerEntry.SetCurrentKey("Turbine Code", "Posting Date");
                        GenerationLedgerEntry.SetRange("Turbine Code", GenerationUnit."Turbine Code");
                        GenerationLedgerEntry.SetRange("Posting Date", StartDate, EndDate);
                        GenerationLedgerEntry.CalcSums("Generated MWh");
                        ActualMWh := GenerationLedgerEntry."Generated MWh";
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
                        ToolTip = 'Specifies the year to show, for example 2026.';
                    }
                    field(AsAtDateField; AsAtDate)
                    {
                        ApplicationArea = All;
                        Caption = 'As at Date';
                        ToolTip = 'Specifies the last day to compare. The budget for the month it falls in is pro-rated to this date. Leave blank to use the work date, or 31 December for a past year.';
                    }
                }
            }
        }

        trigger OnOpenPage()
        begin
            if ReportYear = 0 then
                ReportYear := Date2DMY(WorkDate(), 3);
            AsAtDate := 0D;
        end;
    }

    rendering
    {
        layout(ExcelLayout)
        {
            Type = Excel;
            LayoutFile = './GenerationBudgetVsActual.xlsx';
            Caption = 'Generation Budget vs Actual (Excel)';
            Summary = 'Budget against actual generation by turbine, for the As at month and year to date, plus the budget in the layout of MESL''s 2026 Budget sheet.';
        }
    }

    trigger OnPreReport()
    var
        YearStart: Date;
        YearEnd: Date;
    begin
        if ReportYear = 0 then
            ReportYear := Date2DMY(WorkDate(), 3);
        YearStart := DMY2Date(1, 1, ReportYear);
        YearEnd := DMY2Date(31, 12, ReportYear);
        if AsAtDate = 0D then
            AsAtDate := WorkDate();
        if AsAtDate > YearEnd then
            AsAtDate := YearEnd;
        if AsAtDate < YearStart then
            Error(AsAtBeforeYearErr, AsAtDate, ReportYear);
        AsAtMonth := Date2DMY(AsAtDate, 2);
        AsAtText := Format(AsAtDate, 0, '<Day> <Month Text> <Year4>');
    end;

    var
        ReportYear: Integer;
        AsAtDate: Date;
        AsAtMonth: Integer;
        AsAtText: Text[50];
        MonthName: Text[30];
        StationName: Text[50];
        DaysInMonth: Integer;
        BudgetMWh: Decimal;
        BudgetToDateMWh: Decimal;
        ActualMWh: Decimal;
        AsAtBeforeYearErr: Label 'As at Date %1 is before the start of %2.', Comment = '%1 = Date, %2 = Year';
}