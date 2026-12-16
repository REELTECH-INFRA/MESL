page 50110 Station
{
    PageType = List;
    ApplicationArea = All;
    UsageCategory = Lists;
    SourceTable = Station;

    layout
    {
        area(Content)
        {
            repeater(Documents)
            {
                field(Name; Rec.Name)
                {

                }
                field(Description; Rec.Description)
                {

                }
            }
        }
    }

    actions
    {
        area(Processing)
        {
            action(ActionName)
            {

                trigger OnAction()
                begin

                end;
            }
        }
    }

    var
        myInt: Integer;
}