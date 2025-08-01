<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
<!DOCTYPE html PUBLIC "-//W3C//DTD HTML 4.01 Transitional//EN" "http://www.w3.org/TR/html4/loose.dtd">
<html>
<head>
<link rel="stylesheet" href="//code.jquery.com/ui/1.12.1/themes/base/jquery-ui.css">
<link rel="stylesheet" href="/resources/demos/style.css">
<script src="https://code.jquery.com/jquery-1.12.4.js"></script>
<script src="https://code.jquery.com/ui/1.12.1/jquery-ui.js"></script>
<meta http-equiv="Content-Type" content="text/html; charset=ISO-8859-1">
<title>Personal Info</title>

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

$(function() {
	$("#SecMortSanctionDate").datepicker({
		dateFormat : 'dd-M-yy'
	});
});
function IsValidDate(myDate) {
    var filter = /^([012]?\d|3[01])-([Jj][Aa][Nn]|[Ff][Ee][bB]|[Mm][Aa][Rr]|[Aa][Pp][Rr]|[Mm][Aa][Yy]|[Jj][Uu][Nn]|[Jj][u]l|[aA][Uu][gG]|[Ss][eE][pP]|[oO][Cc]|[Nn][oO][Vv]|[Dd][Ee][Cc])-(19|20)\d\d$/
    return filter.test(myDate);
}
var User_Id="<%=session.getAttribute("User_Id")%>";
var office_code = "<%= session.getAttribute("BranchCode")%>";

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
	
	document.getElementById("OfficeCode").value=office_code;
	fetchLoanData();
	document.getElementById("LoanCode").value="";
	document.getElementById("BorrowerName").value="";
	document.getElementById("ObjectDescription").value="";
	document.getElementById("SecondMortgage").value="N";
	document.getElementById("SecMortSanctionDate").value="";
	document.getElementById("SecMortSanctionAmount").value="0";
	document.getElementById("SecMortBank").value="";
	document.getElementById("SecMortBankAddress").value="";
	
	document.getElementById("LoanCode").focus();
}

function LoneCodeValidation(event){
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

function FetchData(){
	
	
	
	if(document.getElementById("LoanCode").value.toString().length != 13)
	{
		confirm("Loan Code should be 13 digit");
		document.getElementById("LoanCode").focus();
	}
	else
	{	
		clear();
		SetValue("OfficeCode", "<%= session.getAttribute("BranchCode")%>","N");
		SetValue("LoanCode", document.getElementById("LoanCode").value,"N");
		
		SetValue("Page","3", "N");
		SetValue("Class", "LmsEntryValidation","N");
		SetValue("Method", "FetchLoanData2","L");
		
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
						var c = confirm("Profile already initialized!! Do you Want to Update?");
						if (c == true){
							document.getElementById("BorrowerName").value=obj.NAME1;
							document.getElementById("ObjectDescription").value=obj.OB_DESC;
							document.getElementById("SecondMortgage").value=obj.SECOND_MOD;
							document.getElementById("SecMortSanctionDate").value=obj.SM_SANC_DT;
							document.getElementById("SecMortSanctionAmount").value=obj.SM_SAN_AMT;
							document.getElementById("SecMortBank").value=obj.SM_BANK;
							
							document.getElementById("SecMortBankAddress").value=obj.SM_BK_ADD1;
							
							document.getElementById("ObjectDescription").focus();
						  }	
					}
					else{
						
						document.getElementById("ObjectDescription").value="";
						
						document.getElementById("SecondMortgage").value="";
						document.getElementById("SecMortSanctionDate").value="";
						
						document.getElementById("SecMortSanctionAmount").value="";						
						document.getElementById("SecMortBank").value="";
						document.getElementById("SecMortBankAddress").value="";
						
						
						
						document.getElementById("ObjectDescription").focus();
					}
					
				}		
		  });		
	}

}
function ObjectDescriptionValidation(event){
	if(event.keycode == 13 || event.which == 13){
		if(document.getElementById("ObjectDescription").value==""){
			alert('Object description must be filled!');
			document.getElementById("ObjectDescription").focus();
		}else{
			document.getElementById("SecondMortgage").focus();
		}
		
	}
}



function SecondMortgageValidation(event){
	if(event.keycode == 13 || event.which == 13){
		if(document.getElementById("SecondMortgage")==""){
			document.getElementById("SecondMortgage").focus();
		}else{
			document.getElementById("SecMortSanctionDate").focus();
		}
	}
}
function SecMortSanctionDateValidation(event){
	if (event.keyCode == 13 || event.which == 13) {	
		if(document.getElementById("SecMortSanctionDate").value==""){
			 alert("Second Mortgadge Sanction Date Should not be Blank !!");
			 document.getElementById("SecMortSanctionDate").focus();
		} 
		else if(!IsValidDate(document.getElementById("SecMortSanctionDate").value)){
			alert("Invalid Date Format !!");
			 document.getElementById("SecMortSanctionDate").focus();
		}
		else
		{document.getElementById("SecMortSanctionAmount").focus();}
	}
}
function SecMortSanctionAmountValidation(event){
	if (event.keyCode == 13 || event.which == 13) {
		if(document.getElementById("SecMortSanctionAmount").value==""){
			 alert("Sanction Amount Should not be blank !!");
			    document.getElementById("SecMortSanctionAmount").focus();
		}else{
			if (isNaN(document.getElementById("SecMortSanctionAmount").value)) {
			    alert("Sanction Amount Must be Number !!");
			    document.getElementById("SecMortSanctionAmount").focus();
			  }
			else{
				if(parseFloat(document.getElementById("SecMortSanctionAmount").value)<=0.00){
    				alert("Sanction Amount Should be Greater then Zero");
    				document.getElementById("SecMortSanctionAmount").focus();
    			}
    			else
    				{
    				document.getElementById("SecMortSanctionAmount").value=parseFloat(document.getElementById("SecMortSanctionAmount").value).toFixed(2);
    				document.getElementById("SecMortBank").focus();
    			}
			} 
		}
	}
			
}



function SecMortBankValidation(event){
	if(event.keycode == 13 || event.which == 13){
		if(document.getElementById("SecMortBank")==""){
			document.getElementById("SecMortBank").focus();
		}else{
			document.getElementById("SecMortBankAddress").focus();
		}
	}
}



function SecMortBankAddressValidation(event){
	if(event.keycode == 13 || event.which == 13){
		if(document.getElementById("SecMortBankAddress")==""){
			document.getElementById("SecMortBankAddress").focus();
		}else{
			document.getElementById("submit").focus();
		}
	}
}
 
 
 function UpdateValidation(event){
	 var c = confirm("Are you sure ?");
	  if (c == true) {
		  var office_code = "<%= session.getAttribute("BranchCode")%>";
		  var date = document.getElementById("SecMortSanctionDate").value;
		  var d = (date == "N/A")?null:date;
		  document.getElementById("SecMortSanctionDate").value = d;
		  var amount = document.getElementById("SecMortSanctionAmount").value;
		  var a = (amount == "N/A")?null:amount;
		  document.getElementById("SecMortSanctionAmount").value=a;
			  /* if(!IsValidDate(document.getElementById("SecMortSanctionDate").value))
		      {
					alert("Invalid Sanction Date!!");
					 document.getElementById("SecMortSanctionDate").focus();
			  }
			  else */ 
			  if (isNaN(document.getElementById("SecMortSanctionAmount").value)) 
			  {
				    alert("Sanction Amount Must be Number !!");
				    document.getElementById("SecMortSanctionAmount").focus();
			  }
			  else if(parseFloat(document.getElementById("SecMortSanctionAmount").value)<=0.00)
			  {
					alert("Sanction Amount Should be Greater then Zero");
					document.getElementById("SecMortSanctionAmount").focus();
					document.getElementById("SecMortSanctionAmount").value=parseFloat(document.getElementById("SecMortSanctionAmount").value).toFixed(2);
			  }
			  else{
		    clear();
			var User_Id="<%=session.getAttribute("User_Id")%>";
			SetValue("User_Id",User_Id,"N");
			
		    SetValue("OfficeCode",office_code,"N");
			SetValue("LoanCode",document.getElementById("LoanCode").value,"N");
			
			SetValue("ObjectDescription",document.getElementById("ObjectDescription").value, "N");
			SetValue("SecondMortgage",document.getElementById("SecondMortgage").value, "N");
			SetValue("SecMortSanctionDate",document.getElementById("SecMortSanctionDate").value, "N");
			SetValue("SecMortSanctionAmount",document.getElementById("SecMortSanctionAmount").value, "N");
			SetValue("SecMortBank",document.getElementById("SecMortBank").value, "N");
			SetValue("SecMortBankAddress",document.getElementById("SecMortBankAddress").value, "N");

			SetValue("Class","LmsEntryValidation", "N");
			SetValue("Method","UpdateInformation3", "L");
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
					//initValues();
				} else {
					alert(obj.SUCCESS);
					clear();
					initValues();
					//document.getElementById("BankCode").focus();	
					
				}		
		    });											
	   }		
	}
 
 }
 
</script>
</head>
<body onload="initValues()">

	<center>
	<h4> Loan Mortgage Related Information(3)</h4>
		<div class="container">
		<fieldset>
			<div class="row">
				<div class="col-15">
					<label for="OfficeCode">Branch code</label>
				</div>
				<div class="col-20">
					<input type="text" id="OfficeCode" name="OfficeCode" readonly>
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
					<label for="LoanCode">Loan code</label>
				</div>
				<div class="col-20">
					<input type="text" id="LoanCode" name="LoanCode" onkeypress="LoneCodeValidation(event)">
				</div>
				<div class="colr-15">
						<input type="submit" id="fetchInfo" value="Fetch Information" onclick="FetchData()" > <br>
					</div>
			 </div>
		</fieldset>
		<fieldset>
			
			

			<div class="row">
				<div class="col-15">
					<label for="ObjectDescription">Object Description:</label>
				</div>
				<div class="col-20">
					<input type="text" id="ObjectDescription" name="ObjectDescription" onkeypress="ObjectDescriptionValidation(event)" >
				</div>	
				<div class="colr-15">
					<label for="SecondMortgage">Second Mortgage (Y/N):</label>
				</div>
				<div class="colr-20">
					<select name="SecondMortgage" id="SecondMortgage" onkeypress="SecondMortgageValidation(event)">
					  <option value="Y" >Y</option>
					  <option value="N" selected>N</option>
					</select>
				</div>
				
														
			 </div>
			<div class="row">
				<div class="col-15">
					<label for="SecMortSanctionDate">Sec. Mort. Sanction Date:</label>
				</div>
				<div class="col-20">
					<input type="text" id="SecMortSanctionDate" name="SecMortSanctionDate" onkeypress="SecMortSanctionDateValidation(event)" >
				</div>
				
				
				<div class="colr-15">
					<label for="SecMortSanctionAmount">Sec. Mort. Sanction Amount:</label>
				</div>
				<div class="colr-20">
					<input type="text" id="SecMortSanctionAmount" name="SecMortSanctionAmount" onkeypress="SecMortSanctionAmountValidation(event)" >
				</div>										
			 </div>
			<div class="row">
				<div class="col-15">
					<label for="SecMortBank">Sec. Mort. Bank:</label>
				</div>
				<div class="col-20">
					<input type="text" id="SecMortBank" name="SecMortBank" onkeypress="SecMortBankValidation(event)" >
				</div>
				<div class="colr-15">
						<label for="SecMortBankAddress">Sec. Mort. Bank Address:</label>
					</div>
					<div class="colr-20">
						<textarea id="SecMortBankAddress" name="SecMortBankAddress" rows="2" cols="40" onkeypress="SecMortBankAddressValidation(event)" ></textarea>
					</div>
													
			 </div>
			
		</fieldset>	
									
			<div class="col-75"></div>
			<div class="row">
				<input type="submit" id="submit" class="button" value="Update" onclick="UpdateValidation(event)" >
			</div>
		</div>
	</center>
</body>
</html>