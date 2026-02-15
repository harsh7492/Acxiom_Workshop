
report 60001 "ReportEmp"
{
    UsageCategory = ReportsAndAnalysis;
    ApplicationArea = All;
    Caption = 'Employee Salary Slip';

    DefaultLayout = RDLC;
    RDLCLayout = 'SalarySlip.rdl';

    dataset
    {
        dataitem(EmployeeLedger; TableEmpLedger)
        {
            DataItemTableView = sorting("Employee No.", "Posting Date");
            RequestFilterFields = "Employee No.", "Posting Date";

            // Ledger fields
            column(EmployeeNo; "Employee No.") { }
            column(PostingDate; "Posting Date") { }
            column(SalaryMonth; "Salary Month") { }
            column(GrossSalary; "Gross Salary") { }
            column(Deductions; Deductions) { }
            column(NetSalary; "Net Salary") { }

            // Employee Master fields
            column(FirstName; Emp."First Name") { }
            column(LastName; Emp."Last Name") { }
            column(Department; Emp.Department) { }
            column(Designation; Emp.Designation) { }
            column(Address; Emp.Address) { }
            column(Address2; Emp."Address 2") { }
            column(City; Emp.City) { }
            column(State; Emp.State) { }
            column(PostCode; Emp."Post Code") { }
            column(Country; Emp."Country/Region Code") { }
            column(BasicSalary; Emp."Basic Salary") { }
            column(HRA; Emp.HRA) { }
            column(OtherAllowance; Emp."Other Allowance") { }
            column(TravellingAllowance; Emp."Travelling Allowance") { }
            column(Incentive; Emp.Incentive) { }
            column(PFAmount; Emp."PF Amount") { }
            column(PANNo; Emp."PAN No.") { }
            column(AadharNo; Emp."Aadhar No.") { }

            trigger OnAfterGetRecord()
            begin
                Clear(Emp);
                Emp.SetRange("No.", "Employee No.");
                Emp.FindFirst();
            end;
        }
    }

    requestpage
    {
        SaveValues = true;

        layout
        {
            area(Content)
            {
                group(Filter)
                {
                    Caption = 'Filters';
                    // ❌ NO FIELDS HERE
                    // Filters auto appear due to RequestFilterFields
                }
            }
        }
    }

    var
        Emp: Record TableEmpMaster;
}
