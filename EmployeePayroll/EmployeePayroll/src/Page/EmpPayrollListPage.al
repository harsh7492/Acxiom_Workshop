page 60005 "PagePayrollList"
{
    PageType = List;
    SourceTable = "TableEmpLedger";
    ApplicationArea = All;
    UsageCategory = Tasks;
    Editable = true;
    Caption = 'Employee Payroll';

    layout
    {
        area(Content)
        {
            repeater(Group)
            {
                field("Employee No."; Rec."Employee No.")
                {
                    ApplicationArea = All;
                    TableRelation = "TableEmpMaster"."No.";

                    trigger OnValidate()
                    var
                        Emp: Record "TableEmpMaster";
                    begin
                        if Emp.Get(Rec."Employee No.") then begin
                            Rec."Posting Date" := WorkDate();
Rec."Salary Month" :=
    DMY2Date(
        1,
        Date2DMY(WorkDate(), 2),
        Date2DMY(WorkDate(), 3));
                            Rec."Gross Salary" := Emp."Basic Salary";
                            Rec."Deductions" := Emp."PF Amount";
                            Rec."Net Salary" := Emp."Net Salary";
                            Rec."First Name" := Emp."First Name";
                            Rec."Last Name" := Emp."Last Name";
                            Rec.Posted := false;
                        end;
                    end;
                }

                field("Posting Date"; Rec."Posting Date") { ApplicationArea = All; }
                field("Salary Month"; Rec."Salary Month") { ApplicationArea = All; Editable = false; }
                field("Gross Salary"; Rec."Gross Salary") { ApplicationArea = All; Editable = false; }
                field("Deductions"; Rec."Deductions") { ApplicationArea = All; }

                field("First Name"; Rec."First Name") { ApplicationArea = All; Editable = false; }
                field("Last Name"; Rec."Last Name") { ApplicationArea = All; Editable = false; }

                field("Net Salary"; Rec."Net Salary") { ApplicationArea = All; Editable = false; }
                field(Posted; Rec.Posted) { ApplicationArea = All; Editable = false; }
            }
        }
    }

    actions
    {
        area(Processing)
        {
            action(PostPayroll)
            {
                Caption = 'Post Payroll';
                Image = Post;
                Promoted = true;
                PromotedCategory = Process;
                PromotedIsBig = true;

                trigger OnAction()
                var
                    SelPayroll: Record "TableEmpLedger";
                    EmpSetup: Record "TableEmpSetup";
                    EmpMaster: Record "TableEmpMaster";
                    GenJnlLine: Record "Gen. Journal Line";
                    GLEntry: Record "G/L Entry";
                    PostLine: Codeunit "Gen. Jnl.-Post Line";
                    LineNo: Integer;
                    PostedCount: Integer;
                    FromDate: Date;
                    ToDate: Date;
                begin
                    CurrPage.SetSelectionFilter(SelPayroll);
                    if not SelPayroll.FindSet() then
                        Error('No employees selected.');

                    if not Confirm(
                        'Do you want to post payroll for %1 employees?',
                        false,
                        SelPayroll.Count)
                    then
                        exit;

                    if not EmpSetup.FindFirst() then
                        Error('Employee Setup is not defined.');

                    EmpSetup.TestField("Payroll Journal Template");
                    EmpSetup.TestField("Payroll Journal Batch");
                    EmpSetup.TestField("Payroll Expense Account");
                    EmpSetup.TestField("Salary Payable Account");

                    LineNo :=
                        GetNextLineNo(
                            EmpSetup."Payroll Journal Template",
                            EmpSetup."Payroll Journal Batch");

                    repeat
                        if SelPayroll.Posted then
                            continue;

                        if SelPayroll."Net Salary" <= 0 then
                            Error(
                                'Net Salary must be greater than zero for Employee %1.',
                                SelPayroll."Employee No.");

                        if not EmpMaster.Get(SelPayroll."Employee No.") then
                            Error(
                                'Employee Master not found for %1.',
                                SelPayroll."Employee No.");

                        // ----- Duplicate check (Month-wise) -----
                        FromDate :=
                            DMY2Date(
                                1,
                                Date2DMY(SelPayroll."Posting Date", 2),
                                Date2DMY(SelPayroll."Posting Date", 3));

                        ToDate := CalcDate('<CM>', FromDate);

                        GLEntry.Reset();
                        GLEntry.SetRange("Document No.", SelPayroll."Employee No.");
                        GLEntry.SetRange("Posting Date", FromDate, ToDate);

                        if GLEntry.FindFirst() then
                            Error(
                                'Payroll already posted for Employee %1 for this month.',
                                SelPayroll."Employee No.");

                        // ----- Journal Line -----
                        GenJnlLine.Init();
                        GenJnlLine."Journal Template Name" :=
                            EmpSetup."Payroll Journal Template";
                        GenJnlLine."Journal Batch Name" :=
                            EmpSetup."Payroll Journal Batch";
                        GenJnlLine."Line No." := LineNo;
                        LineNo += 10000;

                        GenJnlLine."Posting Date" := SelPayroll."Posting Date";
                        GenJnlLine."Document No." := SelPayroll."Employee No.";
                        GenJnlLine."Document Type" :=
                            GenJnlLine."Document Type"::Payment;

                        GenJnlLine."Account Type" :=
                            GenJnlLine."Account Type"::"G/L Account";
                        GenJnlLine.Validate(
                            "Account No.",
                            EmpSetup."Payroll Expense Account");

                        GenJnlLine."Bal. Account Type" :=
                            GenJnlLine."Bal. Account Type"::"G/L Account";
                        GenJnlLine.Validate(
                            "Bal. Account No.",
                            EmpSetup."Salary Payable Account");

                        GenJnlLine.Amount := SelPayroll."Net Salary";
                        GenJnlLine.Description :=
                            StrSubstNo(
                                'Salary %1 - %2 %3',
                                SelPayroll."Salary Month",
                                EmpMaster."First Name",
                                EmpMaster."Last Name");

                        GenJnlLine.Insert(true);
                        PostLine.RunWithCheck(GenJnlLine);

                        SelPayroll.Posted := true;
                        SelPayroll.Modify(true);

                        PostedCount += 1;

                    until SelPayroll.Next() = 0;

                    Message(
                        'Payroll successfully posted for %1 employees.',
                        PostedCount);
                end;
            }
        }
    }

    local procedure GetNextLineNo(
        JournalTemplate: Code[10];
        JournalBatch: Code[10]): Integer
    var
        GenJnlLine: Record "Gen. Journal Line";
    begin
        GenJnlLine.SetRange("Journal Template Name", JournalTemplate);
        GenJnlLine.SetRange("Journal Batch Name", JournalBatch);

        if GenJnlLine.FindLast() then
            exit(GenJnlLine."Line No." + 10000)
        else
            exit(10000);
    end;
}
