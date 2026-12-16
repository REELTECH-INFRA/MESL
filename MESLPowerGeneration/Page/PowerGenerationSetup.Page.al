page 50100 "Power Generation Setup"
{
    Caption = 'Power Generation Setup';
    PageType = Card;
    SourceTable = "Power Generation Setup";
    ApplicationArea = All;
    UsageCategory = Administration;
    InsertAllowed = false;
    DeleteAllowed = false;

    layout
    {
        area(Content)
        {
            group(Numbering)
            {
                Caption = 'Numbering';

                field("Generation Nos."; Rec."Generation Nos.")
                {
                    ToolTip = 'Specifies the number series used for new power generation documents.';
                }
                field("Posted Generation Nos."; Rec."Posted Generation Nos.")
                {
                    ToolTip = 'Specifies the number series used for posted power generation documents.';
                }
            }
            group(Dimensions)
            {
                Caption = 'Dimensions';

                field("Turbine Dimension Code"; Rec."Turbine Dimension Code")
                {
                    ToolTip = 'Specifies the dimension whose values are the turbines, for example TURBINE.';
                }
            }
        }
    }

    actions
    {
        area(Navigation)
        {
            action(GenerationUnits)
            {
                Caption = 'Generation Units';
                Image = Setup;
                RunObject = page "Generation Units";
                ToolTip = 'Set up the turbines, their station and capacity.';
            }
        }
    }

    trigger OnOpenPage()
    begin
        Rec.GetSetup();
    end;
}
