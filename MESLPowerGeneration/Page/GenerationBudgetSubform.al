page 50113 "Generation Budget Subform"
{
    Caption = 'Budget Lines';
    PageType = ListPart;
    SourceTable = "Generation Budget Entry";
    SourceTableView = sorting("Turbine Code", Year, Month);
    InsertAllowed = false;

    layout
    {
        area(Content)
        {
            repeater(Lines)
            {
                field("Turbine Code"; Rec."Turbine Code")
                {
                    ApplicationArea = All;
                    Editable = false;
                    ToolTip = 'Specifies the turbine.';
                }
                field(Station; Rec.Station)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the turbine''s station, whose factors are used.';
                }
                field(Month; Rec.Month)
                {
                    ApplicationArea = All;
                    Editable = false;
                    Visible = false;
                    ToolTip = 'Specifies the month number.';
                }
                field(MonthName; MonthName)
                {
                    ApplicationArea = All;
                    Caption = 'Month';
                    Editable = false;
                    ToolTip = 'Specifies the month.';
                }
                field("Days in Month"; Rec."Days in Month")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the number of days in the month.';
                }
                field("Available Days"; Rec."Available Days")
                {
                    ApplicationArea = All;
                    Style = Strong;
                    ToolTip = 'Specifies the days the turbine is planned to run. Reduce it for a planned outage; Budget MWh recalculates.';
                }
                field("Hourly Capacity (MWh)"; Rec."Hourly Capacity (MWh)")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the hourly capacity used, from Generation Unit Capacities.';
                }
                field("Capacity Factor"; Rec."Capacity Factor")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the station''s capacity factor for the month.';
                }
                field("Load Factor"; Rec."Load Factor")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the station''s load factor for the month.';
                }
                field("Budget MWh"; Rec."Budget MWh")
                {
                    ApplicationArea = All;
                    Editable = false;
                    Style = Strong;
                    ToolTip = 'Specifies the budget: Hourly Capacity × Capacity Factor × Load Factor × 24 × Available Days.';
                }
                field(DailyBudget; DailyBudget)
                {
                    ApplicationArea = All;
                    Caption = 'Daily Budget MWh';
                    DecimalPlaces = 0 : 2;
                    Editable = false;
                    ToolTip = 'Specifies Budget MWh divided by the days in the month.';
                }
            }
        }
    }

    trigger OnAfterGetRecord()
    begin
        MonthName := '';
        DailyBudget := 0;
        if (Rec.Year = 0) or (Rec.Month = 0) then
            exit;
        MonthName := Format(DMY2Date(1, Rec.Month, Rec.Year), 0, '<Month Text>');
        if Rec."Days in Month" <> 0 then
            DailyBudget := Rec."Budget MWh" / Rec."Days in Month";
    end;

    var
        MonthName: Text[30];
        DailyBudget: Decimal;
}