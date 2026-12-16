page 50101 "Generation Units"
{
    Caption = 'Generation Units';
    PageType = List;
    SourceTable = "Generation Unit";
    ApplicationArea = All;
    UsageCategory = Lists;

    layout
    {
        area(Content)
        {
            repeater(Units)
            {
                field("Turbine Code"; Rec."Turbine Code")
                {
                    ToolTip = 'Specifies the turbine. This is a value of the turbine dimension, for example 1G5.';


                }
                field(Description; Rec.Description)
                {
                    ToolTip = 'Specifies a description of the turbine.';
                    Editable = false;

                }
                field(Station; Rec.Station)
                {
                    ToolTip = 'Specifies the station the turbine belongs to.';
                }
                field("In Service"; Rec."In Service")
                {
                    ToolTip = 'Specifies whether the turbine is offered on new power generation documents.';
                }
                field(CurrentHourlyCapacity; CurrentHourlyCapacity)
                {
                    Caption = 'Current Hourly Capacity (MWh)';
                    DecimalPlaces = 0 : 2;
                    Editable = false;
                    ToolTip = 'Specifies the hourly capacity in force on the work date. Change it by adding a dated line in Capacities.';

                    trigger OnDrillDown()
                    begin
                        OpenCapacities();
                    end;
                }
                field("Generated MWh"; Rec."Generated MWh")
                {
                    ToolTip = 'Specifies the posted generated MWh within the date filter.';
                }
            }
        }
    }

    actions
    {
        area(Navigation)
        {
            action(Capacities)
            {
                Caption = 'Capacities';
                Image = Calendar;
                ToolTip = 'View or add the dated hourly capacities of the turbine.';

                trigger OnAction()
                begin
                    OpenCapacities();
                end;
            }
            action(LedgerEntries)
            {
                Caption = 'Ledger Entries';
                Image = LedgerEntries;
                RunObject = page "Generation Ledger Entries";
                RunPageLink = "Turbine Code" = field("Turbine Code");
                RunPageView = sorting("Turbine Code", "Posting Date");
                ToolTip = 'View the posted generation entries of the turbine.';
            }
        }
        area(Promoted)
        {
            actionref(Capacities_Promoted; Capacities) { }
            actionref(LedgerEntries_Promoted; LedgerEntries) { }
        }
    }

    trigger OnAfterGetRecord()
    var
        GenerationUnitCapacity: Record "Generation Unit Capacity";
    begin
        GenerationUnitCapacity.FindHourlyCapacity(Rec."Turbine Code", WorkDate(), CurrentHourlyCapacity);
    end;

    var
        CurrentHourlyCapacity: Decimal;

    local procedure OpenCapacities()
    var
        GenerationUnitCapacity: Record "Generation Unit Capacity";
    begin
        GenerationUnitCapacity.SetRange("Turbine Code", Rec."Turbine Code");
        Page.Run(Page::"Generation Unit Capacities", GenerationUnitCapacity);
    end;
}
