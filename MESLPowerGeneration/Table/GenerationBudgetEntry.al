table 50198 "Generation Budget Entry"
{
    Caption = 'Generation Budget Entry';
    DataClassification = CustomerContent;
    LookupPageId = "Generation Budget Entries";
     DrillDownPageId = "Generation Budget Entries";

    fields
    {
        field(1; Year; Integer)
        {
            Caption = 'Year';
            MinValue = 2000;
            MaxValue = 2100;
            NotBlank = true;
        }
        field(2; Month; Integer)
        {
            Caption = 'Month';
            MinValue = 1;
            MaxValue = 12;
            NotBlank = true;
        }
        field(3; "Turbine Code"; Code[20])
        {
            Caption = 'Turbine Code';
            TableRelation = "Generation Unit";
            NotBlank = true;
        }
        field(4; "Budget MWh"; Decimal)
        {
            Caption = 'Budget MWh';
            DecimalPlaces = 0 : 2;
            MinValue = 0;
        }
        field(10; Station; Text[50])
        {
            Caption = 'Station';
            Editable = false;
        }
        field(11; "Days in Month"; Integer)
        {
            Caption = 'Days in Month';
            Editable = false;
        }
        field(12; "Available Days"; Decimal)
        {
            Caption = 'Available Days';
            DecimalPlaces = 0 : 1;
            MinValue = 0;

            trigger OnValidate()
            var
                GenerationBudgetMgt: Codeunit "Generation Budget Mgt.";
            begin
                GenerationBudgetMgt.TestBudgetOpen(Year);
                if "Days in Month" = 0 then
                    "Days in Month" := DaysInMonth();
                if "Available Days" > "Days in Month" then
                    Error(TooManyDaysErr, "Available Days", "Days in Month");
                GenerationBudgetMgt.CalculateLine(Rec);
            end;
        }
        field(13; "Hourly Capacity (MWh)"; Decimal)
        {
            Caption = 'Hourly Capacity (MWh)';
            DecimalPlaces = 0 : 2;
            Editable = false;
        }
        field(14; "Capacity Factor"; Decimal)
        {
            Caption = 'Capacity Factor';
            DecimalPlaces = 0 : 4;
            Editable = false;
        }
        field(15; "Load Factor"; Decimal)
        {
            Caption = 'Load Factor';
            DecimalPlaces = 0 : 4;
            Editable = false;
        }
    }

    keys
    {
        key(PK; Year, Month, "Turbine Code")
        {
            Clustered = true;
        }
        key(Turbine; "Turbine Code", Year, Month)
        {
            SumIndexFields = "Budget MWh";
        }
    }

    var
        TooManyDaysErr: Label 'Available Days (%1) cannot be more than the days in the month (%2).', Comment = '%1 = Available Days, %2 = Days in Month';

    procedure GetBudgetMWh(BudgetYear: Integer; BudgetMonth: Integer; TurbineCode: Code[20]): Decimal
    var
        GenerationBudgetEntry: Record "Generation Budget Entry";
    begin
        if GenerationBudgetEntry.Get(BudgetYear, BudgetMonth, TurbineCode) then
            exit(GenerationBudgetEntry."Budget MWh");
        exit(0);
    end;

    procedure DaysInMonth(): Integer
    begin
        if (Year = 0) or (Month = 0) then
            exit(0);
        exit(Date2DMY(CalcDate('<CM>', DMY2Date(1, Month, Year)), 1));
    end;
}