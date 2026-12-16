page 50014 "prInstitutional Membership"
{
    PageType = List;
    SourceTable = "prInstitutional Membership";

    layout
    {
        area(content)
        {
            repeater(Control1102755000)
            {
                ShowCaption = false;
                field("Group No"; Rec."Group No")
                {
                    Editable = false;
                    ApplicationArea = All;
                }
                field("Institution No"; Rec."Institution No")
                {
                    ApplicationArea = All;
                }
                field(Description; Rec.Description)
                {
                    ApplicationArea = All;
                }
            }
        }
    }

    actions
    {
    }
}

