page 50109 "Generation Ledger Entries"
{
    Caption = 'Generation Ledger Entries';
    PageType = List;
    SourceTable = "Generation Ledger Entry";
    ApplicationArea = All;
    UsageCategory = History;
    Editable = false;
    InsertAllowed = false;
    DeleteAllowed = false;
    SourceTableView = sorting("Entry No.") order(descending);

    layout
    {
        area(Content)
        {
            repeater(Entries)
            {
                field("Entry No."; Rec."Entry No.")
                {
                    ToolTip = 'Specifies the entry number.';
                }
                field("Posting Date"; Rec."Posting Date")
                {
                    ToolTip = 'Specifies the generation date.';
                }
                field("Document No."; Rec."Document No.")
                {
                    ToolTip = 'Specifies the posted document number.';
                }
                field("Turbine Code"; Rec."Turbine Code")
                {
                    ToolTip = 'Specifies the turbine.';
                }
                field(Station; Rec.Station)
                {
                    ToolTip = 'Specifies the station.';
                }
                field("Generated MWh"; Rec."Generated MWh")
                {
                    ToolTip = 'Specifies the MWh generated.';
                }
                field("Hours on Line"; Rec."Hours on Line")
                {
                    ToolTip = 'Specifies the hours the turbine ran.';
                }
                field("Hourly Capacity (MWh)"; Rec."Hourly Capacity (MWh)")
                {
                    ToolTip = 'Specifies the hourly capacity in force on the day.';
                }
                field("Daily Capacity (MWh)"; Rec."Daily Capacity (MWh)")
                {
                    ToolTip = 'Specifies the daily capacity in force on the day.';
                }
                field(Remarks; Rec.Remarks)
                {
                    ToolTip = 'Specifies the remark from the document line.';
                }
                field("User ID"; Rec."User ID")
                {
                    ToolTip = 'Specifies who posted the entry.';
                }
                field("Dimension Set ID"; Rec."Dimension Set ID")
                {
                    Visible = false;
                    ToolTip = 'Specifies the dimension set of the entry.';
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
                Caption = 'Dimensions';
                Image = Dimensions;
                ShortcutKey = 'Alt+D';
                ToolTip = 'View the dimensions of the entry.';

                trigger OnAction()
                begin
                    Rec.ShowDimensions();
                end;
            }
        }
        area(Promoted)
        {
            actionref(Dimensions_Promoted; Dimensions) { }
        }
    }
}
