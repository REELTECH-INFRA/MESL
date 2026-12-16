page 50045 VendorAPI
{
    APIGroup = 'vendor';
    APIPublisher = 'MESL';
    APIVersion = 'v1.0';
    ApplicationArea = All;
    Caption = 'vendorAPI';
    DelayedInsert = true;
    EntityName = 'vendor';
    EntitySetName = 'vendors';
    PageType = API;
    SourceTable = Vendor;

    layout
    {
        area(Content)
        {
            repeater(General)
            {
                field(SystemId; Rec.SystemId)
                {

                }
                field(no; Rec."No.")
                {

                }
                field(name; Rec.Name)
                {

                }
                field("email"; Rec."E-Mail")
                {

                }
                field("phoneNo"; Rec."Phone No.")
                {

                }
            }
        }
    }
}
