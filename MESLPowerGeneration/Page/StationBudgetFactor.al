page 50114 "Station Budget Factors"
{
    Caption = 'Station Budget Factors';
    PageType = List;
    SourceTable = "Station Budget Factor";
    SourceTableView = sorting(Station, Year, Month);
    ApplicationArea = All;
    UsageCategory = Lists;
    DelayedInsert = true;

    layout
    {
        area(Content)
        {
            repeater(Factors)
            {
                field(Year; Rec.Year)
                {
                    ToolTip = 'Specifies the budget year.';
                }
                field(Station; Rec.Station)
                {
                    ToolTip = 'Specifies the station, from the Station table.';
                }
                field(Month; Rec.Month)
                {
                    ToolTip = 'Specifies the month number, 1 to 12.';
                }
                field(MonthName; MonthName)
                {
                    Caption = 'Month Name';
                    Editable = false;
                    ToolTip = 'Specifies the name of the month.';
                }
                field("Capacity Factor"; Rec."Capacity Factor")
                {
                    ToolTip = 'Specifies the share of capacity expected to be available in the month, for example 0.995. The budget lines of the station recalculate when it changes.';
                }
                field("Load Factor"; Rec."Load Factor")
                {
                    ToolTip = 'Specifies how hard the units are expected to run while available, for example 0.955. The budget lines of the station recalculate when it changes.';
                }
            }
        }
    }

    trigger OnAfterGetRecord()
    begin
        MonthName := '';
        if (Rec.Year <> 0) and (Rec.Month <> 0) then
            MonthName := Format(DMY2Date(1, Rec.Month, Rec.Year), 0, '<Month Text>');
    end;

    var
        MonthName: Text[30];
}