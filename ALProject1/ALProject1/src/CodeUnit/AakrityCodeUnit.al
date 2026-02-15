codeunit 50001 MyCodeunit
{
    procedure IntValidation()
    var 
    MyInt: Integer;
    newtable: Record Student;
    begin
            if( StrLen(newtable."Aadhar No")<12)
            then
                begin
                Error('aadhar number must be 12 digit long');
                end;

    end;
   trigger OnRun()
    begin
        
    end;
    
    var
        myInt: Integer;
}