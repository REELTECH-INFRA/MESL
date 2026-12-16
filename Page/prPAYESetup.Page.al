page 50006 "prP.A.Y.E Setup"
{
    PageType = List;
    SourceTable = prPAYE;
    ApplicationArea = All;

    layout
    {
        area(content)
        {
            repeater(Control1102755000)
            {
                ShowCaption = false;
                field("Tier Code"; Rec."Tier Code")
                {
                }
                field("PAYE Tier"; Rec."PAYE Tier")
                {
                }
                field(Rate; Rec.Rate)
                {
                }
            }
        }
    }

    actions
    {
    }
}

