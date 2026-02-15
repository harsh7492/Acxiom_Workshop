table 50001 Student
{
    DataClassification = ToBeClassified;
    
    fields
    {
        field(1; "Roll No"; Integer)
        {
            Caption = 'Roll No';
        }

        field(2; "Name"; Text[100])
        {
            Caption = 'Name';
        }

        field(3; "Class"; Text[20])
        {
            Caption = 'Class';
        }

        field(4; "City"; Text[50])
        {
            Caption = 'City';
        }

        field(5; "Address"; Text[250])
        {
            Caption = 'Address';
        }

        field(6; "Mobile"; Text[15])
        {
            Caption = 'Mobile No.';
        }

        field(7; "Pin Code"; Text[10])
        {
            Caption = 'Pin Code';
        }

        field(8; "Father Name"; Text[100])
        {
            Caption = 'Father Name';
        }

        field(9; "Mother Name"; Text[100])
        {
            Caption = 'Mother Name';
        }

        field(10; "Aadhar No"; Text[12])
        {
            Caption = 'Aadhar No.';
            trigger OnValidate();
            var
                qunit:Codeunit MyCodeunit;
                begin
                    qunit.IntValidation();
                end;
        }

        field(11; "State"; Option)
        {
            OptionMembers = Bihar,UP,Jharkhand,Uttrakhand;
            Caption = 'State';
        }

        field(12; "PAN No"; Code[10])
        {
            Caption = 'PAN No.';
        }

        field(13; "Blood Group"; Code[5])
        {
            Caption = 'Blood Group';
        }

        field(14; "Branch"; Option)
        {
            OptionMembers=MCA,BCA,BTech,MBA,BBA;
            Caption = 'Branch';
        }

        field(15; "Year"; Integer)
        {
            Caption = 'Year';
        }

        field(16; "Sports"; Boolean)
        {
            Caption = 'Sports';
        }

        field(17; "Gender"; Option)
        {
            OptionMembers=Male,Female,Other;
            Caption = 'Gender (Male)';
        }

        field(18; "Food Type"; Option)
        {
            Caption = 'Food Type';
            OptionMembers = Veg,NonVeg;
        }

        field(19; "Disabilities"; Boolean)
        {
            Caption = 'Disabilities';
        }

        field(20; "Height"; Decimal)
        {
            Caption = 'Height';
        }

        field(21; "Weight"; Decimal)
        {
            Caption = 'Weight';
        }

        field(22; "Skill"; Text[100])
        {
            Caption = 'Skill';
        }
    }
    
    keys
    {
        key(Key1; "Roll No")
        {
            Clustered = true;
        }
    }
    
    fieldgroups
    {
        // Add changes to field groups here
    }
    
    var
        myInt: Integer;
    
    trigger OnInsert()
    begin
        
    end;
    
    trigger OnModify()
    begin
        
    end;
    
    trigger OnDelete()
    begin
        
    end;
    
    trigger OnRename()
    begin
        
    end;
    
}