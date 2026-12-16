reportextension 50535 "Detail Trial Balance Ext" extends "Detail Trial Balance"
{
    //Caption = 'Detail Trial Balance';

    dataset
    {
        add("G/L Entry"){
            column(Add__Currency_Debit_Amount;"Add.-Currency Debit Amount")
            {}
            column(Add__Currency_Credit_Amount;"Add.-Currency Credit Amount")
            {}
            column(Recipient;Recipient)
            {}
            column(Additional_Currency_Amount;"Additional-Currency Amount")
            {}
            
        }
    }

    rendering
    {
        layout(DetailTrialBalanceRDLC)
        {
            Type = RDLC;
            LayoutFile = './Report/DetailTrialBalance.rdl';
        }
    }
}
