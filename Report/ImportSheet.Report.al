report 50025 "Import Sheet"

{

    DefaultLayout = RDLC;

    RDLCLayout = './Report/ImportSheet.rdlc';

    dataset

    {

        dataitem("Integer"; "Integer")

        {

            trigger OnAfterGetRecord()

            begin

                ImportSheet(Number);

                /*

                CustRec.INIT;

                CustRec."No." := ColText[1];

                CustRec.VALIDATE(Name  , ColText[2]);

                CustRec."Customer Posting Group" := ColText[3];

                CustRec."Global Dimension 1 Code" := ColText[4];

                CustRec.VALIDATE("Global Dimension 1 Code");

                EVALUATE(CustRec."Created Date" , ColText[5]);

                EVALUATE(CustRec."Last Date Modified" , ColText[6]);

                EVALUATE(CustRec."Open Date" , ColText[7]);

                //CustRec.Contact     := ColText[4];
 
 
 
                //CustRec."Phone No." := ColText[5];

                //CustRec."E-Mail" :=  ColText[6];

                //EVALUATE(CustRec."Customer Type" , ColText[7]);

                //CustRec."Shortcut Dimension 3 Code" := ColText[5];

                //CustRec."Shortcut Dimension 4 Code" := ColText[6];

                //CustRec.Address  := ColText[8];

                //CustRec."Addres0s 2" := ColText[9];
 
                CustRec."Gen. Bus. Posting Group" := 'LOCAL';

                CustRec."VAT Bus. Posting Group" := 'VAT';

                IF NOT CustRec.INSERT THEN CustRec.MODIFY;
 
                */

                /*

                SalesEntriesHeader1.INIT;

                EVALUATE(SalesEntriesHeader1.SN,ColText[1]);

                EVALUATE(SalesEntriesHeader1."Transaction No.",ColText[2]);

                EVALUATE(SalesEntriesHeader1."Transaction ID",ColText[3]);

                SalesEntriesHeader1."Customer No" := ColText[4];

                SalesEntriesHeader1.Currency := ColText[5];

                EVALUATE(SalesEntriesHeader1."Due Date",ColText[6]);

                EVALUATE(SalesEntriesHeader1.Rate,ColText[7]);

                SalesEntriesHeader1.Memo := ColText[8];

                SalesEntriesHeader1."PO No." := ColText[9];

                EVALUATE(SalesEntriesHeader1."Shipment Date",ColText[10]);

                EVALUATE(SalesEntriesHeader1."Transaction Date",ColText[11]);

                SalesEntriesHeader1.INSERT;

                */

                /*

                SalesEntries1.INIT;

                EVALUATE(SalesEntries1.SN,ColText[1]);

                EVALUATE(SalesEntries1."Transaction No",ColText[2]);

                EVALUATE(SalesEntries1."Transaction ID",ColText[3]);

                SalesEntries1."Customer name":= ColText[4];

                SalesEntriesHeader1.Currency := ColText[5];

                EVALUATE(SalesEntries1."Due Date",ColText[6]);

                EVALUATE(SalesEntries1.Rate,ColText[7]);

                SalesEntries1."Description 2" := ColText[8];

                SalesEntries1.Description := ColText[9];

                EVALUATE(SalesEntries1."Shipment Date",ColText[10]);

                EVALUATE(SalesEntries1."Transaction Date",ColText[11]);

                EVALUATE(SalesEntries1.Type,ColText[12]);

                SalesEntries1."Item Code" := ColText[13];

                EVALUATE(SalesEntries1."Unit Price",ColText[14]);

                EVALUATE(SalesEntries1.Quantity,ColText[15]);

                EVALUATE(SalesEntries1.Amount,ColText[16]);

                EVALUATE(SalesEntries1."Amount FCY",ColText[17]);

                SalesEntries1."PO No" := ColText[18];

                SalesEntries1.VATPRod := 'NOVAT';

                SalesEntries1.INSERT;

                */

                /*

                VendRec.INIT;

                VendRec."No." := ColText[1];

                VendRec."No.2" := ColText[2];

                VendRec.VALIDATE(Name  , ColText[3]);

                VendRec."Vendor Posting Group" := ColText[4];

                VendRec."Gen. Bus. Posting Group" := ColText[5];

                VendRec."VAT Bus. Posting Group" := ColText[6];

                EVALUATE(VendRec."Vendor Type" , ColText[7]);

                VendRec."Currency Code" := ColText[8];

                IF NOT VendRec.INSERT THEN VendRec.MODIFY;

                */


                /*

                GlAccount.INIT;

                GlAccount."No." := ColText[1];

                GlAccount.Name := ColText[2];

                EVALUATE(GlAccount."Account Type",ColText[3]);

                EVALUATE(GlAccount."Income/Balance",ColText[4]);

                EVALUATE(GlAccount.Totaling,ColText[5]);

                GlAccount.INSERT;

                */

                /*

                Item.INIT;

                Item."No."  := ColText[1];

                Item.VALIDATE(Description , ColText[2]);

                Item.VALIDATE("Description 3" , ColText[3]);

                Item."Base Unit of Measure" := ColText[4];

                Item."Inventory Posting Group" := ColText[5];

                Item."Shelf No." := ColText[6];

                Item."Global Dimension 1 Code" := ColText[7];

                Item."Purch. Unit of Measure" := ColText[8];

                Item."Item Category Code"  := ColText[9];

                //Item.VALIDATE("Product Group Code"  , ColText[5]);

                Item.Project := ColText[10];

                Item."No. 2" := ColText[11];

                EVALUATE(Item."Unit Price", ColText[12]);

                Item."Reordering Policy" := Item."Reordering Policy"::"Fixed Reorder Qty.";

                EVALUATE(Item."Reorder Point", ColText[13]);

                Item."Preferred Vendor" := ColText[14];

                Item."Consumption Rate" := ColText[15];

                Item."OEM Country" := ColText[16];

                Item."Gen. Prod. Posting Group" := ColText[17];

                Item."Costing Method" := Item."Costing Method"::Average;

                Item."VAT Prod. Posting Group"  := ColText[18];

                Item."E-Mail" := ColText[19];

                Item."Business Address" := ColText[20];

                Item.Currency := ColText[21];

                Item.Notes := ColText[22];

                //Item.Size := ColText[9];

                //Item.Supplier := ColText[9];

                IF NOT Item.INSERT THEN

                Item.MODIFY;
 
                IF NOT IUOM.GET(Item."No.",Item."Base Unit of Measure") THEN BEGIN

                  IUOM."Item No." := Item."No.";

                  IUOM.Code := Item."Base Unit of Measure";

                  IUOM."Qty. per Unit of Measure" := 1;

                  IUOM.INSERT;

                END;
 
                */

                /*

                ItemCheckExistence.INIT;

                EVALUATE(ItemCheckExistence."S/N" , ColText[1]);

                ItemCheckExistence.Template  := ColText[2];

                ItemCheckExistence.Batch := ColText[3];

                EVALUATE(ItemCheckExistence."Line No." , ColText[4]);

                ItemCheckExistence.VALIDATE("Entry Type" , ItemCheckExistence."Entry Type"::"Negative Adjmt.");

                //ItemJnLine.VALIDATE("Posting Date" , DMY2DATE(28,2,2015));

                EVALUATE(ItemCheckExistence."Posting Date",ColText[5]);

                ItemCheckExistence.VALIDATE("Document No." , ColText[6]);

                ItemCheckExistence.VALIDATE(ItemCheckExistence."Item No." , ColText[7]);

                ItemCheckExistence.VALIDATE("Location Code" , ColText[8]);

                EVALUATE(ItemCheckExistence.Quantity, ColText[9]);

                ItemCheckExistence.INSERT;

                */

                /*

                ItemJnLine.INIT;

                ItemJnLine."Journal Template Name"  := ColText[1];

                ItemJnLine."Journal Batch Name"     := ColText[2];

                EVALUATE(ItemJnLine."Line No." , ColText[3]);

                ItemJnLine.VALIDATE("Entry Type" , ItemJnLine."Entry Type"::"Positive Adjmt.");

                ItemJnLine.VALIDATE("Posting Date" , DMY2DATE(31,8,2021));

                //EVALUATE(ItemJnLine."Posting Date",ColText[4]);

                //ItemJnLine.VALIDATE("Posting Date");

                //ItemJnLine.VALIDATE("Document No." , ColText[4]);

                ItemJnLine.VALIDATE("Document No.",'OpenBal31/08/2021');

                ItemJnLine.VALIDATE(ItemJnLine."Item No." , ColText[4]);

                ItemJnLine.VALIDATE("Location Code" , ColText[5]);

                EVALUATE(ItemJnLine.Quantity, ColText[6]);

                ItemJnLine.VALIDATE(Quantity);

                ItemJnLine.VALIDATE("Gen. Prod. Posting Group",'OPBAL');

                EVALUATE(ItemJnLine."Unit Amount" , ColText[7]);

                ItemJnLine.VALIDATE("Unit Amount");

                ItemJnLine.VALIDATE("Shortcut Dimension 1 Code",ColText[8]);

                //ItemJnLine.Description := 'Stock Opening Balance for 01/03/2015';

                //ItemJnLine."Reason Code" := 'BREAKAGES';

                ItemJnLine.INSERT;

                */



                GenJnlLine.Init;

                GenJnlLine."Journal Template Name" := 'General';

                GenJnlLine."Journal Batch Name" := 'Default';

                Evaluate(GenJnlLine."Line No.", ColText[1]);

                GenJnlLine.Validate("Line No.");

                Evaluate(GenJnlLine."Posting Date", ColText[2]);

                GenJnlLine.Validate("Posting Date");

                //GenJnlLine.VALIDATE("Document Type",GenJnlLine."Document Type"::Invoice);

                //GenJnlLine."Account Type" := GenJnlLine."Account Type"::Customer;

                Evaluate(GenJnlLine."Account Type", ColText[3]);

                GenJnlLine.Validate("Account No.", ColText[4]);

                GenJnlLine.Validate("Document No.", ColText[5]);

                GenJnlLine.Validate("External Document No.", ColText[6]);

                GenJnlLine.Validate(Description, ColText[7]);

                GenJnlLine.Validate("Currency Code", ColText[8]);

                Evaluate(GenJnlLine.Amount, ColText[9]);

                GenJnlLine.Validate(Amount);

                Evaluate(GenJnlLine."Amount (LCY)", ColText[10]);

                GenJnlLine.Validate("Amount (LCY)");

                //GenJnlLine.VALIDATE("External Document No.",ColText[10]);

                //GenJnlLine.VALIDATE("Document No." ,ColText[10]);

                //GenJnlLine.VALIDATE("Source Code",'GENJNL');

                GenJnlLine.Validate("Source Code", 'PAYMENTJNL');

                //EVALUATE(GenJnlLine."Due Date",ColText[11]);

                GenJnlLine.Validate("Shortcut Dimension 1 Code", ColText[11]);

                //GenJnlLine.VALIDATE("Bal. Account Type" ,GenJnlLine."Bal. Account Type" :: "G/L Account");

                //GenJnlLine.VALIDATE("Bal. Account No.",'999999');

                //GenJnlLine.VALIDATE("Bal. Account No.",ColText[12]);

                //GenJnlLine.VALIDATE("External Document No.",'Bill_Check_Line');

                GenJnlLine.Insert;

                /*

                Temp.INIT;

                EVALUATE(Temp.SN ,ColText[1]);

                Temp."External Doc No" := ColText[2];

                EVALUATE(Temp.Date, ColText[3]);

                Temp."Docn No" := ColText[4];

                EVALUATE(Temp.Amount , ColText[5]);

                Temp.Desc   := ColText[6];

                Temp.INSERT;

                */

                /*

                NC.INIT;

                EVALUATE(NC.SN ,ColText[1]);

                NC.Description := ColText[2];

                NC."Customer Code" := ColText[3];

                NC."Customer name" := ColText[4];

                NC.Location   := ColText[5];

                NC.Contact   := ColText[6];

                NC."Phone No" := ColText[7];

                NC.Email    := ColText[8];

                EVALUATE(NC."Customer Type",ColText[9]);

                NC.INSERT;

                */

                /*

                GenJnlLine.INIT;

                GenJnlLine."Journal Template Name" := 'CASHRCPT';

                GenJnlLine."Journal Batch Name" := 'GENERAL';

                EVALUATE(GenJnlLine."Line No." , ColText[1]);

                GenJnlLine.VALIDATE("Line No.");

                EVALUATE(GenJnlLine."Posting Date",ColText[2]);

                GenJnlLine.VALIDATE("Posting Date");

                GenJnlLine."Account Type" := GenJnlLine."Account Type"::Customer;

                GenJnlLine.VALIDATE("Account No.",ColText[3]);

                GenJnlLine.VALIDATE("Document No." ,ColText[4]);

                GenJnlLine.VALIDATE(Narration ,ColText[5]);

                EVALUATE(GenJnlLine.Amount,ColText[6]);

                GenJnlLine.VALIDATE(Amount);

                GenJnlLine.VALIDATE("Bal. Account Type" ,GenJnlLine."Bal. Account Type" :: "Bank Account");

                GenJnlLine.VALIDATE("Bal. Account No.",ColText[7]);

                GenJnlLine."Source Code" := 'CASHRECJNL';

                GenJnlLine.INSERT;

                */

                /*

                receiptJnl.INIT;

                EVALUATE(receiptJnl.SN,ColText[1]);

                EVALUATE(receiptJnl."Posting Date",ColText[2]);

                receiptJnl."Document No" := ColText[3];

                EVALUATE(receiptJnl."Account Type", ColText[4]);

                receiptJnl."Acoount No" := ColText[5];

                receiptJnl.Currency := ColText[6];

                receiptJnl."Account name" := ColText[7];

                receiptJnl.Narration := ColText[8];

                EVALUATE(receiptJnl.Amount,ColText[9]);

                EVALUATE(receiptJnl.Rate,ColText[10]);

                EVALUATE(receiptJnl."Amount FCY",ColText[11]);

                receiptJnl.INSERT;

                */

                /*

                UploadPayments.INIT;

                EVALUATE(UploadPayments.SN,ColText[1]);

                EVALUATE(UploadPayments."Posting Date",ColText[2]);

                UploadPayments."Document No" := ColText[3];

                UploadPayments.Currency := ColText[4];

                EVALUATE(UploadPayments."Account Type",ColText[5]);

                UploadPayments."Account No" := ColText[6];

                UploadPayments."Account Name" := ColText[7];

                UploadPayments.Branch := ColText[8];

                UploadPayments.Narration := ColText[9];

                EVALUATE(UploadPayments."Amount LCY",ColText[10]);

                EVALUATE(UploadPayments.Rate,ColText[11]);

                EVALUATE(UploadPayments."FCY Amount",ColText[12]);

                UploadPayments.INSERT;

                */


                /*

                GenJnlLine.INIT;

                GenJnlLine."Journal Template Name" := 'general';

                GenJnlLine."Journal Batch Name" := 'DEFAULT';

                EVALUATE(GenJnlLine."Line No." ,ColText[1]);

                GenJnlLine.VALIDATE("Line No.");

                GenJnlLine.VALIDATE("Account Type" ,GenJnlLine."Account Type"::"Fixed Asset");

                GenJnlLine.VALIDATE(GenJnlLine."Account No.",ColText[2]);

                EVALUATE(GenJnlLine."Posting Date" , ColText[3]);

                GenJnlLine.VALIDATE("Posting Date");

                GenJnlLine."Document No." := 'FAOPBAL011021';

                EVALUATE(GenJnlLine.Amount,ColText[4]);

                GenJnlLine.VALIDATE(GenJnlLine.Amount);
 
                EVALUATE(GenJnlLine."FA Posting Date" ,ColText[5]);

                GenJnlLine.VALIDATE("Bal. Account Type" ,GenJnlLine."Bal. Account Type"::"G/L Account");

                GenJnlLine.VALIDATE("Bal. Account No.",ColText[6]);

                GenJnlLine.Description := 'Fixed Asset Opening Balance as of 01/10/2021';

                GenJnlLine.VALIDATE(GenJnlLine."FA Posting Type",GenJnlLine."FA Posting Type"::Depreciation);

                GenJnlLine.VALIDATE(GenJnlLine."Depreciation Book Code" ,'MESL');

                //GenJnlLine.Narration := 'Fixed Asset Opening Balance as of 01/03/2015';

                GenJnlLine.INSERT;

                */

                /*

                UpdateItemSupplier.INIT;

                UpdateItemSupplier.Code  := ColText[1];

                UpdateItemSupplier.Description := ColText[2];

                UpdateItemSupplier."Spplier Code" := ColText[3];

                UpdateItemSupplier.INSERT;

                */

                /*SizeRec.INIT;

                SizeRec."No."  := ColText[1];

                SizeRec.Description := ColText[2];

                SizeRec.Size := ColText[5];

                SizeRec.INSERT;

                */

                //Salary Grade

                /*SalaryGrades.INIT;

                SalaryGrades."Salary Grade" := ColText[1];

                SalaryGrades.Description := ColText[2];

                SalaryGrades.INSERT;*/

                /*

                //SalaryNotch

                SalaryNotch.INIT;

                SalaryNotch."Salary Grade" := ColText[1];

                SalaryNotch."Salary Notch" := ColText[2];

                SalaryNotch.Description := ColText[3];

                SalaryNotch.INSERT;

                */

                //Trans

                /*

                SalaryStepNotchTransactions.INIT;

                SalaryStepNotchTransactions."Salary Grade" := ColText[1];

                SalaryStepNotchTransactions."Salary Step/Notch" := ColText[2];

                SalaryStepNotchTransactions."Transaction Code" := ColText[3];

                //EVALUATE(SalaryStepNotchTransactions."Transaction Type",ColText[4]);

                EVALUATE(SalaryStepNotchTransactions.Amount,ColText[4]);

                EVALUATE(SalaryStepNotchTransactions."Entry No",ColText[5]);

                SalaryStepNotchTransactions.INSERT;

                */

                /*

                prTransactionCodes.INIT;

                prTransactionCodes."Transaction Code" := ColText[1];

                prTransactionCodes."Transaction Name" := ColText[2];

                EVALUATE(prTransactionCodes."Transaction Type",ColText[3]);

                EVALUATE(prTransactionCodes.Frequency,ColText[4]);

                prTransactionCodes.INSERT;

                */

                /*

                //Employee

                HREmployee.INIT;

                HREmployee."No." := ColText[1];

                HREmployee."First Name" := ColText[2];

                HREmployee."Middle Name" := ColText[3];

                HREmployee."Last Name" := ColText[4];

                HREmployee."Residential Address" := ColText[5];

                HREmployee.City := ColText[6];

                HREmployee."Cellular Phone Number" := ColText[7];

                EVALUATE(HREmployee.Gender,ColText[8]);

                HREmployee."Country Code" := ColText[9];

                //HREmployee."Department Code" := ColText[10];

                HREmployee."Company E-Mail" := ColText[10];

                EVALUATE(HREmployee."Full / Part Time",ColText[11]);

                EVALUATE(HREmployee."Contract Type",ColText[12]);

                EVALUATE(HREmployee."Marital Status",ColText[13]);

                EVALUATE(HREmployee."Date Of Birth",ColText[14]);

                EVALUATE(HREmployee."Date Of Join",ColText[15]);

                HREmployee."Job Title" := ColText[16];

                HREmployee."PIN No." := ColText[17];

                HREmployee."Salary Grade" := ColText[18];

                HREmployee."Pension House" := ColText[19];

                HREmployee."Salary Notch/Step" := ColText[20];

                HREmployee."Salary Grade1"  := ColText[21];

                HREmployee."Location/Division Code" := ColText[22];

                HREmployee.Department := ColText[23];

                HREmployee.INSERT;

                */

                //Basic

                /*prSalaryCard.INIT;

                prSalaryCard."Employee Code" := ColText[1];

                EVALUATE(prSalaryCard."Basic Pay",ColText[2]);

                EVALUATE(prSalaryCard."Pays PAYE",ColText[3]);

                prSalaryCard.INSERT;

                */

                /*UpdateBasic.INIT;

                UpdateBasic."Emp No" := ColText[1];

                EVALUATE(UpdateBasic.Basic,ColText[2]);

                EVALUATE(UpdateBasic."Pays Paye",ColText[3]);

                UpdateBasic.INSERT;

                */

                /*prInstitutionalMembership.INIT;

                prInstitutionalMembership."Group No" := ColText[1];

                prInstitutionalMembership."Institution No" := ColText[2];

                prInstitutionalMembership.Description := ColText[3];

                prInstitutionalMembership.INSERT;

                */

            end;

            // trigger OnPreDataItem()

            // begin

            //     ExcelBuf.Reset;

            //     ExcelBuf.DeleteAll;

            //     ExcelBuf.OpenBook(ServerFileName, SheetName);

            //     ExcelBuf.ReadSheet;

            //     if ExcelBuf.FindLast then
            //         SetRange(Number, 2, ExcelBuf."Row No.");

            // end;

            trigger OnPreDataItem()
            begin
                ExcelBuf.Reset();
                ExcelBuf.DeleteAll();

                ExcelBuf.OpenBookStream(ExcelInStream, SheetName);
                ExcelBuf.ReadSheet();
                ExcelBuf.CloseBook();

                if ExcelBuf.FindLast() then
                    SetRange(Number, 2, ExcelBuf."Row No.")
                else
                    CurrReport.Break();
            end;

        }

    }

    requestpage

    {

        layout

        {

            area(content)

            {

                group(Options)

                {

                    Caption = 'Options';

                    group("Import from")

                    {

                        Caption = 'Import from';

                        field(FileName; FileName)

                        {

                            Caption = 'Workbook File Name';
                            ApplicationArea = All;
                            Editable = false;

                            trigger OnAssistEdit()
                            var
                                SheetSelectionStream: InStream;
                            begin
                                if not TempBlob.HasValue() then
                                    RequestFile();

                                TempBlob.CreateInStream(SheetSelectionStream);

                                SheetName :=
                                    ExcelBuf.SelectSheetsNameStream(SheetSelectionStream);
                            end;

                            trigger OnValidate()

                            begin

                                //FileNameOnAfterValidate;

                            end;

                        }

                        field(SheetName; SheetName)

                        {
                            Caption = 'Worksheet Name';
                            ApplicationArea = All;
                            Editable = false;

                            trigger OnAssistEdit()
                            var
                                SheetSelectionStream: InStream;
                            begin
                                if not TempBlob.HasValue() then
                                    RequestFile();

                                if not TempBlob.HasValue() then
                                    exit;

                                TempBlob.CreateInStream(SheetSelectionStream);

                                SheetName :=
                                    ExcelBuf.SelectSheetsNameStream(SheetSelectionStream);
                            end;

                        }

                    }

                }

            }

        }

        actions

        {

        }

    }

    labels

    {

    }

    var

        ExcelBuf: Record "Excel Buffer" temporary;
        ExcelInStream: InStream;

        ColText: array[100] of Text[250];

        FileMgt: Codeunit "File Management";

        FileName: Text;

        ServerFileName: Text;

        SheetName: Text[250];

        Text005: Label 'Imported from Excel ';

        Text006: Label 'Import Excel File';

        GlAccount: Record "G/L Account";

        Item: Record Item;

        ItemCategory: Record "Item Category";

        // BC25: table 5723 "Product Group" was removed in v15 - product groups

        // became first-level children of Item Categories. Nothing here used it.

        GenProdPstGrp: Record "Gen. Product Posting Group";

        InvPostingGrp: Record "Inventory Posting Group";

        IUOM: Record "Item Unit of Measure";

        CustRec: Record Customer;

        VendRec: Record Vendor;

        UOM: Record "Unit of Measure";

        ItemJnLine: Record "Item Journal Line";

        GenJnlLine: Record "Gen. Journal Line";

        BankAcc: Record "Bank Account";
        TempBlob: Codeunit "Temp Blob";

        DefDim: Record "Default Dimension";

        DimensionValue: Record "Dimension Value";

        HREmployee: Record "HR-Employee";

        SalaryGrades: Record "Salary Grades";

        SalaryNotch: Record "Salary Notch";

        SalaryStepNotchTransactions: Record "Salary Step/Notch Transactions";

        prSalaryCard: Record "prSalary Card";

        SalesEntries1: Record "Sales Entries1";

        SalesEntriesHeader1: Record "Sales Entries Header1";

        prTransactionCodes: Record "prTransaction Codes";

        Temp: Record Temp;

        prInstitutionalMembership: Record "prInstitutional Membership";

        FixedAsset: Record "Fixed Asset";



    procedure ImportSheet(RowNumber: Integer)

    begin

        Clear(ColText);

        ExcelBuf.SetRange(ExcelBuf."Row No.", RowNumber);

        if ExcelBuf.FindFirst then begin

            repeat

                ColText[ExcelBuf."Column No."] := ExcelBuf."Cell Value as Text";

            until ExcelBuf.Next = 0;

        end;

    end;



    local procedure RequestFile()
    var
        UploadStream: InStream;
        ExcelOutStream: OutStream;
    begin
        if not UploadIntoStream(
            'Excel Files (*.xlsx)|*.xlsx',
            UploadStream)
        then
            Error('No Excel file was selected.');

        Clear(TempBlob);
        Clear(SheetName);

        TempBlob.CreateOutStream(ExcelOutStream);
        CopyStream(ExcelOutStream, UploadStream);
    end;

}