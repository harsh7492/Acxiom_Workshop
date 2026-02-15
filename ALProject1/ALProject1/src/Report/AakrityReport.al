report 50001 MyReport
{
    UsageCategory = ReportsAndAnalysis;
    ApplicationArea = All;
    DefaultLayout = rdlc;
    RDLCLayout='Aakrity_Report.rdl';
    
    dataset
    {
        dataitem("Purchase Header"; "Purchase Header")
        {
            RequestFilterFields="No.";
            column(No_1;"No.")
            {
                
            }
            column(Pay_to_Name;"Pay-to Name")
            {
                
            }
            column(Pay_to_Address;"Pay-to Address")
            {
                
            }
            column(Pay_to_City;"Pay-to City")
            {
                
            }
            dataitem("Purchase Line";"Purchase Line"){
                DataItemLinkReference="Purchase Header";
                DataItemLink= "Document No."=field("No.");
                column(Document_No_;"Document No."){}
                column(No_;"No."){}
                column(Quantity;Quantity){}
                column(Unit_Price__LCY_;"Unit Price (LCY)"){}


                
            }
        }
    }
    
    requestpage
    {
        AboutTitle = 'Teaching tip title';
        AboutText = 'Teaching tip content';
        layout
        {
            
        }
    
        actions
        {
            area(processing)
            {
                action(LayoutName)
                {
                    
                }
            }
        }
    }
    
   
    
    var
        myInt: Integer;
}