page 50007 "prBank Structure"
{
    PageType = List;
    SourceTable = "prBank Structure";
    ApplicationArea = All;

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field("Bank Code"; Rec."Bank Code")
                {
                }
                field("Branch Code"; Rec."Branch Code")
                {
                }
                field("Bank Name"; Rec."Bank Name")
                {
                }
                field("Branch Name"; Rec."Branch Name")
                {
                }
                field(Address; Rec.Address)
                {
                }
                field("Bank Sort Code"; Rec."Bank Sort Code")
                {
                }
            }
        }
    }

    actions
    {
    }
}

