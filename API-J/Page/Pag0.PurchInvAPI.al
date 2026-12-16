page 50047 PurchInvAPI
{
    APIGroup = 'purchinv';
    APIPublisher = 'MESL';
    APIVersion = 'v1.0';
    ApplicationArea = All;
    Caption = 'purchInvAPI';
    DelayedInsert = true;
    EntityName = 'purchinv';
    EntitySetName = 'purchinvs';
    PageType = API;
    SourceTable = "Purchase Header";
    SourceTableView = where("Document Type" = const(Invoice));
    ODataKeyFields = SystemId;

    layout
    {
        area(Content)
        {
            repeater(General)
            {
                field(SystemId; Rec.SystemId)
                {

                }
                field("No"; Rec."No.")
                {

                }
                field("VendorNo"; Rec."Buy-from Vendor No.")
                {

                }
                field(vendorName; Rec."Buy-from Vendor Name")
                {

                }
                field(divisionCode; Rec."Shortcut Dimension 1 Code")
                {

                }
                field(departmentCode; Rec."Shortcut Dimension 2 Code")
                {

                }
                field(contact; Rec."Buy-from Contact")
                {

                }
                field(documentDate; Rec."Document Date")
                {

                }
                field(dueDate; Rec."Due Date")
                {

                }
                field(vendorInvoiceNo; Rec."Vendor Invoice No.")
                {

                }
                field("address"; Rec."Pay-to Address")
                {

                }
                field(phoneNo; Rec."Ship-to Phone No.")
                {

                }
                field("VATBusPostingGroup"; Rec."VAT Bus. Posting Group")
                {

                }
                part(lines; PurchLineAPI)
                {

                    EntityName = 'line';
                    EntitySetName = 'lines';
                    //   SubPageLink = "No." = field("No.");
                    SubPageLink = "Header Id" = field(SystemId);

                }

            }
        }
    }
    trigger OnInsertRecord(BelowxRec: Boolean): Boolean
    begin
        Rec."Document Type" := Rec."Document Type"::Invoice;
        Rec.Validate("Buy-from Vendor No.");
        exit(true);
    end;

    trigger OnNewRecord(BelowxRec: Boolean)
    begin
        Rec."Document Type" := Rec."Document Type"::Invoice;
        // Rec."Buy-from Vendor No." := rec."Buy-from Vendor No.";
    end;
}
