<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
<!DOCTYPE html PUBLIC "-//W3C//DTD HTML 4.01 Transitional//EN" "http://www.w3.org/TR/html4/loose.dtd">
<html>
<head>

<meta http-equiv="Content-Type" content="text/html; charset=ISO-8859-1">
<title>Monzil Closing Balance</title>

<link rel="stylesheet" href="//code.jquery.com/ui/1.12.1/themes/base/jquery-ui.css">
<link rel="stylesheet" href="/resources/demos/style.css">
<script src="https://code.jquery.com/jquery-1.12.4.js"></script>
<script src="https://code.jquery.com/ui/1.12.1/jquery-ui.js"></script>

</head>
<style> 
<style>

/* .datepicker
{ 
    width: 10.5em;
    height: 2.5em;
} */
body {
 /*  background-image: url('../../Media/bg6.jpg') ;
  background-repeat: no-repeat;
  background-size:  /* 300px 100px    auto ; */
  background-color: #cccccc; 
}

 {
	box-sizing: border-box;
}

input[type=text],select,textarea {
	width: 100%;
	padding: 5px;
	border: 1px solid #ccc;
	border-radius: 4px;
	resize: vertical;
}

label {
	padding: 5px 5px 5px 0;
	display: inline-block;
}

input[type=submit] {
	background-color: #4CAF50;
	color: white;
	padding: 12px 20px;
	border: none;
	border-radius: 4px;
	cursor: pointer;
	float: left;
}

input[type=submit]:hover {
	background-color: #45a049;
}

.container {
	border-radius: 5px;
	background-color: #FAE5D3;
	padding: 20px;
}

.col-15 {
	float: left;
	width: 20%;
}
.col-20 {
	float: left;
	width: 20%;
}
.colr-15 {
	float: left;
	width: 15%;
	margin-left: 50px;
}
.colr-20 {
	float: left;
	width: 28%;
	
}
.colr-new {
	float: left;
	width: 10%;
	
}
.col-25 {
	float: left;
	width: 40%;
}

.col-35{
float: left;
	width: 30%;
	margin-top: 6px;
}

.col-75 {
	float: left;
	width: 50%;
	margin-top: 6px;
}
.col-80 {
	float: left;
	width: 52%;
	margin-top: 6px;
}

/* Clear floats after the columns */
.row:after {
	content: "";
	display: table;
	clear: both;
}

/* Responsive layout - when the screen is less than 600px wide, make the two columns stack on top of each other instead of next to each other */
@media screen and (max-width: 600px) {
	.col-25,.col-75,input[type=submit] {
		width: 100%;
		margin-top: 0;
	}
}
.autocomplete-items {
  position: absolute;
  border: 1px  solid #d4d4d4;
  border-bottom: none;
  border-top: none;
  z-index: 99;
  left: 40px;
  right: 0;
  width:300px
}

.autocomplete-items div {
  padding: 10px;
  cursor: pointer;
  background-color: #fff; 
  border-bottom: 1px solid #d4d4d4; 
}

.autocomplete-items div:hover {
  background-color: #e9e9e9; 
}

.autocomplete-active {
  background-color: DodgerBlue !important; 
  color: #ffffff; 
}
.autocomplete-items {
  position: absolute;
  border: 1px solid #d4d4d4;
  border-bottom: none;
  border-top: none;
  z-index: 99;
  top: 100%;
  left: 0;
  right: 0;
}

.autocomplete-items div {
  padding: 10px;
  cursor: pointer;
  background-color: #fff; 
  border-bottom: 1px solid #d4d4d4; 
}

.autocomplete-items div:hover {
  background-color: #e9e9e9; 
}

.autocomplete-active {
  background-color: DodgerBlue !important; 
  color: #ffffff; 
}

</style> 

<script type="text/javascript">
var DataMap="";
var product_nature="";
function SetValue(key,value,itemsl){
	if(itemsl=='L'){
		var Node ='"'+ key+'"'+":"+'"'+value+'"';
	}
	else{
		var Node ='"'+ key+'"'+":"+'"'+value+'"'+",";
	}
	DataMap=DataMap+Node;
   }
	function clear(){
		DataMap="";
	}
	function xmlFinal(){
		DataMap="{"+DataMap+"}";
  }
function IsValidInteger(myNum) {
    var filter = /^[0-9]$/;
    return filter.test(myNum);
}
var availableTags=[];
$( function() {	 
	  $( "#LoanCode" ).autocomplete({
	    source: availableTags
	  });
} );
function fetchLoanData(){
	
    clear();	
	SetValue("LoggedBranch", document.getElementById("OfficeCode").value,"N");
	SetValue("Class", "LmsEntryValidation","N");
	SetValue("Method", "FetchLoanAccountList","L");
	xmlFinal();
	$.ajax({
		  method: "POST",
		  url: "TransactionServlet",
		  data: { DataString: DataMap }
		})
		  .done(function( responseMessage ) {
		    var obj = JSON.parse(responseMessage);
		    if (obj.ERROR_MSG != "") {
				alert(obj.ERROR_MSG);
			} else {				 
				var item_srting=obj.ACCOUNTSLIST;	
				 var item_arrayList = item_srting.split('#');
				 for(var i = 0; i < item_arrayList.length; i++) {
					    var item_keyValue = item_arrayList[i].split(':');
					    availableTags.push(item_keyValue[0]);						    
				 }				 
			}
	});		  			
}
function initValues(){
	var dt = new Date();
	var user = "<%= session.getAttribute("User_Id")%>";
	var usr_brn = "<%= session.getAttribute("BranchCode")%>";	
	document.getElementById("OfficeCode").value=usr_brn;
	fetchLoanData();
	document.getElementById("LoanCode").value="";
	document.getElementById("BorrowerName").value="";
	document.getElementById("FinYear").value="";
	document.getElementById("PrinBalance").value="0";
	document.getElementById("UnProfitBalance").value="0";
	document.getElementById("RentBalance").value="0";
	document.getElementById("AddRentBalance").value="0";
	document.getElementById("Principal").value="0";
	document.getElementById("UnProfit").value="0";
	document.getElementById("ProfitRent").value="0";
	document.getElementById("AddRent").value="0";
	document.getElementById("PrinReal").value="0";
	document.getElementById("UnProfitReal").value="0";
	document.getElementById("ProfitRentReal").value="0";
	document.getElementById("AddRentReal").value="0";
	document.getElementById("UnProfitCharged").value="0";
	document.getElementById("RentEarned").value="0";
	document.getElementById("AddRentCharged").value="0";
	
	document.getElementById("LoanCode").focus();
}
function refresh(){
	var usr_brn = "<%= session.getAttribute("BranchCode")%>";	
	document.getElementById("OfficeCode").value=usr_brn;
	document.getElementById("PrinBalance").value="0";
	document.getElementById("UnProfitBalance").value="0";
	document.getElementById("RentBalance").value="0";
	document.getElementById("AddRentBalance").value="0";
	document.getElementById("Principal").value="0";
	document.getElementById("UnProfit").value="0";
	document.getElementById("ProfitRent").value="0";
	document.getElementById("AddRent").value="0";
	document.getElementById("PrinReal").value="0";
	document.getElementById("UnProfitReal").value="0";
	document.getElementById("ProfitRentReal").value="0";
	document.getElementById("AddRentReal").value="0";
	document.getElementById("UnProfitCharged").value="0";
	document.getElementById("RentEarned").value="0";
	document.getElementById("AddRentCharged").value="0";
}
 function LoanCodeValidation(event){
	clear();
	if (event.keyCode == 13 || event.which == 13) 
	{
		if(document.getElementById("LoanCode").value.toString().length != 13)
		{
			confirm("Loan Code should be 13 digit");
			document.getElementById("LoanCode").focus();
		}
		else
		{	refresh();
			document.getElementById("FinYear").focus();
		}
	}
} 

function IsValidFinyear(yr) {
    var filter = /^[0-9]+[-]*[0-9]$/;
    return filter.test(vr);
}
function FinYearValidation(event){
	if (event.keyCode == 13 || event.which == 13) {
		/* if(!IsValidFinyear(document.getElementById("FinYear").value)){
			alert("Invalid FinYear Format !!");
			 document.getElementById("FinYear").focus();}
		else{ */
	clear();
	var string=document.getElementById("LoanCode").value;
	var finyear = document.getElementById("FinYear").value;
	finyear = (finyear==='')?"2021-2022":finyear;
	//alert(finyear);
	document.getElementById("LoanCode").value=string.padStart(13, '0');
	SetValue("OfficeCode", document.getElementById("OfficeCode").value,"N");
	SetValue("LoanCode", document.getElementById("LoanCode").value,"N");
	SetValue("FinYear", finyear,"N");
	SetValue("Class", "LmsEntryValidation","N");
	SetValue("Method", "FetchFinYearData","L");	
	xmlFinal();				
	$.ajax({
		  method: "POST",
		  url: "TransactionServlet",
		  data: { DataString: DataMap }
		})
		  .done(function( responseMessage ) {
		    var obj = JSON.parse(responseMessage);
		    var name = "";
		    name = obj.BORROWER_NAME;
		    if (obj.ERROR_MSG != "") {
				alert(obj.ERROR_MSG);
				refresh();
			} else {
				if (obj.FIN_YEAR!=null) {
					refresh();
					var c = confirm("Closing Balance alredy exists!! Do you Want to Update?");
					if (c == true){
						document.getElementById("BorrowerName").value=obj.NAME1;
						
						document.getElementById("FinYear").value=obj.FIN_YEAR;
						document.getElementById("PrinBalance").value=obj.CUM_PRIN_BAL;
						document.getElementById("UnProfitBalance").value=obj.CUM_UN_PROFIT_BAL;
						document.getElementById("RentBalance").value=obj.CUM_RENT_BAL;
						document.getElementById("AddRentBalance").value=obj.CUM_ADD_RENT_BAL;
						document.getElementById("Principal").value=obj.ADV_PRIN;
						document.getElementById("UnProfit").value = obj.ADV_UN_PROFIT;
						document.getElementById("ProfitRent").value = obj.ADV_PROFIT_RENT;
						document.getElementById("AddRent").value=obj.ADV_ADD_RENT;
						document.getElementById("PrinReal").value=obj.PRIN_REAL;
						document.getElementById("UnProfitReal").value=obj.UN_PROFIT_REAL;
						document.getElementById("ProfitRentReal").value=obj.PROFIT_RENT_REAL;
						document.getElementById("AddRentReal").value=obj.ADD_RENT_REAL;
						document.getElementById("UnProfitCharged").value = obj.UN_PROFIT_CHARGED;
						document.getElementById("RentEarned").value = obj.RENT_CHARGED;
						document.getElementById("AddRentCharged").value = obj.ADD_RENT_CHARGED;
								
						document.getElementById("PrinBalance").focus();
					  }
					else{
						initValues();
						}
					}
				  else if(obj.NAME1 !=null)
					{
					 refresh();
					 var c = confirm("No infomation found for this loan account!!! Do you Want to Insert new record?");
					 if (c == true){
					 document.getElementById("BorrowerName").value=obj.NAME1;
					document.getElementById("PrinBalance").focus();
					 }
					 else{
							initValues();
							}
					} 
				
				else{
					    alert("Invalid account number");
						document.getElementById("LoanCode").focus();	
				}
				
			}		
	  });												
}
}
function PrinBalanceValidation(event){
	if (event.keyCode == 13 || event.which == 13) {
		if(document.getElementById("PrinBalance").value==""){
			 alert("Principal Balance Should not be blank !!");
			    document.getElementById("PrinBalance").focus();
		}else{
			if (isNaN(document.getElementById("PrinBalance").value)) {
			    alert("Principal Balance Must be Number !!");
			    document.getElementById("PrinBalance").focus();
			  }
			else{
				
    				document.getElementById("PrinBalance").value=parseFloat(document.getElementById("PrinBalance").value).toFixed(2);
    				document.getElementById("UnProfitBalance").focus();
    			}
			} 
		}
			
}
function UnProfitBalanceValidation(event){
	if (event.keyCode == 13 || event.which == 13) {
		if(document.getElementById("UnProfitBalance").value==""){
			 alert("Unearned Profit Balance Should not be blank !!");
			    document.getElementById("UnProfitBalance").focus();
		}else{
			if (isNaN(document.getElementById("UnProfitBalance").value)) {
			    alert("Unearned Profit Balance Must be Number !!");
			    document.getElementById("UnProfitBalance").focus();
			  }
			else{
				
    				document.getElementById("UnProfitBalance").value=parseFloat(document.getElementById("UnProfitBalance").value).toFixed(2);
    				document.getElementById("RentBalance").focus();
    			}
			} 
		}
			
}
function RentBalanceValidation(event){
	if (event.keyCode == 13 || event.which == 13) {
		if(document.getElementById("RentBalance").value==""){
			 alert("Rent Balance Should not be blank !!");
			    document.getElementById("RentBalance").focus();
		}else{
			if (isNaN(document.getElementById("RentBalance").value)) {
			    alert("Rent Balance Must be Number !!");
			    document.getElementById("RentBalance").focus();
			  }
			else{
				
    				document.getElementById("RentBalance").value=parseFloat(document.getElementById("RentBalance").value).toFixed(2);
    				document.getElementById("AddRentBalance").focus();
    			}
			} 
		}
			
}
function AddRentBalanceValidation(event){
	if (event.keyCode == 13 || event.which == 13) {
		if(document.getElementById("AddRentBalance").value==""){
			 alert("Additional Rent Balance Should not be blank !!");
			    document.getElementById("AddRentBalance").focus();
		}else{
			if (isNaN(document.getElementById("AddRentBalance").value)) {
			    alert("Additional Rent Balance Must be Number !!");
			    document.getElementById("AddRentBalance").focus();
			  }
			else{
				
    				document.getElementById("AddRentBalance").value=parseFloat(document.getElementById("AddRentBalance").value).toFixed(2);
    				document.getElementById("Principal").focus();
    			}
			} 
		}
			
}
function PrincipalValidation(event){
	if (event.keyCode == 13 || event.which == 13) {
		if(document.getElementById("Principal").value==""){
			 alert("Principal Balance Should not be blank !!");
			    document.getElementById("Principal").focus();
		}else{
			if (isNaN(document.getElementById("Principal").value)) {
			    alert("Principal Balance Must be Number !!");
			    document.getElementById("Principal").focus();
			  }
			else{
				
    				document.getElementById("Principal").value=parseFloat(document.getElementById("Principal").value).toFixed(2);
    				document.getElementById("UnProfit").focus();
    			}
			} 
		}
			
}
function UnProfitValidation(event){
	if (event.keyCode == 13 || event.which == 13) {
		if(document.getElementById("UnProfit").value==""){
			 alert("Unearned Profit Balance Should not be blank !!");
			    document.getElementById("UnProfit").focus();
		}else{
			if (isNaN(document.getElementById("UnProfit").value)) {
			    alert("Unearned Profit Balance Must be Number !!");
			    document.getElementById("UnProfit").focus();
			  }
			else{
				
    				document.getElementById("UnProfit").value=parseFloat(document.getElementById("UnProfit").value).toFixed(2);
    				document.getElementById("ProfitRent").focus();
    			}
			} 
		}
			
}
function ProfitRentValidation(event){
	if (event.keyCode == 13 || event.which == 13) {
		if(document.getElementById("ProfitRent").value==""){
			 alert("Profit Rent Should not be blank !!");
			    document.getElementById("ProfitRent").focus();
		}else{
			if (isNaN(document.getElementById("ProfitRent").value)) {
			    alert("Profit Rent Must be Number !!");
			    document.getElementById("ProfitRent").focus();
			  }
			else{
				
    				document.getElementById("ProfitRent").value=parseFloat(document.getElementById("ProfitRent").value).toFixed(2);
    				document.getElementById("AddRent").focus();
    			}
			} 
		}
			
}
function AddRentValidation(event){
	if (event.keyCode == 13 || event.which == 13) {
		if(document.getElementById("AddRent").value==""){
			 alert("Additional Rent Should not be blank !!");
			    document.getElementById("AddRent").focus();
		}else{
			if (isNaN(document.getElementById("AddRent").value)) {
			    alert("Additional Rent Must be Number !!");
			    document.getElementById("AddRent").focus();
			  }
			else{
				
    				document.getElementById("AddRent").value=parseFloat(document.getElementById("AddRent").value).toFixed(2);
    				document.getElementById("PrinReal").focus();
    			}
			} 
		}
			
}
function PrinRealValidation(event){
	if (event.keyCode == 13 || event.which == 13) {
		if(document.getElementById("PrinReal").value==""){
			 alert("Principal Realized Should not be blank !!");
			    document.getElementById("PrinReal").focus();
		}else{
			if (isNaN(document.getElementById("PrinReal").value)) {
			    alert("Principal Realized Must be Number !!");
			    document.getElementById("PrinReal").focus();
			  }
			else{
				
    				document.getElementById("PrinReal").value=parseFloat(document.getElementById("PrinReal").value).toFixed(2);
    				document.getElementById("UnProfitReal").focus();
    			}
			} 
		}
			
}
function UnProfitRealValidation(event){
	if (event.keyCode == 13 || event.which == 13) {
		if(document.getElementById("UnProfitReal").value==""){
			 alert("Unearned Profit Realized Should not be blank !!");
			    document.getElementById("UnProfitReal").focus();
		}else{
			if (isNaN(document.getElementById("UnProfitReal").value)) {
			    alert("Unearned Profit Realized Must be Number !!");
			    document.getElementById("UnProfitReal").focus();
			  }
			else{
				
    				document.getElementById("UnProfitReal").value=parseFloat(document.getElementById("UnProfitReal").value).toFixed(2);
    				document.getElementById("ProfitRentReal").focus();
    			}
			} 
		}
			
}
function ProfitRentRealValidation(event){
	if (event.keyCode == 13 || event.which == 13) {
		if(document.getElementById("ProfitRentReal").value==""){
			 alert("Profit Rent Realized Should not be blank !!");
			    document.getElementById("ProfitRentReal").focus();
		}else{
			if (isNaN(document.getElementById("ProfitRentReal").value)) {
			    alert("Profit Rent Realized Must be Number !!");
			    document.getElementById("ProfitRentReal").focus();
			  }
			else{
				
    				document.getElementById("ProfitRentReal").value=parseFloat(document.getElementById("ProfitRentReal").value).toFixed(2);
    				document.getElementById("AddRentReal").focus();
    			}
			} 
		}
			
}
function AddRentRealValidation(event){
	if (event.keyCode == 13 || event.which == 13) {
		if(document.getElementById("AddRentReal").value==""){
			 alert("Additional Rent Realized Should not be blank !!");
			    document.getElementById("AddRentReal").focus();
		}else{
			if (isNaN(document.getElementById("AddRentReal").value)) {
			    alert("Additional Rent Realized Must be Number !!");
			    document.getElementById("AddRentReal").focus();
			  }
			else{
				
    				document.getElementById("AddRentReal").value=parseFloat(document.getElementById("AddRentReal").value).toFixed(2);
    				document.getElementById("UnProfitCharged").focus();
    			}
			} 
		}
			
}
function UnProfitChargedValidation(event){
	if (event.keyCode == 13 || event.which == 13) {
		if(document.getElementById("UnProfitCharged").value==""){
			 alert("Unearned Profit Charged Should not be blank !!");
			    document.getElementById("UnProfitCharged").focus();
		}else{
			if (isNaN(document.getElementById("UnProfitCharged").value)) {
			    alert("Unearned Profit Chargerd Must be Number !!");
			    document.getElementById("UnProfitCharged").focus();
			  }
			else{
				
    				document.getElementById("UnProfitCharged").value=parseFloat(document.getElementById("UnProfitCharged").value).toFixed(2);
    				document.getElementById("RentEarned").focus();
    			}
			} 
		}
			
}
function RentEarnedValidation(event){
	if (event.keyCode == 13 || event.which == 13) {
		if(document.getElementById("RentEarned").value==""){
			 alert("Rent Earned Should not be blank !!");
			    document.getElementById("RentEarned").focus();
		}else{
			if (isNaN(document.getElementById("RentEarned").value)) {
			    alert("Rent Earned Must be Number !!");
			    document.getElementById("RentEarned").focus();
			  }
			else{
				
    				document.getElementById("RentEarned").value=parseFloat(document.getElementById("RentEarned").value).toFixed(2);
    				document.getElementById("AddRentCharged").focus();
    			}
			} 
		}
			
}
function AddRentChargedValidation(event){
	if (event.keyCode == 13 || event.which == 13) {
		if(document.getElementById("AddRentCharged").value==""){
			 alert("Additional Rent Charged Should not be blank !!");
			    document.getElementById("AddRentCharged").focus();
		}else{
			if (isNaN(document.getElementById("AddRentCharged").value)) {
			    alert("Additional Rent Charged Must be Number !!");
			    document.getElementById("AddRentCharged").focus();
			  }
			else{
				
    				document.getElementById("AddRentCharged").value=parseFloat(document.getElementById("AddRentCharged").value).toFixed(2);
    				document.getElementById("submit").focus();
    			}
			} 
		}
			
}

function MonzilClosingBalance(event)
{	
	 var c = confirm("Are you sure ?");
	  if (c == true) {		
				 var branchName= "<%= session.getAttribute("BRN_NAME")%>";
				 var User_Id="<%=session.getAttribute("User_Id")%>";	
				 /*  if(document.getElementById("FinYear").value != "" && isNaN(document.getElementById("FinYear").value)){
						alert("Serial No Should be number !!");
						 document.getElementById("FinYear").focus();
				} */
				
			if (document.getElementById("PrinBalance").value==""||
					document.getElementById("UnProfitBalance").value==""||
					document.getElementById("RentBalance").value==""||
					document.getElementById("AddRentBalance").value==""||
					document.getElementById("Principal").value==""||
					document.getElementById("UnProfit").value==""||
					document.getElementById("ProfitRent").value==""||
					document.getElementById("AddRent").value==""||
					document.getElementById("PrinReal").value==""||
					document.getElementById("UnProfitReal").value==""||
					document.getElementById("ProfitRentReal").value==""||
					document.getElementById("AddRentReal").value==""||
					document.getElementById("UnProfitCharged").value==""||
					document.getElementById("RentEarned").value==""||
					document.getElementById("AddRentCharged").value=="") {
				
				if(document.getElementById("PrinBalance").value==""){
					 alert("PrinBalance Should not be Blank !!");
					 document.getElementById("PrinBalance").focus();
				}
				else if(document.getElementById("UnProfitBalance").value==""){
					 alert("Unearned Profit Balance Should not be Blank !!");
					 document.getElementById("UnProfitBalance").focus();
				} 
				else if(document.getElementById("RentBalance").value==""){
					 alert("Rent Balance Should not be Blank !!");
					 document.getElementById("RentBalance").focus();
				}
				else if(document.getElementById("AddRentBalance").value==""){
					 alert("Add. Rent Balance No Should not be Blank !!");
					 document.getElementById("AddRentBalance").focus();
				}
				else if(document.getElementById("Principal").value==""){
					 alert("Principal Balance No Should not be Blank !!");
					 document.getElementById("Principal").focus();
				}
				else if(document.getElementById("UnProfit").value==""){
					 alert("Unearned Profit Should not be Blank !!");
					 document.getElementById("UnProfit").focus();
				}
				else if(document.getElementById("ProfitRent").value==""){
					 alert("Profit Rent Balance Should not be Blank !!");
					 document.getElementById("ProfitRent").focus();
				} 
				else if(document.getElementById("AddRent").value==""){
					 alert("Add. Rent Should not be Blank !!");
					 document.getElementById("AddRent").focus();
				}
				else if(document.getElementById("PrinReal").value==""){
					 alert("Principal Realized Should not be Blank !!");
					 document.getElementById("PrinReal").focus();
				}
				else if(document.getElementById("UnProfitReal").value==""){
					 alert("Unearned Profit Realized Should not be Blank !!");
					 document.getElementById("UnProfitReal").focus();
				}
				else if(document.getElementById("ProfitRentReal").value==""){
					 alert("Profit Rent Realized Should not be Blank !!");
					 document.getElementById("ProfitRentReal").focus();
				} 
				else if(document.getElementById("AddRentReal").value==""){
					 alert("Add. Rent Realized Should not be Blank !!");
					 document.getElementById("AddRentReal").focus();
				}
				else if(document.getElementById("UnProfitCharged").value==""){
					 alert("Unearned Profit Charged Should not be Blank !!");
					 document.getElementById("UnProfitCharged").focus();
				}
				else if(document.getElementById("RentEarned").value==""){
					 alert("Rent Earned Should not be Blank !!");
					 document.getElementById("RentEarned").focus();
				}
				else if(document.getElementById("AddRentCharged").value==""){
					 alert("Add. Rent Charged Should not be Blank !!");
					 document.getElementById("AddRentCharged").focus();
				}
				
				
			}
			else if (isNaN(document.getElementById("PrinBalance").value)) {
					    alert("Principal Balance Must be Number !!");
					    document.getElementById("PrinBalance").focus();
					  }
			else if (isNaN(document.getElementById("UnProfitBalance").value)) {
					    alert("Unearned Profit Balance Must be Number !!");
					    document.getElementById("UnProfitBalance").focus();
					  }
			else if (isNaN(document.getElementById("RentBalance").value)) {
					    alert("Rent Balance Must be Number !!");
					    document.getElementById("RentBalance").focus();
					  }
			else if (isNaN(document.getElementById("AddRentBalance").value)) {
					    alert("Additional Rent Balance Must be Number !!");
					    document.getElementById("AddRentBalance").focus();
					  }
			else if (isNaN(document.getElementById("Principal").value)) {
					    alert("Principal Balance Must be Number !!");
					    document.getElementById("Principal").focus();
					  }
			else if (isNaN(document.getElementById("UnProfit").value)) {
					    alert("Unearned Profit Balance Must be Number !!");
					    document.getElementById("UnProfit").focus();
					  }
			else if (isNaN(document.getElementById("ProfitRent").value)) {
					    alert("Profit Rent Must be Number !!");
					    document.getElementById("ProfitRent").focus();
					  }
			else if (isNaN(document.getElementById("AddRent").value)) {
					    alert("Additional Rent Must be Number !!");
					    document.getElementById("AddRent").focus();
					  }
			else if (isNaN(document.getElementById("PrinReal").value)) {
					    alert("Principal Realized Must be Number !!");
					    document.getElementById("PrinReal").focus();
					  }
			else if (isNaN(document.getElementById("UnProfitReal").value)) {
					    alert("Unearned Profit Realized Must be Number !!");
					    document.getElementById("UnProfitReal").focus();
					  }
			else if (isNaN(document.getElementById("ProfitRentReal").value)) {
					    alert("Profit Rent Realized Must be Number !!");
					    document.getElementById("ProfitRentReal").focus();
					  }
			else if (isNaN(document.getElementById("AddRentReal").value)) {
					    alert("Additional Rent Realized Must be Number !!");
					    document.getElementById("AddRentReal").focus();
					  }
			else if (isNaN(document.getElementById("RentEarned").value)) {
					    alert("Rent Earned Must be Number !!");
					    document.getElementById("RentEarned").focus();
					  }
			else if (isNaN(document.getElementById("AddRentCharged").value)) {
					    alert("Additional Rent Charged Must be Number !!");
					    document.getElementById("AddRentCharged").focus();
					  }	
			
				
			else
				{
				document.getElementById("PrinBalance").value=parseFloat(document.getElementById("PrinBalance").value).toFixed(2);
				document.getElementById("UnProfitBalance").value=parseFloat(document.getElementById("UnProfitBalance").value).toFixed(2);
				document.getElementById("RentBalance").value=parseFloat(document.getElementById("RentBalance").value).toFixed(2);
				document.getElementById("AddRentBalance").value=parseFloat(document.getElementById("AddRentBalance").value).toFixed(2);
				document.getElementById("Principal").value=parseFloat(document.getElementById("Principal").value).toFixed(2);
				document.getElementById("UnProfit").value=parseFloat(document.getElementById("UnProfit").value).toFixed(2);
				document.getElementById("ProfitRent").value=parseFloat(document.getElementById("ProfitRent").value).toFixed(2);
				document.getElementById("AddRent").value=parseFloat(document.getElementById("AddRent").value).toFixed(2);
				document.getElementById("PrinReal").value=parseFloat(document.getElementById("PrinReal").value).toFixed(2);
				document.getElementById("UnProfitReal").value=parseFloat(document.getElementById("UnProfitReal").value).toFixed(2);
				document.getElementById("ProfitRentReal").value=parseFloat(document.getElementById("ProfitRentReal").value).toFixed(2);
				document.getElementById("AddRentReal").value=parseFloat(document.getElementById("AddRentReal").value).toFixed(2);
				document.getElementById("UnProfitCharged").value=parseFloat(document.getElementById("UnProfitCharged").value).toFixed(2);
				document.getElementById("RentEarned").value=parseFloat(document.getElementById("RentEarned").value).toFixed(2);
				document.getElementById("AddRentCharged").value=parseFloat(document.getElementById("AddRentCharged").value).toFixed(2);

				clear();
				
				SetValue("OfficeCode", document.getElementById("OfficeCode").value,"N");
				SetValue("LoanCode", document.getElementById("LoanCode").value,"N");
				SetValue("FinYear", document.getElementById("FinYear").value,"N");
				
				SetValue("PrinBalance", document.getElementById("PrinBalance").value,"N");
				SetValue("UnProfitBalance", document.getElementById("UnProfitBalance").value,"N");
				SetValue("RentBalance", document.getElementById("RentBalance").value,"N");
				SetValue("AddRentBalance", document.getElementById("AddRentBalance").value,"N");
				
				SetValue("Principal", document.getElementById("Principal").value,"N");
				SetValue("UnProfit", document.getElementById("UnProfit").value,"N");
				SetValue("ProfitRent", document.getElementById("ProfitRent").value,"N");
				SetValue("AddRent", document.getElementById("AddRent").value,"N");
				
				SetValue("PrinReal", document.getElementById("PrinReal").value,"N");
				SetValue("UnProfitReal", document.getElementById("UnProfitReal").value,"N");
				SetValue("ProfitRentReal", document.getElementById("ProfitRentReal").value,"N");
				SetValue("AddRentReal", document.getElementById("AddRentReal").value,"N");
				
				SetValue("UnProfitCharged", document.getElementById("UnProfitCharged").value,"N");
				SetValue("RentEarned", document.getElementById("RentEarned").value,"N");
				SetValue("AddRentCharged", document.getElementById("AddRentCharged").value,"N");
				
				SetValue("User_Id", User_Id,"N");
				
				SetValue("Class","LmsEntryValidation","N");
				SetValue("Method","MonzilClosingBalance","L");
				xmlFinal();       	
	        	$.ajax({
	  			  method: "POST",
	  			  url: "TransactionServlet",
	  			  data: { DataString: DataMap }
	  			})
	  			  .done(function( responseMessage ) {
	  			    var obj = JSON.parse(responseMessage);
	  			  if (obj.ERROR_MSG != "") {
						alert(obj.ERROR_MSG);
						
					} else {
						alert(obj.SUCCESS);
						clear();
						initValues();						
					}		
	  		    });	
			}						
	  }					
}


</script>
</head>
<body onload="initValues()">
		<center>
		<h2 style="color:#006600;"> Monzil Closing Balance </h2>
		
		<div class="container">
		<fieldset>	
		   <legend>Borrower Loan Case</legend> 
		   
		     <div class="row">
					<div class="col-15">
						<label for="OfficeCode">Office Code</label>
					</div>
					<div class="col-20">
						<input type="text" id="OfficeCode" name="OfficeCode" readonly>
					</div>	
					<div class="colr-15">
						<label for="BorrowerName">Borrower Name</label>
					</div>
					<div class="colr-20">
						<input type="text" id="BorrowerName" name="BorrowerName" readonly style="width: 280px;" >
					</div>																													
				 </div>
 
		      
		       <div class="row">
						<div class="col-15">
						<label for="LoanCode">Loan Code[13 digit]</label>
					</div>
					<div class="col-20">
						<input type="text" id="LoanCode" name="LoanCode" onkeypress="LoanCodeValidation(event)">
					</div>
					<div class="colr-15">
						<label for="FinYear">Fin Year </label>
					</div>
					<div class="colr-new">
						<input type="text" id="FinYear" placeholder="ex:2021-2022" name="FinYear" onkeypress="FinYearValidation(event)">
					</div>
						
					 <div class="colr-15" style="width: 200px;">
						 <label> NB:Please Enter after FinYear!!!</label> 
					</div>		
				 </div>	
				</fieldset>
				<fieldset>
				<legend>Balance</legend>
				 <div class="row">
				<div class="col-15">
					<label for="PrinBalance"> Principal Balance </label>
				</div>
				<div class="col-20">
				<input type="text" id="PrinBalance" name="PrinBalance" onkeypress="PrinBalanceValidation(event)">
				</div>
				<div class="colr-15">
					<label for="UnProfitBalance">Unearned Profit Balance </label>
				</div>
				<div class="colr-20">
						<input type="text" id="UnProfitBalance" name="UnProfitBalance" onkeypress="UnProfitBalanceValidation(event)">
					
				</div>
					
				</div>	
				<div class="row">
				<div class="col-15">
					<label for="RentBalance"> Rent Balance </label>
				</div>
				<div class="col-20">
				<input type="text" id="RentBalance" name="RentBalance" onkeypress="RentBalanceValidation(event)">
				</div>
				<div class="colr-15">
					<label for="AddRentBalance">Add. Rent Balance </label></div>
					<div class="colr-20">
						<input type="text" id="AddRentBalance" name="AddRentBalance" onkeypress="AddRentBalanceValidation(event)">
					
				</div>
					
				</div>	
				</fieldset>
				<fieldset>
				<legend>Advance/Default</legend>
				<div class="row">
				<div class="col-15">
					<label for="Principal"> Principal </label>
				</div>
				<div class="col-20">
				<input type="text" id="Principal" name="Principal" onkeypress="PrincipalValidation(event)">
				</div>
				<div class="colr-15">
					<label for="UnProfit">Unearned Profit</label></div>
					<div class="colr-20">
						<input type="text" id="UnProfit" name="UnProfit" onkeypress="UnProfitValidation(event)">
					
				</div>
					
				</div>	
				<div class="row">
				<div class="col-15">
					<label for="ProfitRent"> Profit Rent </label>
				</div>
				<div class="col-20">
				<input type="text" id="ProfitRent" name="ProfitRent" onkeypress="ProfitRentValidation(event)">
				</div>
				<div class="colr-15">
					<label for="AddRent">Additional Rent </label></div>
					<div class="colr-20">
						<input type="text" id="AddRent" name="AddRent" onkeypress="AddRentValidation(event)">
					
				</div>
					
				</div>	
				</fieldset>
				<fieldset>
				<legend> Realization </legend>
				<div class="row">
				<div class="col-15">
					<label for="PrinReal"> Principal </label>
				</div>
				<div class="col-20">
				<input type="text" id="PrinReal" name="PrinReal" onkeypress="PrinRealValidation(event)">
				</div>
				<div class="colr-15">
					<label for="UnProfitReal">Unearned Profit Realized </label></div>
					<div class="colr-20">
						<input type="text" id="UnProfitReal" name="UnProfitReal" onkeypress="UnProfitRealValidation(event)">
					
				</div>
					
				</div>	
				<div class="row">
				<div class="col-15">
					<label for="ProfitRentReal"> Profit Rent Realized </label>
				</div>
				<div class="col-20">
				<input type="text" id="ProfitRentReal" name="ProfitRentReal" onkeypress="ProfitRentRealValidation(event)">
				</div>
				<div class="colr-15">
					<label for="AddRentReal">Add. Rent Realized </label></div>
				<div class = "colr-20">
					<input type="text" id="AddRentReal" name="AddRentReal" onkeypress="AddRentRealValidation(event)">
					
				</div>
					
				</div>	
				</fieldset>
				<fieldset>
				<legend> Rent Charged </legend>
				<div class="row">
				<div class="col-15">
					<label for="UnProfitCharged"> Unearned Profit Charged </label>
				</div>
				<div class="col-20">
				<input type="text" id="UnProfitCharged" name="UnProfitCharged" onkeypress="UnProfitChargedValidation(event)">
				</div>
				<div class="colr-15">
					<label for="RentEarned">Rent Earned </label></div>
					<div class="colr-20">
						<input type="text" id="RentEarned" name="RentEarned" onkeypress="RentEarnedValidation(event)">
					
				</div>
					
				</div>	
				<div class="row">
				<div class="col-15">
					<label for="AddRentCharged"> Add Rent Charged </label>
				</div>
				<div class="col-20">
				<input type="text" id="AddRentCharged" name="AddRentCharged" onkeypress="AddRentChargedValidation(event)">
				</div>
				</div>
				</fieldset>										
			
			
			
				<div class="col-75"></div>
			<div class="row">
				<input type="submit" id="submit" class="button" value="submit" onclick="MonzilClosingBalance(event)" >
			</div>
					
		</div>													
		 	
	</center>
</body>
</html>