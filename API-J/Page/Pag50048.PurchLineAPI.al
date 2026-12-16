page 50048 PurchLineAPI
{
    APIGroup = 'purchinv';
    APIPublisher = 'MESL';
    APIVersion = 'v1.0';
    ApplicationArea = All;
    Caption = 'purchLineAPI';
    DelayedInsert = true;
    EntityName = 'line';
    EntitySetName = 'lines';
    PageType = API;
    SourceTable = "Purchase Line";
    ODataKeyFields = SystemId;
    InsertAllowed = true;
    AutoSplitKey = true;

    layout
    {
        area(Content)
        {
            repeater(General)
            {
                field(SystemId; Rec.SystemId)
                {

                }
                field(documentNo; Rec."Document No.")
                {

                }
                field(type; Rec.Type)
                {

                }
                field("No"; Rec."No.")
                {

                }
                field(description; Rec.Description)
                {

                }
                field(locationCode; Rec."Location Code")
                {

                }
                field(quantity; Rec.Quantity)
                {

                }
                field(UOM; Rec."Unit of Measure")
                {

                }
                field(directUnitCost; Rec."Direct Unit Cost")
                {

                }
                field(lineAmount; Rec."Line Amount")
                {

                }
                field(divisionCode; Rec."Shortcut Dimension 1 Code")
                {

                }
                field(departmentCode; Rec."Shortcut Dimension 2 Code")
                {

                }
                field("BuyfromVendorNo"; Rec."Buy-from Vendor No.")
                {

                }
                field("headerId"; Rec."Header Id")
                {

                }

            }
        }
    }

    var
        HeaderIdMissingErr: Label 'header_id is required to create a requisition line.';
        HeaderNotFoundErr: Label 'No requisition (purchase quote) was found for header_id %1.', Comment = '%1 = the GUID sent by the caller';

    trigger OnNewRecord(BelowxRec: Boolean)
    begin
        // Runs BEFORE the payload fields are validated. If we can already work out
        // which header the line belongs to (deep insert, or POST .../requisitions({id})/lines)
        // we stamp Document Type / Document No. / Line No. here, otherwise validating
        // "No.", Quantity, etc. fails with "Document No. must have a value".
        AssignHeader(GetHeaderId(), false);
    end;

    trigger OnInsertRecord(BelowxRec: Boolean): Boolean
    begin
        // Second chance: a flat POST to .../lines carries header_id in the body,
        // so it is only available once the payload has been applied.
        if Rec."Document No." = '' then
            AssignHeader(GetHeaderId(), true);
    end;

    local procedure AssignHeader(HeaderId: Guid; ThrowIfMissing: Boolean)
    var
        PurchaseHeader: Record "Purchase Header";
        PurchaseLine: Record "Purchase Line";
    begin
        if IsNullGuid(HeaderId) then begin
            if ThrowIfMissing then
                Error(HeaderIdMissingErr);
            exit;
        end;

        if not PurchaseHeader.GetBySystemId(HeaderId) then begin
            if ThrowIfMissing then
                Error(HeaderNotFoundErr, HeaderId);
            exit;
        end;

        Rec."Header Id" := PurchaseHeader.SystemId;
        Rec."Document Type" := PurchaseHeader."Document Type";
        Rec."Document No." := PurchaseHeader."No.";

        if Rec."Line No." = 0 then begin
            PurchaseLine.Reset();
            PurchaseLine.SetRange("Document Type", Rec."Document Type");
            PurchaseLine.SetRange("Document No.", Rec."Document No.");
            if PurchaseLine.FindLast() then
                Rec."Line No." := PurchaseLine."Line No." + 10000
            else
                Rec."Line No." := 10000;
        end;
    end;

    local procedure GetHeaderId(): Guid
    var
        PurchaseHeader: Record "Purchase Header";
        EmptyGuid: Guid;
        HeaderId: Guid;
    begin
        // 1. Sent in the body of a flat POST, or already stamped by the sub page link.
        if not IsNullGuid(Rec."Header Id") then
            exit(Rec."Header Id");

        // 2. Supplied as a filter by the sub page link / navigation property
        //    (deep insert and POST .../requisitions({id})/lines land here).
        if TryGetHeaderIdFromFilter(HeaderId) then
            exit(HeaderId);

        // 3. Caller sent document_no instead of header_id.
        if Rec."Document No." <> '' then
            if PurchaseHeader.Get(Rec."Document Type", Rec."Document No.") then
                exit(PurchaseHeader.SystemId);

        exit(EmptyGuid);
    end;

    local procedure TryGetHeaderIdFromFilter(var HeaderId: Guid): Boolean
    var
        FilterText: Text;
        CurrentFilterGroup: Integer;
    begin
        FilterText := Rec.GetFilter("Header Id");

        if FilterText = '' then begin
            CurrentFilterGroup := Rec.FilterGroup();
            Rec.FilterGroup(4); // sub page link filters live here
            FilterText := Rec.GetFilter("Header Id");
            Rec.FilterGroup(CurrentFilterGroup);
        end;

        FilterText := DelChr(FilterText, '=', '''"');
        if FilterText = '' then
            exit(false);

        exit(Evaluate(HeaderId, FilterText));
    end;

    // var
    //     IsDeepInsert: Boolean;

    // trigger OnInsertRecord(BelowxRec: Boolean): Boolean
    // var
    //     PurchHead: Record "Purchase Header";
    //     PurchLine: Record "Purchase Line";
    // begin
    //     if IsNullGuid(Rec."Header Id") then
    //         Error('headerId is required.');

    //     PurchHead.GetBySystemId(Rec."Header Id");
    //     Rec."Document Type" := PurchHead."Document Type";
    //     Rec."Document No." := PurchHead."No.";
    //     Rec."Buy-from Vendor No." := PurchHead."Buy-from Vendor No.";

    //     PurchLine.SetRange("Document Type", Rec."Document Type");
    //     PurchLine.SetRange("Document No.", Rec."Document No.");
    //     if PurchLine.FindLast() then
    //         Rec."Line No." := PurchLine."Line No." + 10000
    //     else
    //         Rec."Line No." := 10000;

    //     exit(true);
    // end;

    // trigger OnNewRecord(BelowxRec: Boolean)
    // var
    //     PurchHead: Record "Purchase Header";
    // begin
    //     if IsNullGuid(Rec."Header Id") then
    //         exit;

    //     if PurchHead.GetBySystemId(Rec."Header Id") then begin
    //         Rec."Document Type" := PurchHead."Document Type";
    //         Rec."Document No." := PurchHead."No.";
    //         Rec."Buy-from Vendor No." := PurchHead."Buy-from Vendor No.";
    //     end;
    // end;
}
