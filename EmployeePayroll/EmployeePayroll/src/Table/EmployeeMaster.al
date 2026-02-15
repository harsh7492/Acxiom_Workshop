table 70001 TableEmpMaster
{
    DataClassification = ToBeClassified;
    
    fields
    {
        field(1; "No."; Code[20]) { }

        field(2; "First Name"; Text[100]) { }
        field(3; "Last Name"; Text[100]) { }

        field(4; Department; Code[50]) { }
        field(5; Designation; Text[50]) { }

        field(6; "Basic Salary"; Decimal)
        {
            trigger OnValidate() begin CalculateNetSalary(); end;
        }

        field(7; HRA; Decimal)
        {
            trigger OnValidate() begin CalculateNetSalary(); end;
        }

        field(8; "Other Allowance"; Decimal)
        {
            trigger OnValidate() begin CalculateNetSalary(); end;
        }

        field(9; "Travelling Allowance"; Decimal)
        {
            trigger OnValidate() begin CalculateNetSalary(); end;
        }

        field(10; Incentive; Decimal)
        {
            trigger OnValidate() begin CalculateNetSalary(); end;
        }

        field(11; "PF Amount"; Decimal)
        {
            trigger OnValidate() begin CalculateNetSalary(); end;
        }

        field(12; "Net Salary"; Decimal)
        {
            Editable = false;
        }

        field(13; "Bank Account No."; Code[20])
        {
            TableRelation = "Bank Account"."No.";
        }

        field(14; "IFSC Code"; Code[15])
        {
            trigger OnValidate()
            begin
                if StrLen("IFSC Code") <> 11 then
                    Error('IFSC Code must be 11 characters.');
            end;
        }

        field(15; Address; Text[100]) { }
        field(16; "Address 2"; Text[100]) { }
        field(17; City; Text[50]) { }

        field(18; State; Code[20])
        {
            TableRelation = State;
        }

        field(19; "Post Code"; Code[20])
        {
            TableRelation = "Post Code";
        }

        field(20; "Country/Region Code"; Code[10])
        {
            TableRelation = "Country/Region";
        }

        field(21; "PAN No."; Code[10])
        {
            trigger OnValidate() begin ValidatePAN("PAN No."); end;
        }

        field(22; "Aadhar No."; Code[12])
        {
            trigger OnValidate() begin ValidateAadhar("Aadhar No."); end;
        }
    }

    keys
    {
        key(PK; "No.") { Clustered = true; }
    }

    trigger OnInsert()
    var
        EmpSetup: Record "TableEmpSetup";
        NoSeries: Codeunit "No. Series";
    begin
        if "No." <> '' then exit;

        EmpSetup.Get('SETUP');
        EmpSetup.TestField("Employee No. Series");

        "No." := NoSeries.GetNextNo(EmpSetup."Employee No. Series", WorkDate(), true);
    end;

    local procedure CalculateNetSalary()
    begin
        "Net Salary" :=
            "Basic Salary" + HRA + "Other Allowance" +
            "Travelling Allowance" + Incentive -
            "PF Amount";
    end;

    local procedure ValidatePAN(PAN: Code[10])
    var i: Integer;
    begin
        if StrLen(PAN) <> 10 then Error('PAN must be 10 characters.');

        for i := 1 to 5 do
            if not (PAN[i] in ['A'..'Z']) then Error('Invalid PAN.');

        for i := 6 to 9 do
            if not (PAN[i] in ['0'..'9']) then Error('Invalid PAN.');

        if not (PAN[10] in ['A'..'Z']) then Error('Invalid PAN.');
    end;

    local procedure ValidateAadhar(Aadhar: Code[12])
    var i: Integer;
    begin
        if StrLen(Aadhar) <> 12 then Error('Aadhar must be 12 digits.');

        for i := 1 to 12 do
            if not (Aadhar[i] in ['0'..'9']) then
                Error('Aadhar must be numeric.');
    end;
}
    
    
    // keys
    // {
    //     key(Key1; MyField)
    //     {
    //         Clustered = true;
    //     }
    // }
    
    // fieldgroups
    // {
    //     // Add changes to field groups here
    // }
    
    // var
    //     myInt: Integer;
    
    // trigger OnInsert()
    // begin
        
    // end;
    
    // trigger OnModify()
    // begin
        
    // end;
    
    // trigger OnDelete()
    // begin
        
    // end;
    
    // trigger OnRename()
    // begin
        
    // end;
    
