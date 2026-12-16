page 50037 "Payroll Posting Group Header"
{
    PageType = Card;
    SourceTable = "Payroll Posting Group Header";
    ApplicationArea = All;

    layout
    {
        area(content)
        {
            group(General)
            {
                field("Group Code"; Rec."Group Code")
                {
                }
                field(Description; Rec.Description)
                {
                }
            }
            part(Control5; "Payroll Posting Group Line")
            {
                SubPageLink = "Group Code" = FIELD ("Group Code");
            }
        }
    }

    actions
    {
    }
}

