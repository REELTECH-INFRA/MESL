page 50112 "Generation Budget Card"
{
    Caption = 'Generation Budget';
    PageType = Document;
    SourceTable = "Generation Budget";
    RefreshOnActivate = true;

    layout
    {
        area(Content)
        {
            group(General)
            {
                Caption = 'General';
                Editable = IsOpen;

                field(Year; Rec.Year)
                {
                    ApplicationArea = All;
                    Importance = Promoted;
                    ToolTip = 'Specifies the budget year.';
                }
                field(Description; Rec.Description)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies a description of the budget.';
                }
                field(Status; Rec.Status)
                {
                    ApplicationArea = All;
                    Importance = Promoted;
                    ToolTip = 'Specifies whether the budget is open or approved. An approved budget cannot be changed.';
                }
                field("Total Budget MWh"; Rec."Total Budget MWh")
                {
                    ApplicationArea = All;
                    Importance = Promoted;
                    ToolTip = 'Specifies the total budgeted generation for the year.';
                }
                field("Approved By"; Rec."Approved By")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies who approved the budget.';
                }
                field("Approved At"; Rec."Approved At")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies when the budget was approved.';
                }
            }
            part(Lines; "Generation Budget Subform")
            {
                ApplicationArea = All;
                Caption = 'Budget Lines';
                SubPageLink = Year = field(Year);
                Editable = IsOpen;
                UpdatePropagation = Both;
            }
        }
    }

    actions
    {
        area(Processing)
        {
            action(GenerateFactorLines)
            {
                ApplicationArea = All;
                Caption = 'Generate Factor Lines';
                Image = GetLines;
                Enabled = IsOpen;
                ToolTip = 'Create a Capacity Factor and Load Factor line for every station and month of the year.';

                trigger OnAction()
                var
                    GenerationBudgetMgt: Codeunit "Generation Budget Mgt.";
                begin
                    CurrPage.SaveRecord();
                    GenerationBudgetMgt.GenerateFactorLines(Rec.Year);
                    OpenFactors();
                end;
            }
            action(CalculateBudget)
            {
                ApplicationArea = All;
                Caption = 'Calculate Budget';
                Image = Calculate;
                Enabled = IsOpen;
                ToolTip = 'Create a line for every in-service turbine and month, and calculate Budget MWh from capacity, the station factors and Available Days.';

                trigger OnAction()
                var
                    GenerationBudgetMgt: Codeunit "Generation Budget Mgt.";
                begin
                    CurrPage.SaveRecord();
                    GenerationBudgetMgt.CalculateBudget(Rec.Year);
                    CurrPage.Update(false);
                end;
            }
            action(Approve)
            {
                ApplicationArea = All;
                Caption = 'Approve';
                Image = Approve;
                Enabled = IsOpen;
                ToolTip = 'Lock the budget so the reports compare against the agreed figures.';

                trigger OnAction()
                var
                    GenerationBudgetMgt: Codeunit "Generation Budget Mgt.";
                begin
                    GenerationBudgetMgt.Approve(Rec);
                    CurrPage.Update(false);
                end;
            }
            action(Reopen)
            {
                ApplicationArea = All;
                Caption = 'Reopen';
                Image = ReOpen;
                Enabled = not IsOpen;
                ToolTip = 'Reopen the budget for a revision.';

                trigger OnAction()
                var
                    GenerationBudgetMgt: Codeunit "Generation Budget Mgt.";
                begin
                    GenerationBudgetMgt.Reopen(Rec);
                    CurrPage.Update(false);
                end;
            }
        }
        area(Navigation)
        {
            action(StationFactors)
            {
                ApplicationArea = All;
                Caption = 'Station Factors';
                Image = Setup;
                ToolTip = 'View or enter the Capacity Factor and Load Factor of each station for each month.';

                trigger OnAction()
                begin
                    OpenFactors();
                end;
            }
        }
        area(Reporting)
        {
            action(BudgetReport)
            {
                ApplicationArea = All;
                Caption = 'Budget vs Actual';
                Image = Report;
                // RunObject = report "Generation Budget vs Actual";
                ToolTip = 'Show the budget, and compare it with actual generation.';
            }
        }
        area(Promoted)
        {
            group(Category_Process)
            {
                Caption = 'Process';

                actionref(GenerateFactorLines_Promoted; GenerateFactorLines) { }
                actionref(StationFactors_Promoted; StationFactors) { }
                actionref(CalculateBudget_Promoted; CalculateBudget) { }
                actionref(Approve_Promoted; Approve) { }
                actionref(Reopen_Promoted; Reopen) { }
            }
            actionref(BudgetReport_Promoted; BudgetReport) { }
        }
    }

    trigger OnAfterGetCurrRecord()
    begin
        IsOpen := Rec.Status = Rec.Status::Open;
    end;

    trigger OnNewRecord(BelowxRec: Boolean)
    begin
        IsOpen := true;
    end;

    var
        IsOpen: Boolean;

    local procedure OpenFactors()
    var
        StationBudgetFactor: Record "Station Budget Factor";
    begin
        StationBudgetFactor.SetRange(Year, Rec.Year);
        Page.Run(Page::"Station Budget Factors", StationBudgetFactor);
    end;
}