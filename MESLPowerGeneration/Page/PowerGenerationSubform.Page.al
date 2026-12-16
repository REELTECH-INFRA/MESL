page 50105 "Power Generation Subform"
{
    Caption = 'Lines';
    PageType = ListPart;
    SourceTable = "Power Generation Line";
    AutoSplitKey = true;
    DelayedInsert = true;

    layout
    {
        area(Content)
        {
            repeater(Lines)
            {
                field("Turbine Code"; Rec."Turbine Code")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the turbine. The turbine dimension is set from it.';
                }
                field(Station; Rec.Station)
                {
                    ApplicationArea = All;
                    Visible = false;
                    ToolTip = 'Specifies the station.';
                }
                field("Hourly Capacity (MWh)"; Rec."Hourly Capacity (MWh)")
                {
                    ApplicationArea = All;
                    Visible = false;
                    ToolTip = 'Specifies the hourly capacity in force on the generation date.';
                }
                field("Daily Capacity (MWh)"; Rec."Daily Capacity (MWh)")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the most the turbine can generate in a day. Generated MWh cannot exceed it.';
                }
                field("Generated MWh"; Rec."Generated MWh")
                {
                    ApplicationArea = All;
                    Style = Strong;
                    ToolTip = 'Specifies the MWh the turbine generated on the day, read from its meter.';
                }
                field("Hours on Line"; Rec."Hours on Line")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the hours the turbine ran on the day.';
                }
                field(Remarks; Rec.Remarks)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies a remark, for example why the turbine did not run all day.';
                }
            }
        }
    }

    actions
    {
        area(Processing)
        {
            action(Dimensions)
            {
                ApplicationArea = All;
                Caption = 'Dimensions';
                Image = Dimensions;
                ShortcutKey = 'Alt+D';
                ToolTip = 'View the dimensions of the line.';

                trigger OnAction()
                begin
                    Rec.ShowDimensions();
                end;
            }
        }
    }
}
