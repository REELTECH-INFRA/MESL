page 50013 "prMembership Groups"
{
    PageType = List;
    SourceTable = "prMembership Groups";
    ApplicationArea = All;

    layout
    {
        area(content)
        {
            repeater(Control1102755000)
            {
                ShowCaption = false;
                field("Group No"; Rec."Group No")
                {
                }
                field(Description; Rec.Description)
                {
                }
                field(Comments; Rec.Comments)
                {
                }
            }
        }
    }

    actions
    {
        area(navigation)
        {
            group("Member Details")
            {
                Caption = 'Member Details';
                action("Institutional Listing")
                {
                    Caption = 'Institutional Listing';
                    Image = IndustryGroups;
                    RunObject = Page "prInstitutional Membership";
                    RunPageLink = "Group No" = FIELD ("Group No");
                }
            }
        }
    }
}

