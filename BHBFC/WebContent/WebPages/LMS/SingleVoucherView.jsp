<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
<!DOCTYPE html PUBLIC "-//W3C//DTD HTML 4.01 Transitional//EN" "http://www.w3.org/TR/html4/loose.dtd">
<html>
<head>
<meta http-equiv="Content-Type" content="text/html; charset=ISO-8859-1">
<title>Voucher Entry form</title>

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

.Authorize {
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
	background-color: #85adad;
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
  border: 1px solid #d4d4d4;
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

.button {
 display: inline-block;
  padding: 10px 16px;
  font-size: 16px;
  cursor: pointer;
  text-align: center;
  text-decoration: none;
  outline: none;
  color: #fff;
  background-color: #4CAF50;
  border: none;
  border-radius: 15px;
  box-shadow: 0 6px #999;
}

.button1 {
  background-color: white; 
  color: black; 
  border: 2px solid #4CAF50;
}

.button1:hover {
  background-color: #4CAF50;
  color: white;
}

.button2 {
  background-color: white; 
  color: black; 
  border: 2px solid #008CBA;
}

.button2:hover {
  background-color: #008CBA;
  color: white;
}

.button3 {
  background-color: white; 
  color: black; 
  border: 2px solid #f44336;
}

.button3:hover {
  background-color: #f44336;
  color: white;
}

.button4 {
  background-color: white;
  color: black;
  border: 2px solid #e7e7e7;
}

.button4:hover {background-color: #e7e7e7;}

.button5 {
  background-color: white;
  color: black;
  border: 2px solid #555555;
}

.button5:hover {
  background-color: #555555;
  color: white;
}

</style> 

<script type="text/javascript">
var DataMap="";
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
function IsValidDate(myDate) {
	    var filter = /^([012]?\d|3[01])-([Jj][Aa][Nn]|[Ff][Ee][bB]|[Mm][Aa][Rr]|[Aa][Pp][Rr]|[Mm][Aa][Yy]|[Jj][Uu][Nn]|[Jj][u]l|[aA][Uu][gG]|[Ss][eE][pP]|[oO][Cc]|[Nn][oO][Vv]|[Dd][Ee][Cc])-(19|20)\d\d$/
	    return filter.test(myDate);
	}
function IsValidInteger(myNum) {
    var filter = /^[0-9]$/;
    return filter.test(myNum);
}

function refreshParent() {
    window.opener.location.reload();
    window.close();
}

var availableTags=[];

$( function() {	 
	  $( "#LoanCode" ).autocomplete({
	    source:availableTags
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
function fetchGLData(){
	var branchCode ="<%= session.getAttribute("BranchCode")%>";
    clear();	
	SetValue("loggedBranch", branchCode,"N");
	SetValue("Class", "LmsEntryValidation","N");
	SetValue("Method", "FetchGLDataVoucher","L");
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
				var gl_srting=obj.GL_LIST;	
				var select1 = document.getElementById("glcode");                  
				 var item_glList = gl_srting.split('#');
				 for(var i = 0; i < item_glList.length; i++) {
					// item_glList[i] = item_glList[i].replace("/^\s*/", "").replace("/^\s*/", "");							 
					    var item_glValue = item_glList[i].split(':');
					    var option1 = document.createElement("option");
					    option1.value=item_glValue[0] ;
					    option1.text=item_glValue[1];	
					    select1.add(option1, null);				   				   
				 }
			}
	});		  
			
}

function initValues(){
	var dt = new Date();
	var user = "<%= session.getAttribute("User_Id")%>";
	var usr_brn = "<%= session.getAttribute("BranchCode")%>";		
	fetchGLData();
	LoadData();
}

function LoadData(){
	var UserID= "<%=session.getAttribute("User_Id")%>";
	var branch_code = "<%= session.getAttribute("BranchCode")%>";	
	var acc = window.opener.acc;
	var borrower_name = window.opener.borrower_name;
	var disburse_no = window.opener.disburse_no;
	document.getElementById("OfficeCode").value=branch_code;
	document.getElementById("BorrowerName").value=window.opener.borrower_name;
	document.getElementById("VouchNo").value=window.opener.VoucherNo;
	document.getElementById("VoucherDate").value=window.opener.VoucherDate;
	document.getElementById("LoanCode").value=window.opener.LoanAC;
	
		clear();				
		SetValue("OfficeCode", branch_code,"N");
		SetValue("LoanCode",document.getElementById("LoanCode").value,"N");
		SetValue("VouchNo",document.getElementById("VouchNo").value,"N");
		SetValue("VoucherDate",document.getElementById("VoucherDate").value,"N");
		SetValue("Class","LmsEntryValidation","N");
		SetValue("Method","FetchSingleVoucher","L");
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
				
				  document.getElementById("PrDebit").value=obj.PRN_DEBIT;
				  document.getElementById("PrCredit").value=obj.PRN_CREDIT;
				  document.getElementById("IntDebit").value=obj.RENT_DEBIT;
				  document.getElementById("IntCredit").value=obj.RENT_CREDIT;
				  document.getElementById("IncomeDebit").value=obj.INC_DEBIT;
				  document.getElementById("IncomeCredit").value=obj.INC_CREDIT;				  
				  document.getElementById("UnearnedDebit").value=obj.UNEARNEDRENT_DEBIT;
				  document.getElementById("UnearnedCredit").value=obj.UNEARNEDRENT_CREDIT;
				  document.getElementById("AdditioanlDebit").value=obj.ADDITIONALRENT_DEBIT;
				  document.getElementById("AdditioanlCredit").value=obj.ADDITIONALRENT_CREDIT;	
				  document.getElementById("Purpose").value=obj.PURPOSE;
			      document.getElementById("Remarks").value=obj.REMARKS;
			      document.getElementById("glcode").value=obj.GLHEAD;	
				  document.getElementById("PrDebit").focus();		
				
				
			}		
	 });	 			
}



function LoanCodeValidation(event){
	if (event.keyCode == 13 || event.which == 13) {
	clear();
	var string=document.getElementById("LoanCode").value;
	document.getElementById("LoanCode").value=string.padStart(13, '0');
	SetValue("OfficeCode", document.getElementById("OfficeCode").value,"N");
	SetValue("LoanCode", document.getElementById("LoanCode").value,"N");
	SetValue("Class", "LmsEntryValidation","N");
	SetValue("Method", "FetchBorrowerName","L");	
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
				document.getElementById("LoanCode").focus();	
			} else {
				if (obj.NAME1!=null) {
						    document.getElementById("BorrowerName").value=obj.NAME1;								    
							document.getElementById("VoucherDate").focus();
					  }						
				else{
					    alert("Invalid account number");
						document.getElementById("LoanCode").focus();	
				}
				
			}		
	  });												
}
}

function VoucherDateValidation(event){
	if (event.keyCode == 13 || event.which == 13) {	
		if(document.getElementById("VoucherDate").value==""){
			 alert("Voucher Date Should not be Blank !!");
			 document.getElementById("VoucherDate").focus();
		} 
		/* else if(!IsValidDate(document.getElementById("VoucherDate").value)){
			alert("Invalid Date Format !!");
			 document.getElementById("VoucherDate").focus();
		} */
		else
		{SetValue("PayDate", document.getElementById("VoucherDate").value,"N");	
		SetValue("Class","LmsEntryValidation","N");
		SetValue("Method","PaymentDateValidation","L");
		xmlFinal();       	
	 	$.ajax({
			  method: "POST",
			  url: "TransactionServlet",
			  data: { DataString: DataMap }
			})
			  .done(function( responseMessage ) {
			    var obj = JSON.parse(responseMessage);
			  if (obj.ERROR_MSG != "") {
					return false;
				} else {
					return true;
				}		
		 });
	 	document.getElementById("VouchNo").focus();}	
	}
	
}

function VouchNoValidation(event){
	if (event.keyCode == 13 || event.which == 13) {	
		if(document.getElementById("VouchNo").value==""){
			 alert("Voucher No. Should not be Blank !!");
			 document.getElementById("VouchNo").focus();
		} 
		else
		{
			var string=document.getElementById("LoanCode").value;
			document.getElementById("LoanCode").value=string.padStart(13, '0');
			clear();	
			
			SetValue("OfficeCode", document.getElementById("OfficeCode").value,"N");
			SetValue("LoanCode", document.getElementById("LoanCode").value,"N");
			
			SetValue("VouchNo", document.getElementById("VouchNo").value,"N");
			SetValue("VoucherDate", document.getElementById("VoucherDate").value,"N");
			SetValue("Class", "LmsEntryValidation","N");
			SetValue("Method", "FetchVoucherData","L");	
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
						var r = confirm("Do you want to Insert new voucher for this account?");
						  if (r == true) {
							  
						document.getElementById("PrDebit").focus();}
						  else{
							  initValues();
						  }
					} else {
						if (obj.VOUCH_NO!=null) { 
							var r = confirm("Voucher Entry exists for this account!!! \nDo you want to update?");
							  if (r == true) {
								  
						
								  document.getElementById("PrDebit").value=obj.PRN_DEBIT;
								  document.getElementById("PrCredit").value=obj.PRN_CREDIT;
								  document.getElementById("IntDebit").value=obj.INT_DEBIT;
								  document.getElementById("IntCredit").value=obj.INT_CREDIT;
								  document.getElementById("IncomeDebit").value=obj.INC_DEBIT;
								  document.getElementById("IncomeCredit").value=obj.INC_CREDIT;
								  
								  document.getElementById("UnearnedDebit").value=obj.UNEARNED_RENT_DEBIT;
								  document.getElementById("UnearnedCredit").value=obj.UNEARNED_RENT_CREDIT;
								  document.getElementById("AdditioanlDebit").value=obj.ADDITIOAL_RENT_DEBIT;
								  document.getElementById("AdditioanlCredit").value=obj.ADDITIOAL_RENT_CREDIT;
								  
								  document.getElementById("Purpose").value=obj.PURPOSE;
							      document.getElementById("Remarks").value=obj.REMARKS;
								  document.getElementById("PrDebit").focus();													   
							  }  
							  else
								  {
								  document.getElementById("VouchNo").focus();
								  }
						
						}else{
							document.getElementById("PrDebit").focus();	
						} 
						
					}		
			  });
			}
	}
}

function PrDebitValidation(event){
	if (event.keyCode == 13 || event.which == 13) {
		if(document.getElementById("PrDebit").value=="" || document.getElementById("PrDebit").value=="N/A"){
			    document.getElementById("PrDebit").value = 0;
		}else if(document.getElementById("PrDebit").value!="" || document.getElementById("PrDebit").value!="N/A"){
			if (isNaN(document.getElementById("PrDebit").value)) {
			    alert("Principal Debit Must be Number !!");
			    document.getElementById("PrDebit").focus();
			  }
			else{
    				document.getElementById("PrDebit").value=parseFloat(document.getElementById("PrDebit").value).toFixed(2);
    				document.getElementById("PrCredit").focus();
    			}
			} 
		}
	}
	

function PrCreditValidation(event){
	if (event.keyCode == 13 || event.which == 13) {
		if(document.getElementById("PrCredit").value=="" || document.getElementById("PrCredit").value=="N/A"){
			    document.getElementById("PrCredit").value = 0;
		}else if(document.getElementById("PrCredit").value!="" || document.getElementById("PrCredit").value!="N/A"){
			if (isNaN(document.getElementById("PrCredit").value)) {
			    alert("Principal Credit Must be Number !!");
			    document.getElementById("PrCredit").focus();
			  }
			else{
    				document.getElementById("PrCredit").value=parseFloat(document.getElementById("PrCredit").value).toFixed(2);
    				document.getElementById("IntDebit").focus();
    			}
			} 
		}
	}
			 

function IntDebitValidation(event){
	if (event.keyCode == 13 || event.which == 13) {
		if(document.getElementById("IntDebit").value=="" || document.getElementById("IntDebit").value=="N/A"){
			    document.getElementById("IntDebit").value = 0;
		}else if(document.getElementById("IntDebit").value!="" || document.getElementById("IntDebit").value!="N/A"){
			if (isNaN(document.getElementById("IntDebit").value)) {
			    alert("Interest Debit Must be Number !!");
			    document.getElementById("IntDebit").focus();
			  }
			else{
    				document.getElementById("IntDebit").value=parseFloat(document.getElementById("IntDebit").value).toFixed(2);
    				document.getElementById("IntCredit").focus();
    			}
			} 
		}
	}
	

function IntCreditValidation(event){
	if (event.keyCode == 13 || event.which == 13) {
		if(document.getElementById("IntCredit").value=="" || document.getElementById("IntCredit").value=="N/A"){
			    document.getElementById("IntCredit").value = 0;
		}else if(document.getElementById("IntCredit").value!="" || document.getElementById("IntCredit").value!="N/A"){
			if (isNaN(document.getElementById("IntCredit").value)) {
			    alert("Interest Credit Must be Number !!");
			    document.getElementById("IntCredit").focus();
			  }
			else{
    				document.getElementById("IntCredit").value=parseFloat(document.getElementById("IntCredit").value).toFixed(2);
    				document.getElementById("IncomeDebit").focus();
    			}
			} 
		}
	}

function IncomeDebitValidation(event){
	if (event.keyCode == 13 || event.which == 13) {
		if(document.getElementById("IncomeDebit").value=="" || document.getElementById("IncomeDebit").value=="N/A"){
			    document.getElementById("IncomeDebit").value = 0;
		}else if(document.getElementById("IncomeDebit").value!="" || document.getElementById("IncomeDebit").value!="N/A"){
			if (isNaN(document.getElementById("IncomeDebit").value)) {
			    alert("Income Debit Must be Number !!");
			    document.getElementById("IncomeDebit").focus();
			  }
			else{
    				document.getElementById("IncomeDebit").value=parseFloat(document.getElementById("IncomeDebit").value).toFixed(2);
    				document.getElementById("IncomeCredit").focus();
    			}
			} 
		}
	}

	

function IncomeCreditValidation(event){
	if (event.keyCode == 13 || event.which == 13) {
		if(document.getElementById("IncomeCredit").value=="" || document.getElementById("IncomeCredit").value=="N/A"){
			    document.getElementById("IncomeCredit").value = 0;
		}else if(document.getElementById("IncomeCredit").value!="" || document.getElementById("IncomeCredit").value!="N/A"){
			if (isNaN(document.getElementById("IncomeCredit").value)) {
			    alert("Income Credit Must be Number !!");
			    document.getElementById("IncomeCredit").focus();
			  }
			else{
    				document.getElementById("IncomeCredit").value=parseFloat(document.getElementById("IncomeCredit").value).toFixed(2);
    				document.getElementById("Purpose").focus();
    			}
			} 
		}
	}



function PurposeValidation(event){
	if(event.keycode == 13 || event.which == 13){
		if(document.getElementById("Purpose").value==""){
			document.getElementById("Purpose").focus();
		}
		else{
			document.getElementById("Remarks").focus();
		}
	}
}
function RemarksValidation(event){
	if(event.keycode == 13 || event.which == 13){
		
			document.getElementById("submit").focus();
		
	}
}
/*$(function() {
	$("#VoucherDate").datepicker({
		dateFormat : 'dd-M-yy'
	});
});*/

function VoucherEntryUpdateData(event){
	 var c = confirm("Are you sure ?");
	  if (c == true) {
		  var office_code = "<%= session.getAttribute("BranchCode")%>";
		  if(document.getElementById("PrDebit").value=="" || document.getElementById("PrDebit").value=="N/A"||
				  document.getElementById("IntDebit").value=="" || document.getElementById("IntDebit").value=="N/A"||
				  document.getElementById("IncomeDebit").value=="" || document.getElementById("IncomeDebit").value=="N/A"||
				  document.getElementById("IncomeCredit").value=="" || document.getElementById("IncomeCredit").value=="N/A"||
				  document.getElementById("IntCredit").value=="" || document.getElementById("IntCredit").value=="N/A"||
				  document.getElementById("PrCredit").value=="" || document.getElementById("PrCredit").value=="N/A"||
				  document.getElementById("AdditioanlDebit").value=="" || document.getElementById("AdditioanlDebit").value=="N/A"||
				  document.getElementById("AdditioanlCredit").value=="" || document.getElementById("AdditioanlCredit").value=="N/A"||
				  document.getElementById("UnearnedDebit").value=="" || document.getElementById("UnearnedDebit").value=="N/A"||
				  document.getElementById("UnearnedCredit").value=="" || document.getElementById("UnearnedCredit").value=="N/A"){
			    			  			  
			  document.getElementById("AdditioanlDebit").value = (document.getElementById("AdditioanlDebit").value === "" ||document.getElementById("AdditioanlDebit").value === "N/A") ? 0 : document.getElementById("AdditioanlDebit").value;
			  document.getElementById("AdditioanlCredit").value = (document.getElementById("AdditioanlCredit").value === "" ||document.getElementById("AdditioanlCredit").value === "N/A") ? 0 : document.getElementById("AdditioanlCredit").value;
			  document.getElementById("UnearnedDebit").value = (document.getElementById("UnearnedDebit").value === "" ||document.getElementById("UnearnedDebit").value === "N/A") ? 0 : document.getElementById("UnearnedDebit").value;
			  document.getElementById("UnearnedCredit").value = (document.getElementById("UnearnedCredit").value === "" ||document.getElementById("UnearnedCredit").value === "N/A") ? 0 : document.getElementById("UnearnedCredit").value;
			  document.getElementById("PrDebit").value = (document.getElementById("PrDebit").value === "" ||document.getElementById("PrDebit").value === "N/A") ? 0 : document.getElementById("PrDebit").value;
			  document.getElementById("IntDebit").value = (document.getElementById("IntDebit").value === "" || document.getElementById("IntDebit").value === "N/A") ? 0 : document.getElementById("IntDebit").value;
			  document.getElementById("IncomeDebit").value = (document.getElementById("IncomeDebit").value === "" || document.getElementById("IncomeDebit").value === "N/A") ? 0 : document.getElementById("IncomeDebit").value;
			  document.getElementById("IncomeCredit").value = (document.getElementById("IncomeCredit").value === "" || document.getElementById("IncomeCredit").value === "N/A") ? 0 : document.getElementById("IncomeCredit").value;
			  document.getElementById("IntCredit").value = (document.getElementById("IntCredit").value === "" || document.getElementById("IntCredit").value === "N/A") ? 0 : document.getElementById("IntCredit").value;
			  document.getElementById("PrCredit").value = (document.getElementById("PrCredit").value === "" || document.getElementById("PrCredit").value === "N/A") ? 0 : document.getElementById("PrCredit").value;
			}
		  if (document.getElementById("VouchNo").value==""||
				  document.getElementById("VoucherDate").value==""||
				  document.getElementById("Purpose").value=="") {
			  if(document.getElementById("VouchNo").value==""||document.getElementById("glcode").value==""){
					 alert("No. of Voucher Should not be Blank !!");
					 document.getElementById("VouchNo").focus();
				} 
			  else if(document.getElementById("VoucherDate").value==""){
					 alert("Voucher date Should not be Blank !!");
					 document.getElementById("VoucherDate").focus();
				}
			  else if(document.getElementById("glcode").value==""){
					alert("GL Head Bank  must be included !!");
					 document.getElementById("glcode").focus();
				}
			  
				else if(document.getElementById("Purpose").value==""){
					 alert("Purpose Should not be Blank !!");
					 document.getElementById("Purpose").focus();
				}
			}
		   /* else if(!IsValidDate(document.getElementById("VoucherDate").value)){
				alert("Invalid Date Format !!");
				 document.getElementById("VoucherDate").focus();
			} */
		   else if (isNaN(document.getElementById("PrDebit").value)) {
			    alert("Principal Debit Must be Number !!");
			    document.getElementById("PrDebit").focus();
			  }
		   else if (isNaN(document.getElementById("PrCredit").value)) {
			    alert("Principal Credit Must be Number !!");
			    document.getElementById("PrCredit").focus();
			  }
		   else if (isNaN(document.getElementById("IntDebit").value)) {
			    alert("Interest Debit Must be Number !!");
			    document.getElementById("IntDebit").focus();
			  }
		   else if (isNaN(document.getElementById("IntCredit").value)) {
			    alert("Interest Credit Must be Number !!");
			    document.getElementById("IntCredit").focus();
			  }
		   else if (isNaN(document.getElementById("IncomeDebit").value)) {
			    alert("Income Debit Must be Number !!");
			    document.getElementById("IncomeDebit").focus();
			  }
		   else if (isNaN(document.getElementById("IncomeCredit").value)) {
			    alert("Income Credit Must be Number !!");
			    document.getElementById("IncomeCredit").focus();
			  }
			else
			{
		    clear();
		    document.getElementById("PrDebit").value=parseFloat(document.getElementById("PrDebit").value).toFixed(2);
			document.getElementById("PrCredit").value=parseFloat(document.getElementById("PrCredit").value).toFixed(2);
			
			document.getElementById("IntDebit").value=parseFloat(document.getElementById("IntDebit").value).toFixed(2);
			document.getElementById("IntCredit").value=parseFloat(document.getElementById("IntCredit").value).toFixed(2);
			
			document.getElementById("IncomeDebit").value=parseFloat(document.getElementById("IncomeDebit").value).toFixed(2);
			document.getElementById("IncomeCredit").value=parseFloat(document.getElementById("IncomeCredit").value).toFixed(2);
			
			document.getElementById("UnearnedDebit").value=parseFloat(document.getElementById("UnearnedDebit").value).toFixed(2);
			document.getElementById("UnearnedCredit").value=parseFloat(document.getElementById("UnearnedCredit").value).toFixed(2);
			
			document.getElementById("AdditioanlDebit").value=parseFloat(document.getElementById("AdditioanlDebit").value).toFixed(2);
			document.getElementById("AdditioanlCredit").value=parseFloat(document.getElementById("AdditioanlCredit").value).toFixed(2);
			
			var User_Id="<%=session.getAttribute("User_Id")%>";
			SetValue("User_Id",User_Id,"N");
			
		    SetValue("OfficeCode",office_code,"N");
			SetValue("LoanCode",document.getElementById("LoanCode").value,"N");
			
			SetValue("VouchNo",document.getElementById("VouchNo").value,"N");
			SetValue("VoucherDate",document.getElementById("VoucherDate").value,"N");
			
			SetValue("PrDebit",document.getElementById("PrDebit").value,"N");
			SetValue("PrCredit",document.getElementById("PrCredit").value,"N");
			
			SetValue("IntDebit",document.getElementById("IntDebit").value,"N");
			SetValue("IntCredit",document.getElementById("IntCredit").value,"N");
			
			SetValue("IncomeDebit",document.getElementById("IncomeDebit").value,"N");
			SetValue("IncomeCredit",document.getElementById("IncomeCredit").value,"N");
			
			SetValue("UnearnedDebit",document.getElementById("UnearnedDebit").value,"N");
			SetValue("UnearnedCredit",document.getElementById("UnearnedCredit").value,"N");
			
			SetValue("AdditioanlDebit",document.getElementById("AdditioanlDebit").value,"N");
			SetValue("AdditioanlCredit",document.getElementById("AdditioanlCredit").value,"N");
			
			
			
			SetValue("Purpose",document.getElementById("Purpose").value,"N");
			SetValue("Remarks",document.getElementById("Remarks").value,"N");
			SetValue("glcode", document.getElementById("glcode").value,"N");
			SetValue("Class","LmsEntryValidation","N");
			SetValue("Method","VoucherUpdate","L");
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
					refresh();
				}		
		    });											
	   }	
	}		
}


function VoucherAuthorize() {
	var c=confirm("Are you sure?");
	if(c==true){			
  		var User_Id="<%=session.getAttribute("User_Id")%>";
  		var branch_code = "<%= session.getAttribute("BranchCode")%>";	
		clear();
		SetValue("BranchCode", branch_code,"N");
		SetValue("User_Id",User_Id,"N");       		
		SetValue("LoanCode",document.getElementById("LoanCode").value,"N");
		SetValue("VouchNo",document.getElementById("VouchNo").value,"N");
		SetValue("VoucherDate",document.getElementById("VoucherDate").value,"N");
		SetValue("Class", "LmsEntryValidation","N");
		SetValue("Method", "AuthorizeVoucher","L");	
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
					window.close();
				}   						
		});  
   }
  }
	


function VoucherDelete() {
	var c=confirm("Are you sure?");
	if(c==true){			
  		var User_Id="<%=session.getAttribute("User_Id")%>";
  		var branch_code = "<%= session.getAttribute("BranchCode")%>";	
		clear();
		SetValue("BranchCode", branch_code,"N");
		SetValue("User_Id",User_Id,"N");       		
		SetValue("LoanCode",document.getElementById("LoanCode").value,"N");
		SetValue("VouchNo",document.getElementById("VouchNo").value,"N");
		SetValue("VoucherDate",document.getElementById("VoucherDate").value,"N");
		SetValue("Class", "LmsEntryValidation","N");
		SetValue("Method", "DeleteVoucher","L");	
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
					window.close();
				}   						
		});  
   }
  }
	




</script>
</head>
<body onload="initValues()">
		<center>
		<h2 style="color:#006600;">View Voucher Data Entry </h2>
		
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
						<input type="text" id="BorrowerName" name="BorrowerName" readonly style="width: 280px;" readonly>
					</div>																													
				 </div>
 
		      
		       <div class="row">
						<div class="col-15">
						<label for="LoanCode">Loan Code[13 digit]</label>
					</div>
					<div class="col-20">
						<input type="text" id="LoanCode" name="LoanCode" onkeypress="LoanCodeValidation(event)" readonly>
					</div>
					 <div class="colr-15">
						<label> NB: Please Enter !!!</label>
					</div>			
				 </div>	
				</fieldset>
				<fieldset>
				<legend>Voucher Details</legend>
				<div class="row">
				<div class="col-15">
						<label for="VoucherDate">Voucher Date </label>
					</div>
					<div class="col-20">
						<input type="text" id="VoucherDate" name="VoucherDate" onkeypress="VoucherDateValidation(event)" readonly>
					</div>	
					<div class="colr-15">
						<label for="VouchNo">Voucher No </label>
					</div>
					<div class="colr-20">
						<input type="text" id="VouchNo" name="VouchNo" onkeypress="VouchNoValidation(event)" readonly>
					</div>	
					<div  class="col-20" style="column-gap: 1px;">
						<label> NB: Please Enter !!!</label>
					</div>																												
				 </div>
				<div class="row">
					<div class="col-15">
						<label for="PrDebit">Principal Debit </label>
					</div>
					<div class="col-20">
						<input type="text" id="PrDebit" name="PrDebit" onkeypress="PrDebitValidation(event)" >
					</div>	
					<div class="colr-15">
						<label for="PrCredit">Principal Credit </label>
					</div>
					<div class="colr-20">
						<input type="text" id="PrCredit" name="PrCredit" onkeypress="PrCreditValidation(event)" >
					</div>																													
				 </div>
				 
				 <div class="row">
					<div class="col-15">
						<label for="IntDebit">Interest/Rent Debit </label>
					</div>
					<div class="col-20">
						<input type="text" id="IntDebit" name="IntDebit" onkeypress="IntDebitValidation(event)" >
					</div>	
					<div class="colr-15">
						<label for="IntCredit">Interest/Rent Credit </label>
					</div>
					<div class="colr-20">
						<input type="text" id="IntCredit" name="IntCredit" onkeypress="IntCreditValidation(event)" >
					</div>																													
				 </div>
				 
				 <div class="row">
					<div class="col-15">
						<label for="IncomeDebit">Income Debit </label>
					</div>
					<div class="col-20">
						<input type="text" id="IncomeDebit" name="IncomeDebit" onkeypress="IncomeDebitValidation(event)" >
					</div>	
					<div class="colr-15">
						<label for="IncomeCredit">Income Credit </label>
					</div>
					<div class="colr-20">
						<input type="text" id="IncomeCredit" name="IncomeCredit" onkeypress="IncomeCreditValidation(event)" >
					</div>																													
				 </div>
				 
				 <fieldset><legend>Applicable only for Manzil</legend>
				  <div class="row">
					<div class="col-15">
						<label for="UnearnedDebit">Un-earned Rent Debit </label>
					</div>
					<div class="col-20">
						<input type="text" id="UnearnedDebit" name="UnearnedDebit" onkeypress="UnearnedDebitValidation(event)" >
					</div>	
					<div class="colr-15">
						<label for="UnearnedCredit">Un-earned Rent Credit </label>
					</div>
					<div class="colr-20">
						<input type="text" id="UnearnedCredit" name="UnearnedCredit" onkeypress="UnearnedCreditValidation(event)" >
					</div>																													
				 </div>
				 
				 
				  <div class="row">
					<div class="col-15">
						<label for="AdditioanlDebit">Additional Rent Debit </label>
					</div>
					<div class="col-20">
						<input type="text" id="AdditioanlDebit" name="AdditioanlDebit" onkeypress="AdditioanlDebitValidation(event)" >
					</div>	
					<div class="colr-15">
						<label for="AdditioanlCredit">Additional Rent Credit </label>
					</div>
					<div class="colr-20">
						<input type="text" id="AdditioanlCredit" name="AdditioanlCredit" onkeypress="AdditioanlCreditValidation(event)" >
					</div>																													
				 </div>
				
				 
				 </fieldset>
				 
				 
				 
				 
				 
				 <div class="row">
				 <div class="col-15">
						<label for="Purpose">Purpose </label>
					</div>
				<div class="col-20">
					<select name="Purpose" id="Purpose" onkeypress="PurposeValidation(event)">
					<option value="V" >V - NORMAL VOUCHER</option>
					  <option value="MV" >MV - MEMO VOUCHER</option>
					  <option value="CV" >CV - Cheque Voucher</option>
					  <option value="LI" >LI - Lump Interest Voucher</option>
					  <option value="L" >L - Law Charge Voucher</option>
					  <option value="A" >A - Advertisement Charge Voucher</option>
					  <option value="R" >R - Refund Voucher</option>
					  <option value="AP" >AP - Advance Payment Voucher</option>
					  <option value="IC" >IC - Incentive credit voucher</option>
					  <option value="F1" >F1 - 'Ka" Rebate Voucher</option>
					  <option value="F2" >F2 - 'Kha' Rebate Voucher</option>
					  <option value="F3" >F3 - 'Ga' Rebate Voucher</option>
					  <option value="F4" >F4 - 'Gha' Rebate Voucher</option>
					  <option value="F5" >F5 - 'Uma' Rebate Voucher</option>
					  <option value="F6" >F6 - Reschedule Rebate Voucher</option>
					  <option value="F8" >F8 - Special Reschedule Rebate Voucher</option>
					</select>
				</div>
					<div class="colr-15">
						<label for="Remarks">Remarks(contra) </label>
					</div>
					<div class="colr-20">
						<input type="text" id="Remarks" name="Remarks" onkeypress="RemarksValidation(event)">
					</div>																														
				 </div>
				 <br>
				  <div class="row">
									  
				  <div class="col-15">
					<label for="glcode">GL Head  </label>
				</div>
				  <div class="col-20">
					<select id="glcode" name="glcode" style="width: 670px;" ></select>
					</div>
			
			</div>
				 
				
			</fieldset>
				<br>
				
			<div class="row">
			
			<div class="col-15"> <p> </p></div>
			
			<div class="col-20">
			<button class="button button2 "  onclick="VoucherEntryUpdateData(event)">Update</button>
			</div>
			
			<div class="col-20">
			
			<button class="button button1 "  onclick="VoucherAuthorize(event)">Authorize</button>
			
			</div>

		   <div class="col-20">
		   <button class="button button3 "  onclick="VoucherDelete(event)">Delete</button>
			</div>		
				
			</div>
					
 	
	</center>
	
	
</body>
</html>