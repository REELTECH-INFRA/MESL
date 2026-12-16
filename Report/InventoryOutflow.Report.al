report 50036 "Inventory Outflow"
{
    DefaultLayout = RDLC;
    RDLCLayout = './Report/InventoryOutflow.rdlc';

    dataset
    {
        dataitem("Item Ledger Entry"; "Item Ledger Entry")
        {
            DataItemTableView = WHERE ("Entry Type" = CONST ("Negative Adjmt."));
            RequestFilterFields = "Posting Date", "Global Dimension 1 Code";
            column(GlobalDimension1Code_ItemLedgerEntry; "Item Ledger Entry"."Global Dimension 1 Code")
            {
            }
            column(CostAmountActual_ItemLedgerEntry; "Item Ledger Entry"."Cost Amount (Actual)")
            {
            }
            column(DocumentNo_ItemLedgerEntry; "Item Ledger Entry"."Document No.")
            {
            }
            column(Description_ItemLedgerEntry; "Item Ledger Entry".Description)
            {
            }
            column(LocationCode_ItemLedgerEntry; "Item Ledger Entry"."Location Code")
            {
            }
            column(Quantity_ItemLedgerEntry; Abs("Item Ledger Entry".Quantity))
            {
            }
            column(ItemNo_ItemLedgerEntry; "Item Ledger Entry"."Item No.")
            {
            }
            column(PostingDate_ItemLedgerEntry; Format("Item Ledger Entry"."Posting Date"))
            {
            }
            column(QBCode; QBCode)
            {
            }
            column(SharePointID; SharePointID)
            {
            }
            column(ReferenceID; ReferenceID)
            {
            }
            column(UnitofMeasureCode_ItemLedgerEntry; "Item Ledger Entry"."Unit of Measure Code")
            {
            }
            column(UnitCost; UnitCost)
            {
            }
            column(StockBalance; StockBalance)
            {
            }
            column(PageNo; CurrReport.PageNo)
            {
            }
            column(DateTime; CurrentDateTime)
            {
            }
            column(Picture; CompanyInfo.Picture)
            {
            }
            column(Filters; "Item Ledger Entry".GetFilters)
            {
            }
            column(SN; SN)
            {
            }
            column(WorkOrderNo_ItemLedgerEntry; "Item Ledger Entry"."Work Order No.")
            {
            }
            column(ItemUnitCost; ItemUnitCost)
            {
            }
            column(ItemDesc; ItemDesc)
            {
            }
            column(TurbineCode; TurbineCode)
            {
            }

            trigger OnAfterGetRecord()
            begin
                if ItemRec.Get("Item Ledger Entry"."Item No.") then begin
                    QBCode := ItemRec."No. 2";
                    ReferenceID := "Item Ledger Entry"."External Document No.";
                end else begin
                    QBCode := '';
                    ReferenceID := '';
                end;

                CompanyInfo.Get;
                CompanyInfo.CalcFields(Picture);

                SN := SN + 1;

                if ItemRec.Get("Item Ledger Entry"."Item No.") then begin
                    ItemRec.CalcFields(Inventory);
                    StockBalance := ItemRec.Inventory;
                    if StockBalance <> 0 then
                        ItemUnitCost := ItemRec."Unit Cost"
                    else
                        ItemUnitCost := 0;
                    ItemDesc := ItemRec.Description;
                end;

                ValuEntry.SetRange("Item Ledger Entry No.", "Entry No.");
                if ValuEntry.Find('-') then begin
                    ValuEntry.CalcSums("Cost per Unit");
                    UnitCost := ValuEntry."Cost per Unit";
                end;

                if DimSetEntry.Get("Item Ledger Entry"."Dimension Set ID", 'TURBINE') then

                    //TurbineCode := DimSetEntry."Dimension Value Name"
                    TurbineCode := DimSetEntry."Dimension Value Code"
                else
                    TurbineCode := '';
            end;
        }
    }

    requestpage
    {

        layout
        {
        }

        actions
        {
        }
    }

    labels
    {
    }

    var
        ItemRec: Record Item;
        QBCode: Code[100];
        SharePointID: Code[50];
        ReferenceID: Code[50];
        UnitCost: Decimal;
        StockBalance: Decimal;
        CompanyInfo: Record "Company Information";
        SN: Integer;
        ValuEntry: Record "Value Entry";
        SRANo: Code[50];
        ItemUnitCost: Decimal;
        ItemDesc: Text[100];
        DimSetEntry: Record "Dimension Set Entry";
        ILE: Record "Item Ledger Entry";
        TurbineCode: Code[10];
}

