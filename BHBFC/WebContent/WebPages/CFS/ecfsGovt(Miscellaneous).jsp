<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
<%@ page session="true" %>
<!DOCTYPE html PUBLIC "-//W3C//DTD HTML 4.01 Transitional//EN" "http://www.w3.org/TR/html4/loose.dtd">
<html>
<head>
<meta http-equiv="Content-Type" content="text/html; charset=ISO-8859-1">

<link rel="stylesheet" href="//code.jquery.com/ui/1.12.1/themes/base/jquery-ui.css">
<link rel="stylesheet" href="/resources/demos/style.css">
<script src="https://code.jquery.com/jquery-1.12.4.js"></script>
<script src="https://code.jquery.com/ui/1.12.1/jquery-ui.js"></script>

<title>ELoanInstalllment Page</title>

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
</style>
<script type="text/javascript">

var operation="";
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
/* cause google chrome cant assign fetched data in front end form */
var User_Id="<%=session.getAttribute("User_Id")%>"

function IsValidDate(myDate) {
    var filter = /^([012]?\d|3[01])-([Jj][Aa][Nn]|[Ff][Ee][bB]|[Mm][Aa][Rr]|[Aa][Pp][Rr]|[Mm][Aa][Yy]|[Jj][Uu][Nn]|[Jj][u]l|[aA][Uu][gG]|[Ss][eE][pP]|[oO][Cc]|[Nn][oO][Vv]|[Dd][Ee][Cc])-(19|20)\d\d$/
    return filter.test(myDate);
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
	SetValue("Class", "CFSValidation","N");
	SetValue("Method", "GetcfsAccountList","L");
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
	
	document.getElementById("OfficeCode").value = "<%= session.getAttribute("BranchCode")%>";
	fetchLoanData();
	document.getElementById("PrinInst").value="";
	document.getElementById("IntInst").value="";
	document.getElementById("RepayDate").value="";
	document.getElementById("BorrowerName").value="";
	document.getElementById("LoanCode").value = "";
	document.getElementById("G_IntRate").value="";
	document.getElementById("G_IntAmount").value="";
	document.getElementById("GracePeriod").value="";
	document.getElementById("PRLDate").value = "";
	document.getElementById("LoanCode").focus();	
}
function LoanCodeValidation(event){
	if (event.keyCode == 13 || event.which == 13) {
	clear();
	var string=document.getElementById("LoanCode").value;
	document.getElementById("LoanCode").value=string.padStart(13, '0');
	SetValue("OfficeCode", document.getElementById("OfficeCode").value,"N");
	SetValue("LoanCode", document.getElementById("LoanCode").value,"N");
	SetValue("Class", "CFSValidation","N");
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
							document.getElementById("fetchInfo").focus();
					  }						
				else{
					    alert("Invalid account number");
						document.getElementById("LoanCode").focus();	
				}
				
			}		
	  });												
}
}

/*function LoanCodeValidation(event){
	clear();
	if (event.keyCode == 13 || event.which == 13) 
	{
		if(document.getElementById("LoanCode").value.toString().length != 13)
		{
			confirm("Loan Code should be 13 digit");
			document.getElementById("LoanCode").focus();
		}
		else
		{	
			document.getElementById("fetchInfo").focus();
		}
	}
}
*/

function FetchData(){
	
	
	
	if(document.getElementById("LoanCode").value.toString().length != 13)
	{
		confirm("Loan Code should be 13 digit");
		document.getElementById("LoanCode").focus();
	}
	else
	{	
		clear();
		SetValue("Page", "4", "N");
		SetValue("OfficeCode", document.getElementById("OfficeCode").value,"N");
		SetValue("LoanCode", document.getElementById("LoanCode").value,"N");
		SetValue("Class", "CFSValidation","N");
		SetValue("Method", "FetchLoanData","L");	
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
						var c = confirm("Information alredy exists!! Do you Want to Update?");
						if (c == true){
							document.getElementById("BorrowerName").value=obj.NAME1;
							document.getElementById("PrinInst").value=obj.PRIN_INST=== "N/A" ? 0 : obj.PRIN_INST;
							document.getElementById("IntInst").value=obj.INT_INST === "N/A" ? 0 : obj.INT_INST;
							  document.getElementById("RepayDate").value=obj.REPAY_DATE;
								document.getElementById("G_IntRate").value=obj.GOV_INT_RATE_SUB === "N/A" ? 0 : obj.GOV_INT_RATE_SUB;
								document.getElementById("G_IntAmount").value=obj.GOV_INT_AMT_SUB === "N/A" ? 0 : obj.GOV_INT_AMT_SUB;
								document.getElementById("GracePeriod").value=obj.GRACE_PERIOD === "N/A" ? 0 : obj.GRACE_PERIOD;
								document.getElementById("PRLDate").value = obj.PRL_DATE;
								document.getElementById("PrinInst").focus();										   
						  }  
						  else
							  {
							  	  initValues();
							  }
						  }						
					else{
						document.getElementById("RepayDate").value="";
						document.getElementById("BorrowerName").value="";
						document.getElementById("PrinInst").value="";
						document.getElementById("IntInst").value="";
						document.getElementById("G_IntRate").value="";
						document.getElementById("G_IntAmount").value="";
						document.getElementById("GracePeriod").value="";
						document.getElementById("PRLDate").value = "";
						document.getElementById("PrinInst").focus();	
					}
					
				}		
		  });												
	}

}

function RepayDateValidation(event){
	if (event.keyCode == 13 || event.which == 13) {	
		if(document.getElementById("RepayDate").value==""){
			 alert("Repayment Date Should not be Blank !!");
			 document.getElementById("RepayDate").focus();
		}
		/* else if(!IsValidDate(document.getElementById("RepayDate").value)){
			alert("Invalid Date Format !!");
			 document.getElementById("RepayDate").focus();
		} */
		else
		{document.getElementById("G_IntRate").focus();}
	}
}

function G_IntRateValidation(event){
	if(event.keycode == 13 || event.which == 13) {
		if(document.getElementById("G_IntRate")==""){
			document.getElementById("G_IntRate").focus();
		}else{
			document.getElementById("G_IntAmount").focus();
		}
	}
}


function GracePeriodValidation(event){
	if (event.keyCode == 13 || event.which == 13) {
		if(document.getElementById("GracePeriod").value==""){
		document.getElementById("GracePeriod").focus();}
		else
			document.getElementById("PRLDate").focus();
	}
}
function PPRLDateValidation(event){
	if (event.keyCode == 13 || event.which == 13) {	
		if(document.getElementById("PRLDate").value==""){
			 alert("PRL Date Should not be Blank !!");
			 document.getElementById("PRLDate").focus();
		}
		/* else if(!IsValidDate(document.getElementById("PRLDate").value)){
			alert("Invalid Date Format !!");
			 document.getElementById("PRLDate").focus();
		} */
		else
		{document.getElementById("submit").focus();}
	}
}

function G_IntAmountValidation(event){
	if (event.keyCode == 13 || event.which == 13) {
		if(document.getElementById("G_IntAmount").value==""){
			 alert("Interest Amount Should not be blank !!");
			    document.getElementById("G_IntAmount").focus();
		}else{
			if (isNaN(document.getElementById("G_IntAmount").value)) {
			    alert("Interest Amount Must be Number !!");
			    document.getElementById("G_IntAmount").focus();
			  }
			else{
				if(parseFloat(document.getElementById("G_IntAmount").value)<=0.00){
    				alert("Interest Amount Should be Greater then Zero");
    				document.getElementById("G_IntAmount").focus();
    			}
    			else
    				{
    				document.getElementById("G_IntAmount").value=parseFloat(document.getElementById("G_IntAmount").value).toFixed(2);
    				document.getElementById("GracePeriod").focus();
    			}
			} 
		}
	}
			
}

function PrinInstValidation(event){
	if (event.keyCode == 13 || event.which == 13) {
		if(document.getElementById("PrinInst").value==""){
			 alert("Principal Installment Amount Should not be blank !!");
			    document.getElementById("PrinInst").focus();
		}else{
			if (isNaN(document.getElementById("PrinInst").value)) {
			    alert("Principal Installment Must be Number !!");
			    document.getElementById("PrinInst").focus();
			  }
			else{
				if(parseFloat(document.getElementById("PrinInst").value)<=0.00){
    				alert("Principal Installment Should be Greater then Zero");
    				document.getElementById("PrinInst").focus();
    			}
    			else
    				{
    				document.getElementById("PrinInst").value=parseFloat(document.getElementById("PrinInst").value).toFixed(2);
    				document.getElementById("IntInst").focus();
    			}
			} 
		}
	}
			
}

function IntInstValidation(event){
	if (event.keyCode == 13 || event.which == 13) {
		if(document.getElementById("IntInst").value==""){
			 alert("Interest Installment Should not be blank !!");
			    document.getElementById("IntInst").focus();
		}else{
			if (isNaN(document.getElementById("IntInst").value)) {
			    alert("Interest Installment Must be Number !!");
			    document.getElementById("IntInst").focus();
			  }
			else{
				if(parseFloat(document.getElementById("IntInst").value)<=0.00){
    				alert("Interest Installment Should be Greater then Zero");
    				document.getElementById("IntInst").focus();
    			}
    			else
    				{
    				document.getElementById("IntInst").value=parseFloat(document.getElementById("IntInst").value).toFixed(2);
    				document.getElementById("RepayDate").focus();
    			}
			} 
		}
	}
			
}
function InsertUpdateData(event)
{	
	 var c = confirm("Are you sure ?");
	  if (c == true) {		
				 var branchName= "<%= session.getAttribute("BRN_NAME")%>";
				 var User_Id="<%=session.getAttribute("User_Id")%>";	
				
			if (document.getElementById("G_IntRate").value==""||
					document.getElementById("RepayDate").value==""||
					document.getElementById("PrinInst").value==""||
					document.getElementById("IntInst").value=="") {
				
				if(document.getElementById("PrinInst").value==""){
					 alert("Principal Installment Should not be Blank !!");
					 document.getElementById("PrinInst").focus();
				}
				else if(document.getElementById("IntInst").value==""){
					 alert("Interest Installment Should not be Blank !!");
					 document.getElementById("IntInst").focus();
				}
				else if(document.getElementById("G_IntRate").value==""){
					 alert("Govt Interest Rate Should not be Blank !!");
					 document.getElementById("G_IntRate").focus();
				}				
				else if(document.getElementById("RepayDate").value==""){
					 alert("Repayment Date Should not be Blank !!");
					 document.getElementById("RepayDate").focus();
				} 
			}
			else if (isNaN(document.getElementById("PrinInst").value)) {
			    alert("Principal Installment Must be Number !!");
			    document.getElementById("PrinInst").focus();
			  }
			else if(parseFloat(document.getElementById("PrinInst").value)<=0.00){
				alert("Principal Installment Should be Greater then Zero");
				document.getElementById("PrinInst").focus();
			}
			else if (isNaN(document.getElementById("IntInst").value)) {
			    alert("Interest Installment Must be Number !!");
			    document.getElementById("IntInst").focus();
			  }
			else if(parseFloat(document.getElementById("IntInst").value)<=0.00){
				alert("Interest Installment Should be Greater then Zero");
				document.getElementById("IntInst").focus();
			}			
			else if (isNaN(document.getElementById("G_IntAmount").value)) {
			    alert("Interest Amount Must be Number !!");
			    document.getElementById("G_IntAmount").focus();
			  }			
			else if (isNaN(document.getElementById("G_IntRate").value)) {
			    alert("Interest Rate Must be Number !!");
			    document.getElementById("G_IntRate").focus();
			  }
			else if(parseFloat(document.getElementById("G_IntRate").value)<=0.00){
				alert("Interest Rate Should be Greater then Zero");
				document.getElementById("G_IntRate").focus();
			}
			/* /else if(!IsValidDate(document.getElementById("PRLDate").value)){
				alert("Invalid Date Format !!");
				 document.getElementById("PRLDate").focus();
			} */
			else
				{
				clear();
				document.getElementById("G_IntAmount").value=parseFloat(document.getElementById("G_IntAmount").value).toFixed(2);
				document.getElementById("G_IntRate").value=parseFloat(document.getElementById("G_IntRate").value).toFixed(2);
				
				document.getElementById("PrinInst").value=parseFloat(document.getElementById("PrinInst").value).toFixed(2);
				document.getElementById("IntInst").value=parseFloat(document.getElementById("IntInst").value).toFixed(2);
				
				SetValue("LoanCode", document.getElementById("LoanCode").value,"N");
				SetValue("OfficeCode", document.getElementById("OfficeCode").value,"N");
				
				SetValue("PrinInst", document.getElementById("PrinInst").value,"N");
				SetValue("IntInst", document.getElementById("IntInst").value,"N");
				
				SetValue("RepayDate", document.getElementById("RepayDate").value,"N");			
				SetValue("G_IntRate", document.getElementById("G_IntRate").value,"N");
				SetValue("G_IntAmount", document.getElementById("G_IntAmount").value,"N");	
				SetValue("GracePeriod", document.getElementById("GracePeriod").value,"N");		
				SetValue("PRLDate", document.getElementById("PRLDate").value,"N");
				SetValue("User_Id", User_Id,"N");
				SetValue("Class","CFSValidation","N");
				SetValue("Method","InsertUpdateData","L");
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

$(function() {
	$("#RepayDate").datepicker({
		dateFormat : 'dd-M-yy'
	});
});

$(function() {
	$("#PRLDate").datepicker({
		dateFormat : 'dd-M-yy'
	});
});
</script>

</head>
<body onload="initValues()">
	<center>
	<label>Govt. Loan (Miscellaneous)</label>
		<div class="container">

		<fieldset>
		<legend>Borrower Loan Case </legend> 
			<div class="row">
				<div class="col-15">
					<label for="OfficeCode">Office Code</label>
				</div>
				<div class="col-20">
					<input type="text" id="OfficeCode" name="OfficeCode">
				</div>
				<div class="colr-15">
					<label for="BorrowerName">Borrower Name: </label>
				</div>
				<div class="colr-20">
					<input type="text" id="BorrowerName" name="BorrowerName" readonly>
				</div>	
				
			</div>
			<div>
			<div class="col-15">
					<label for="LoanCode">Loan Code</label>
				</div>
			<div class="col-20">
					<input type="text" id="LoanCode" name="LoanCode" onkeypress="LoanCodeValidation(event)">
				</div>
			<div class="colr-15">
						<input type="submit" id="fetchInfo" value="Fetch Information" onclick="FetchData()" > <br>
					</div>	
			</div>
			<input type="hidden" name="User" id="User"></input>	
			 
		</fieldset>
		
		
		<fieldset>
		<legend>Govt. Loan Details </legend>
															
				<div class="row">
				 <div class="col-15">
						<label for="PrinInst"> Principal Installment </label>
					</div>
					<div class="col-20">
						<input type="text" id="PrinInst" name="PrinInst"  onkeypress="PrinInstValidation(event)">
					</div>	
					<div class="colr-15">
						<label for="IntInst">Int. Installment</label>
					</div>
					<div class="colr-20">
						<input type="text" id="IntInst" name="IntInst" onkeypress="IntInstValidation(event)">
					</div>
					
														
				 </div>	 
				 <div class="row">
				 <div class="col-15">
						<label for="RepayDate">Repay Date</label>
					</div>
					<div class="col-20">
						<input type="text" id="RepayDate" name="RepayDate"  onkeypress="RepayDateValidation(event)">
					</div>	
					<div class="colr-15">
						<label for="G_IntRate">Govt. Int. Rate (Sub)</label>
					</div>
					<div class="colr-20">
						<input type="text" id="G_IntRate" name="G_IntRate" onkeypress="G_IntRateValidation(event)">
					</div>
					
														
				 </div>	
				 <div class="row">
					<div class="col-15">
						<label for="G_IntAmount">Govt. Int. Amount (Sub)</label>
					</div>
					<div class="col-20">
						<input type="text" id="G_IntAmount" name="G_IntAmount" onkeypress="G_IntAmountValidation(event)">
					</div>
					<div class="colr-15">
						<label for="GracePeriod">Grace Period(Months)</label>
					</div>
					<div class="colr-20">
						<input type="text" id="GracePeriod" name="GracePeriod"  onkeypress="GracePeriodValidation(event)">
					</div>
				 </div>	
					
				 <div class="row">
				 <div class="col-15">
						<label for="PRLDate">PRL Date</label>
					</div>
					<div class="col-20">
						<input type="text" id="PRLDate" name="PRLDate"  onkeypress="PRLDateValidation(event)">
					</div>	
					</div>								
			
				</fieldset>	
																	
				<div>				
				<br>				
				<div class="col-75"></div>
				<div class="row">
					<input type="submit" id="submit" value="Submit" onclick="InsertUpdateData(event)" >
				</div>
			 </div>
			</div>
	</center>
</body>
</html>