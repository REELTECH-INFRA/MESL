page 50102 "Generation Unit Capacities"
{
    Caption = 'Generation Unit Capacities';
    PageType = List;
    SourceTable = "Generation Unit Capacity";
    ApplicationArea = All;
    UsageCategory = Lists;
    DelayedInsert = true;

    layout
    {
        area(Content)
        {
            repeater(Capacities)
            {
                field("Turbine Code"; Rec."Turbine Code")
                {
                    ToolTip = 'Specifies the turbine.';
                }
                field("Starting Date"; Rec."Starting Date")
                {
                    ToolTip = 'Specifies the date from which this capacity applies. It applies until the next starting date for the same turbine.';
                }
                field("Hourly Capacity (MWh)"; Rec."Hourly Capacity (MWh)")
                {
                    ToolTip = 'Specifies the MWh the turbine produces in one hour at full power, for example 120 for 1G5.';
                }
                field("Daily Capacity (MWh)"; Rec."Daily Capacity (MWh)")
                {
                    ToolTip = 'Specifies the hourly capacity times 24. Generated MWh on a day cannot exceed this.';
                }
            }
        }
    }

    trigger OnNewRecord(BelowxRec: Boolean)
    begin
        if Rec.GetFilter("Turbine Code") <> '' then
            Rec."Turbine Code" := CopyStr(Rec.GetFilter("Turbine Code"), 1, MaxStrLen(Rec."Turbine Code"));
    end;
}
