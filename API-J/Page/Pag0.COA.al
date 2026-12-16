page 50046 COA
{
    APIGroup = 'chart';
    APIPublisher = 'MESL';
    APIVersion = 'v1.0';
    ApplicationArea = All;
    Caption = 'coa';
    DelayedInsert = true;
    EntityName = 'chart';
    EntitySetName = 'charts';
    PageType = API;
    SourceTable = "G/L Account";
    SourceTableView = where("Account Type" = const(Posting));
    
    layout
    {
        area(Content)
        {
            repeater(General)
            {
                field(SystemId;Rec.SystemId)
                {
                    
                }
                field("no"; Rec."No.")
                {
                    
                }
                field(name;Rec.Name)
                {
                    
                }
            }
        }
    }
}
