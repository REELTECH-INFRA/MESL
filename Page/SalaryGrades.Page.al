page 50018 "Salary Grades"
{
    PageType = List;
    SourceTable = "Salary Grades";
    ApplicationArea = All;

    layout
    {
        area(content)
        {
            repeater(Control1102756000)
            {
                ShowCaption = false;
                field("Salary Grade"; Rec."Salary Grade")
                {
                }
                field(Description; Rec.Description)
                {
                }
                field("Pays NHF"; Rec."Pays NHF")
                {
                    Visible = false;
                }
                field("Pays NSITF"; Rec."Pays NSITF")
                {
                    Visible = false;
                }
            }
        }
    }

    actions
    {
        area(navigation)
        {
            group("Salary Notches")
            {
                Caption = 'Salary Notches';
                action(Notch)
                {
                    Caption = 'Notch';
                    Image = NumberGroup;
                    Promoted = true;
                    PromotedCategory = Process;
                    PromotedIsBig = true;
                    RunObject = Page "Salary Notches";
                    RunPageLink = "Salary Grade" = FIELD ("Salary Grade");
                }
            }
        }
    }
}

