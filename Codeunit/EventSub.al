codeunit 50010 subscriptions
{
    [EventSubscriber(ObjectType::Table, Database::"G/L Entry", 'OnAfterCopyGLEntryFromGenJnlLine', '', false, false)]
    local procedure CopyFromGenJnl(var GLEntry: Record "G/L Entry"; var GenJournalLine: Record "Gen. Journal Line")
    begin
        // RBS
        GLEntry."WHT Vendor" := GenJournalLine."WHT Vendor";
        GLEntry."WHT Vendor Name" := GenJournalLine."WHT Vendor Name";
        GLEntry.Recipient := GenJournalLine.Recipient;
        GLEntry."Vendor TIN" := GenJournalLine."Vendor TIN";
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Item Jnl.-Post Line", 'OnAfterInitItemLedgEntry', '', false, false)]
    local procedure OnAfterInitItemLedgEntry(var  NewItemLedgEntry: Record "Item Ledger Entry"; var ItemJournalLine: Record "Item Journal Line"; var ItemLedgEntryNo: Integer)
    begin
        NewItemLedgEntry."SRA No" := ItemJournalLine."SRA No";
        NewItemLedgEntry."SRIN No" := ItemJournalLine."SRIN No.";
        NewItemLedgEntry."Work Order No." := ItemJournalLine."Work Order No."
    end;

    // [EventSubscriber(ObjectType::Codeunit, Codeunit::"Item Jnl.-Post Line", 'OnBeforeInsertItemLedgEntry', '', false, false)]
    // local procedure OnBeforerInsertItemLedgEntry(var ItemLedgerEntry: Record "Item Ledger Entry"; var ItemJournalLine: Record "Item Journal Line"; var TransferItem: Booolean; var Ol)
    // begin
    //     ItemLedgerEntry."SRA No" := ItemJournalLine."SRA No";
    //     ItemLedgerEntry."SRIN No" := ItemJournalLine."SRIN No.";
    //     ItemLedgerEntry."Work Order No." := ItemJournalLine."Work Order No."
    // end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Item Jnl.-Post Line", 'OnAfterInsertValueEntry', '', false, false)]
    local procedure OnAfterInsertValueEntry(var  ValueEntry: Record "Value Entry"; ItemJournalLine: Record "Item Journal Line"; var  ItemLedgerEntry: Record "Item Ledger Entry"; var ValueEntryNo: Integer)
    begin
        ValueEntry."SRA No" := ItemJournalLine."SRA No";
        ValueEntry."SRIN No" := ItemJournalLine."SRIN No.";
        ValueEntry."Work Order No." := ItemJournalLine."Work Order No.";
    end;
}