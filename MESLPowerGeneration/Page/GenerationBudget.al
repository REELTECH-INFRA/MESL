page 50111 "Generation Budgets"
{
    Caption = 'Generation Budgets';
    PageType = List;
    SourceTable = "Generation Budget";
    ApplicationArea = All;
    UsageCategory = Lists;
    CardPageId = "Generation Budget Card";
    Editable = false;
    SourceTableView = sorting(Year) order(descending);

    layout
    {
        area(Content)
        {
            repeater(Budgets)
            {
                field(Year; Rec.Year)
                {
                    ToolTip = 'Specifies the budget year.';
                }
                field(Description; Rec.Description)
                {
                    ToolTip = 'Specifies a description of the budget.';
                }
                field(Status; Rec.Status)
                {
                    ToolTip = 'Specifies whether the budget is open or approved.';
                }
                field("No. of Lines"; Rec."No. of Lines")
                {
                    ToolTip = 'Specifies the number of turbine-month lines.';
                }
                field("Total Budget MWh"; Rec."Total Budget MWh")
                {
                    ToolTip = 'Specifies the total budgeted generation for the year.';
                }
                field("Approved By"; Rec."Approved By")
                {
                    ToolTip = 'Specifies who approved the budget.';
                }
            }
        }
    }
}