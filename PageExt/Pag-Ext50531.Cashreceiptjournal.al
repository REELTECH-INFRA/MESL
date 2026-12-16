pageextension 50531 "Cash receipt journals" extends "Cash Receipt Journal"
{

    layout
    {


    }

    actions
    {
        modify(post)
        {
            trigger OnBeforeAction()
            begin
                if CompanyName = 'Mainstream Foundation' then begin
                    Rec.Testfield(Rec."Shortcut Dimension 1 Code");
                    Rec.Testfield(Rec."Shortcut Dimension 2 Code");
                end;

            end;
        }

    }

}
