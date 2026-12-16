report 50100 "Monthly Power Generation"
{
    Caption = 'Monthly Power Generation';
    ApplicationArea = All;
    UsageCategory = ReportsAndAnalysis;
    DefaultRenderingLayout = ExcelLayout;

    dataset
    {
        dataitem(GenerationUnit; "Generation Unit")
        {
            DataItemTableView = sorting(Station, "Turbine Code");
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
                column(Station; StationName)
                {
                }
                column(TurbineCode; GenerationUnit."Turbine Code")
                {
                }
                column(TurbineDescription; GenerationUnit.Description)
                {
                }
                column(GeneratedMWh; GeneratedMWh)
                {
                    DecimalPlaces = 0 : 2;
                }
                column(CapacityMWh; CapacityMWh)
                {
                    DecimalPlaces = 0 : 2;
                }
                column(DaysInMonth; DaysInMonth)
                {
                }

                trigger OnAfterGetRecord()
                var
                    GenerationLedgerEntry: Record "Generation Ledger Entry";
                    StartDate: Date;
                    EndDate: Date;
                begin
                    StartDate := DMY2Date(1, MonthLoop.Number, ReportYear);
                    EndDate := CalcDate('<CM>', StartDate);
                    DaysInMonth := Date2DMY(EndDate, 1);
                    MonthName := Format(StartDate, 0, '<Month Text>');

                    // Uses the TurbineDate key with SumIndexFields, so no loop over entries.
                    GenerationLedgerEntry.SetCurrentKey("Turbine Code", "Posting Date");
                    GenerationLedgerEntry.SetRange("Turbine Code", GenerationUnit."Turbine Code");
                    GenerationLedgerEntry.SetRange("Posting Date", StartDate, EndDate);
                    GenerationLedgerEntry.CalcSums("Generated MWh", "Daily Capacity (MWh)");
                    GeneratedMWh := GenerationLedgerEntry."Generated MWh";
                    // Capacity of the days that were posted; used later for load factor.
                    CapacityMWh := GenerationLedgerEntry."Daily Capacity (MWh)";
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
            LayoutFile = './MonthlyPowerGeneration.xlsx';
            Caption = 'Monthly Power Generation (Excel)';
            Summary = 'Generated MWh by turbine and month. Add a PivotTable on the Data sheet: Station and Turbine as rows, MonthNo as columns, Sum of GeneratedMWh as values.';
        }
    }

    trigger OnPreReport()
    begin
        if ReportYear = 0 then
            ReportYear := Date2DMY(WorkDate(), 3);
    end;

    var
        ReportYear: Integer;
        MonthName: Text[30];
        StationName: Text[30];
        GeneratedMWh: Decimal;
        CapacityMWh: Decimal;
        DaysInMonth: Integer;
}
