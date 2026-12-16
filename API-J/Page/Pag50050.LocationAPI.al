page 50050 LocationAPI
{
    APIGroup = 'location';
    APIPublisher = 'MESL';
    APIVersion = 'v1.0';
    ApplicationArea = All;
    Caption = 'locationAPI';
    DelayedInsert = true;
    EntityName = 'location';
    EntitySetName = 'locations';
    PageType = API;
    SourceTable = Location;

    layout
    {
        area(Content)
        {
            repeater(General)
            {
                field(SystemId; Rec.SystemId)
                {

                }
                field(Code; Rec.Code)
                {

                }
                field(Name; Rec.Name)
                {

                }
            }
        }
    }
}
