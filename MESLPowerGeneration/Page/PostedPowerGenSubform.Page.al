page 50108 "Posted Power Gen. Subform"
{
    Caption = 'Lines';
    PageType = ListPart;
    SourceTable = "Posted Power Gen. Line";
    Editable = false;
    InsertAllowed = false;
    DeleteAllowed = false;

    layout
    {
        area(Content)
        {
            repeater(Lines)
            {
                field("Turbine Code"; Rec."Turbine Code")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the turbine.';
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
                    ToolTip = 'Specifies the most the turbine could generate on the day.';
                }
                field("Generated MWh"; Rec."Generated MWh")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the MWh the turbine generated on the day.';
                }
                field("Hours on Line"; Rec."Hours on Line")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the hours the turbine ran on the day.';
                }
                field(Remarks; Rec.Remarks)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies a remark for the line.';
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
