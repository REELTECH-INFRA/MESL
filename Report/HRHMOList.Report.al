// report 50015 "HR HMO List"
// {
//     DefaultLayout = RDLC;
//     RDLCLayout = './Report/HRHMOList.rdlc';

//     dataset
//     {
//         dataitem(Table60106; Table60106)
//         {
//             column(EmployeeNo_HRHMO; Table60106."Employee No.")
//             {
//             }
//             column(EmployeeName_HRHMO; Table60106."Employee Name")
//             {
//             }
//             column(Department_HRHMO; Table60106.Department)
//             {
//             }
//             column(NumberofBeneficiaries_HRHMO; Table60106."Number of Beneficiaries")
//             {
//             }
//             column(MedicalSchemeHospital_HRHMO; Table60106."Medical Scheme Hospital")
//             {
//             }
//             column(DeptName; HREmp."Department Code")
//             {
//             }
//             column(GName; HREmp."Global Dimension 2 Code")
//             {
//             }
//             column(Sn; Sn)
//             {
//             }
//             column(HospitalAddress_HRHMO; Table60106."Hospital Address")
//             {
//             }

//             trigger OnAfterGetRecord()
//             begin
//                 if HREmp.Get(Table60106."Employee No.") then
//                     Sn += 1;
//             end;
//         }
//     }

//     requestpage
//     {

//         layout
//         {
//         }

//         actions
//         {
//         }
//     }

//     labels
//     {
//     }

//     var
//         HREmp: Record "HR Employees";
//         Sn: Integer;
// }

