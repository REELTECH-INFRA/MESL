page 50210 "Generation Budget Entries"
{
    Caption = 'Generation Budget Lines';
    PageType = List;
    SourceTable = "Generation Budget Entry";
    ApplicationArea = All;
    UsageCategory = Lists;
    Editable = false;
    SourceTableView = sorting("Turbine Code", Year, Month);

    layout
    {
        area(Content)
        {
            repeater(Lines)
            {
                field(Year; Rec.Year) { ToolTip = 'Specifies the budget year.'; }
                field(Month; Rec.Month) { ToolTip = 'Specifies the month number.'; }
                field("Turbine Code"; Rec."Turbine Code") { ToolTip = 'Specifies the turbine.'; }
                field(Station; Rec.Station) { ToolTip = 'Specifies the station.'; }
                field("Available Days"; Rec."Available Days") { ToolTip = 'Specifies the planned running days.'; }
                field("Hourly Capacity (MWh)"; Rec."Hourly Capacity (MWh)") { ToolTip = 'Specifies the hourly capacity used.'; }
                field("Capacity Factor"; Rec."Capacity Factor") { ToolTip = 'Specifies the capacity factor used.'; }
                field("Load Factor"; Rec."Load Factor") { ToolTip = 'Specifies the load factor used.'; }
                field("Budget MWh"; Rec."Budget MWh") { ToolTip = 'Specifies the calculated budget.'; }
            }
        }
    }
}