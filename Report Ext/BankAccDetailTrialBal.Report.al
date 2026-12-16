reportextension 50000 BkAccDTBExt extends "Bank Acc. - Detail Trial Bal."
{
    RDLCLayout = './Report Ext/BankAccDetailTrialBal.rdlc';

    // The NAV2014 version added an OnPreDataItem on the "Bank Account" dataitem that did:
    //     CurrReport.NewPagePerRecord := PrintOnlyOnePerPage;
    //     Clear(StartBalanceLCY);
    // BC25's base report already does both - see "Bank Acc. - Detail Trial Bal.", the
    // OnAfterGetRecord / OnPreDataItem on "Bank Account Ledger Entry". Report triggers cannot
    // be extended in a reportextension anyway, so the block was removed rather than rebuilt:
    // this extension now carries only the custom RDLC layout, which is the real change.
}
