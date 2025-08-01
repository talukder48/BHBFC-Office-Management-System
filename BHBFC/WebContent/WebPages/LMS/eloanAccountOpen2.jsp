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
<title>Entry Form</title>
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
$(function() {
	$("#MortgageDate").datepicker({
		dateFormat : 'dd-M-yy'
	});
});
$(function() {
	$("#SanctionDate").datepicker({
		dateFormat : 'dd-M-yy'
	});
});
$(function() {
	$("#AccountOpeningDate").datepicker({
		dateFormat : 'dd-M-yy'
	});
});
function xmlFinal(){
	DataMap="{"+DataMap+"}";
}
var User_Id="<%=session.getAttribute("User_Id")%>"

function IsValidDate(myDate) {
    var filter = /^([012]?\d|3[01])-([Jj][Aa][Nn]|[Ff][Ee][bB]|[Mm][Aa][Rr]|[Aa][Pp][Rr]|[Mm][Aa][Yy]|[Jj][Uu][Nn]|[Jj][u]l|[aA][Uu][gG]|[Ss][eE][pP]|[oO][Cc]|[Nn][oO][Vv]|[Dd][Ee][Cc])-(19|20)\d\d$/
    return filter.test(myDate);
}
var brn_code = "<%= session.getAttribute("BranchCode")%>";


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

	document.getElementById("OfficeCode").value=brn_code;
	fetchLoanData();
	document.getElementById("LoanCode").value="";
	document.getElementById("BorrowerName").value="";
	document.getElementById("AccountOpeningDate").value="";
	document.getElementById("SanctionAmount").value="";
	document.getElementById("SanctionDate").value="";
	document.getElementById("LoanPeriod").value="";
	document.getElementById("InterestRate").value="";
	document.getElementById("SourceOfLand").value="";
	//document.getElementById("FlatLoan").value="";
	document.getElementById("AreaOfBuilding").value="";
	document.getElementById("NoOfFloor").value="";
	document.getElementById("TotalUnits").value="";
	//document.getElementById("HbfcEmployee").value="";
	//document.getElementById("AdditionalInterest").value="";
	document.getElementById("MortgageDate").value="";
	document.getElementById("MortgageDescription").value="";
	//document.getElementById("Graduation").value="";
	//document.getElementById("GaRebate").value="";
	//document.getElementById("Refix").value="";
	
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
		
		SetValue("Page","2", "N");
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
							document.getElementById("AccountOpeningDate").value=obj.OPEN_DATE;
							document.getElementById("SanctionAmount").value=obj.SANC_AMT;
							document.getElementById("SanctionDate").value=obj.SANC_DATE;
							document.getElementById("LoanPeriod").value=obj.LOAN_PERIOD;
							document.getElementById("InterestRate").value=obj.INT_RATE;
							document.getElementById("SourceOfLand").value=obj.SOURCE_LAND;
							document.getElementById("FlatLoan").value=obj.FLAT;
							document.getElementById("AreaOfBuilding").value=obj.AREA_BUILD;
							document.getElementById("NoOfFloor").value=obj.NO_FLOOR;
							document.getElementById("TotalUnits").value=obj.NO_UNIT;
							document.getElementById("HbfcEmployee").value=obj.HB_EMPL;
							document.getElementById("AdditionalInterest").value=obj.ADDITIONAL_INT;
							document.getElementById("MortgageDate").value=obj.MORT_DATE;
							document.getElementById("MortgageDescription").value=obj.MORT_DESC;
							document.getElementById("Graduation").value=obj.GRATUITY;
							document.getElementById("GaRebate").value=obj.GA_REBATE;
							
							document.getElementById("Refix").value=obj.REFIX;
							
							document.getElementById("AccountOpeningDate").focus();
						  }	
					}
					else{
						document.getElementById("AccountOpeningDate").value = "";
						document.getElementById("BorrowerName").value="";
						document.getElementById("SanctionAmount").value= "";
						document.getElementById("SanctionDate").value="";
						document.getElementById("LoanPeriod").value="";
						document.getElementById("InterestRate").value="";
						document.getElementById("SourceOfLand").value="";
						document.getElementById("FlatLoan").value="";
						document.getElementById("AreaOfBuilding").value="";
						document.getElementById("NoOfFloor").value="";						
						document.getElementById("TotalUnits").value="";
						document.getElementById("HbfcEmployee").value="";
						document.getElementById("AdditionalInterest").value="";
						document.getElementById("MortgageDate").value="";
						document.getElementById("MortgageDescription").value="";
						document.getElementById("Graduation").value="";
						document.getElementById("GaRebate").value="";
						document.getElementById("Refix").value="";  
						document.getElementById("AccountOpeningDate").focus();
					}
					
				}		
		  });		
	}

}

function AccountOpeningDateValidation(event){
	if (event.keyCode == 13 || event.which == 13) {	
		if(document.getElementById("AccountOpeningDate").value==""){
			 alert("Account Opening Date Should not be Blank !!");
			 document.getElementById("AccountOpeningDate").focus();
		} 
		else if(!IsValidDate(document.getElementById("AccountOpeningDate").value)){
			alert("Invalid Date Format !!");
			 document.getElementById("AccountOpeningDate").focus();
		}
		else
		{document.getElementById("SanctionAmount").focus();}
	}
}
function SanctionAmountValidation(event){
	if (event.keyCode == 13 || event.which == 13) {
		if(document.getElementById("SanctionAmount").value==""){
			 alert("Sanction Amount Should not be blank !!");
			    document.getElementById("SanctionAmount").focus();
		}else{
			if (isNaN(document.getElementById("SanctionAmount").value)) {
			    alert("Sanction Amount Must be Number !!");
			    document.getElementById("SanctionAmount").focus();
			  }
			else{
				if(parseFloat(document.getElementById("SanctionAmount").value)<=0.00){
    				alert("Sanction Amount Should be Greater then Zero");
    				document.getElementById("SanctionAmount").focus();
    			}
    			else
    				{
    				document.getElementById("SanctionAmount").value=parseFloat(document.getElementById("SanctionAmount").value).toFixed(2);
    				document.getElementById("SanctionDate").focus();
    			}
			} 
		}
	}
			
}
function SanctionDateValidation(event){
	if (event.keyCode == 13 || event.which == 13) {	
		if(document.getElementById("SanctionDate").value==""){
			 alert("Sanctioned Date Should not be Blank !!");
			 document.getElementById("SanctionDate").focus();
		} 
		else if(!IsValidDate(document.getElementById("SanctionDate").value)){
			alert("Invalid Sanctioned Date Format !!");
			 document.getElementById("AccountOpeningDate").focus();
		}
		else
		{document.getElementById("LoanPeriod").focus();}
	}
}

function LoanPeriodValidation(event){
	if(event.keycode == 13 || event.which == 13){
		if(document.getElementById("LoanPeriod")==""){
			document.getElementById("LoanPeriod").focus();
		}else{
			document.getElementById("InterestRate").focus();
		}
	}
}

function InterestRateValidation(event){
	if(event.keycode == 13 || event.which == 13){
		if(document.getElementById("InterestRate").value==""){
			document.getElementById("InterestRate").focus();
		}else{
			document.getElementById("SourceOfLand").focus();
		}
		
	}
}
function SourceOfLandValidation(event){
	if(event.keycode == 13 || event.which == 13){
		if(document.getElementById("SourceOfLand").value==""){
			document.getElementById("SourceOfLand").focus();
		}else{
			document.getElementById("FlatLoan").focus();
		}
		
	}
}

function FlatLoanValidation(event){
	if(event.keycode == 13 || event.which == 13){
		if(document.getElementById("FlatLoan")==""){
			document.getElementById("FlatLoan").focus();
		}else{
			document.getElementById("AreaOfBuilding").focus();
		}
	}
}

function AreaOfBuildingValidation(event){
	if(event.keycode == 13 || event.which == 13){
		if(document.getElementById("AreaOfBuilding").value==""){
			document.getElementById("AreaOfBuilding").focus();
		}else{
			document.getElementById("NoOfFloor").focus();
		}
		
	}
}

function NoOfFloorValidation(event){
	if(event.keycode == 13 || event.which == 13){
		if(document.getElementById("NoOfFloor")==""){
			document.getElementById("NoOfFloor").focus();
		}else{
			document.getElementById("TotalUnits").focus();
		}
	}
}

function TotalUnitsValidation(event){
	if(event.keycode == 13 || event.which == 13){
		if(document.getElementById("TotalUnits")==""){
			document.getElementById("TotalUnits").focus();
		}else{
			document.getElementById("HbfcEmployee").focus();
		}
	}
}

function HbfcEmployeeValidation(event){
	if(event.keycode == 13 || event.which == 13){
		if(document.getElementById("HbfcEmployee").value==""){
			document.getElementById("HbfcEmployee").focus();
		}else{
			document.getElementById("AdditionalInterest").focus();
		}
		
	}
}

function AdditionalInterestValidation(event){
	if(event.keycode == 13 || event.which == 13){
		if(document.getElementById("AdditionalInterest")==""){
			document.getElementById("AdditionalInterest").focus();
		}else{
			document.getElementById("MortgageDate").focus();
		}
	}
}
function MortgageDateValidation(event){
	if (event.keyCode == 13 || event.which == 13) {	
		if(document.getElementById("MortgageDate").value==""){
			 alert("Mortgage Date Should not be Blank !!");
			 document.getElementById("MortgageDate").focus();
		} 
		else if(!IsValidDate(document.getElementById("MortgageDate").value)){
			alert("Invalid Mortgage Date format!!");
			 document.getElementById("MortgageDate").focus();
		}
		else
		{document.getElementById("MortgageDescription").focus();}
	}
}
function MortgageDescriptionValidation(event){
	if(event.keycode == 13 || event.which == 13){
		if(document.getElementById("MortgageDescription").value==""){
			alert("Mortgage description must be filled");
			document.getElementById("MortgageDescription").focus();
		}else{
			document.getElementById("Graduation").focus();
		}
		
	}
}

function GraduationValidation(event){
	if(event.keycode == 13 || event.which == 13){
		if(document.getElementById("Graduation")==""){
			document.getElementById("Graduation").focus();
		}else{
			document.getElementById("GaRebate").focus();
		}
	}
}

function GaRebateValidation(event){
	if(event.keycode == 13 || event.which == 13){
		if(document.getElementById("GaRebate").value==""){
			document.getElementById("GaRebate").focus();
		}else{
			document.getElementById("Refix").focus();
		}
		
	}
}


function RefixValidation(event){
	if(event.keycode == 13 || event.which == 13){
		if(document.getElementById("Refix")==""){
			document.getElementById("submit").focus();
		}else{
			document.getElementById("submit").focus();
		}
	}
}

function UpdateValidation(event){
	 var c = confirm("Are you sure ?");
	  if (c == true) {
		  var office_code = "<%= session.getAttribute("BranchCode")%>";
		  if (document.getElementById("InterestRate").value==""||
				  document.getElementById("AccountOpeningDate").value==""||
				  document.getElementById("SanctionAmount").value==""||
				  document.getElementById("SanctionDate").value==""||
				  document.getElementById("SourceOfLand").value==""||
				  document.getElementById("MortgageDescription").value=="") {
				if(document.getElementById("InterestRate").value==""){
					 alert("Interest Rate Should not be Blank !!");
					 document.getElementById("InterestRate").focus();
				}
				else if(document.getElementById("SanctionAmount").value==""){
					 alert("Interest Amount Should not be Blank !!");
					 document.getElementById("SanctionAmount").focus();
				} 
				else if(document.getElementById("AccountOpeningDate").value==""){
					 alert("Account opening Date Should not be Blank !!");
					 document.getElementById("AccountOpeningDate").focus();
				} 
				else if(document.getElementById("SanctionDate").value==""){
					 alert("Sanctioned Date Should not be Blank !!");
					 document.getElementById("SanctionDate").focus();
				} 
				else if(document.getElementById("SourceOfLand").value==""){
					alert("Source of land must be filled");
					document.getElementById("SourceOfLand").focus();
				}
				else if(document.getElementById("MortgageDescription").value==""){
					alert("Mortgage description must be filled");
					document.getElementById("MortgageDescription").focus();
				}
			}
			/*else if(!IsValidDate(document.getElementById("AccountOpeningDate").value)){
				alert("Invalid Account Opening Date!!");
				 document.getElementById("AccountOpeningDate").focus();
			}
			else if(!IsValidDate(document.getElementById("SanctionDate").value)){
				alert("Invalid Sanction Date!!");
				 document.getElementById("SanctionDate").focus();
			}*/
			
			else if (isNaN(document.getElementById("SanctionAmount").value)) {
			    alert("Interest Amount Must be Number !!");
			    document.getElementById("SanctionAmount").focus();
			  }
			else if(parseFloat(document.getElementById("SanctionAmount").value)<=0.00){
				alert("Interest Amount Should be Greater then Zero");
				document.getElementById("SanctionAmount").focus();
			}
			else if (isNaN(document.getElementById("InterestRate").value)) {
			    alert("Interest Rate Must be Number !!");
			    document.getElementById("InterestRate").focus();
			  }
			else if(parseFloat(document.getElementById("InterestRate").value)<=0.00){
				alert("Interest Rate Should be Greater then Zero");
				document.getElementById("InterestRate").focus();
			}
			else if(isNaN(document.getElementById("LoanPeriod").value))
			{
				alert("Loan Period Should be number!");
				document.getElementById("LoanPeriod").focus();
			}
			
			else
			{
		    clear();
		    document.getElementById("SanctionAmount").value=parseFloat(document.getElementById("SanctionAmount").value).toFixed(2);
			document.getElementById("InterestRate").value=parseFloat(document.getElementById("InterestRate").value).toFixed(2);
			var User_Id="<%=session.getAttribute("User_Id")%>";
			SetValue("User_Id",User_Id,"N");
		    SetValue("OfficeCode",office_code,"N");
			SetValue("LoanCode",document.getElementById("LoanCode").value,"N");
			
			SetValue("AccountOpeningDate",document.getElementById("AccountOpeningDate","N").value);
			SetValue("SanctionAmount",document.getElementById("SanctionAmount").value,"N");
			SetValue("SanctionDate",document.getElementById("SanctionDate").value,"N");
			SetValue("LoanPeriod",document.getElementById("LoanPeriod").value,"N");
			
			SetValue("InterestRate",document.getElementById("InterestRate").value,"N");
			SetValue("SourceOfLand",document.getElementById("SourceOfLand").value,"N");
			SetValue("FlatLoan",document.getElementById("FlatLoan").value,"N");
			SetValue("AreaOfBuilding",document.getElementById("AreaOfBuilding").value,"N");
			
			SetValue("NoOfFloor",document.getElementById("NoOfFloor").value,"N");
			SetValue("TotalUnits",document.getElementById("TotalUnits").value,"N");
			SetValue("HbfcEmployee",document.getElementById("HbfcEmployee").value,"N");
			
			if(document.getElementById("MortgageDate").value=="N/A" || document.getElementById("MortgageDate").value==""){
				SetValue("MortgageDate","","N");
			}
			else{
				SetValue("MortgageDate",document.getElementById("MortgageDate").value,"N");
			}
			
		//	SetValue("MortgageDate",document.getElementById("MortgageDate").value,"N");
			
			SetValue("MortgageDescription",document.getElementById("MortgageDescription").value,"N");
			SetValue("Graduation",document.getElementById("Graduation").value,"N");
			SetValue("GaRebate",document.getElementById("GaRebate").value,"N");
			SetValue("Refix",document.getElementById("Refix").value,"N");
			
			SetValue("AdditionalInterest",document.getElementById("AdditionalInterest").value,"N");

			SetValue("Class","LmsEntryValidation","N");
			SetValue("Method","UpdateInformation2","L");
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
	<label> Borrower Loan Related Information(2)</label>
		<div class="container">
		<fieldset>
		<legend>Borrower Loan Case </legend> 
			<div class="row">
				<div class="col-15">
					<label for="OfficeCode">Office code</label>
				</div>
				<div class="col-20">
					<input type="text" id="OfficeCode" name="OfficeCode" readonly>
				</div>
				<div class="colr-15">
					<label for="BorrowerName">Borrower Name: </label>
				</div>
				<div class="colr-20">
					<input type="text" id="BorrowerName" name="BorrowerName" readonly >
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
					<label for="AccountOpeningDate">A/C opening Date</label>
				</div>
				<div class="col-20">
					<input type="text" id="AccountOpeningDate" name="AccountOpeningDate" onkeypress="AccountOpeningDateValidation(event)">
				</div>
				
				<div class="colr-15">
					<label for="SanctionAmount">Sanction amount</label>
				</div>
				<div class="colr-20">
					<input type="text" id="SanctionAmount" name="SanctionAmount" onkeypress="SanctionAmountValidation(event)">
				</div>										
			 </div>
			<div class="row">
				<div class="col-15">
					<label for="SanctionDate">Sanction date</label>
				</div>
				<div class="col-20">
					<input type="text" id="SanctionDate" name="SanctionDate" onkeypress="SanctionDateValidation(event)">
				</div>
				
				<div class="colr-15">
					<label for="LoanPeriod">Loan period(months)</label>
				</div>
				<div class="colr-20">
					<input type="text" id="LoanPeriod" name="LoanPeriod" onkeypress="LoanPeriodValidation(event)">
				</div>										
			 </div>
			<div class="row">
				<div class="col-15">
					<label for="InterestRate">Interest rate/House Rent</label>
				</div>
				<div class="col-20">
					<input type="text" id="InterestRate" name="InterestRate" onkeypress="InterestRateValidation(event)">
				</div>
				
				<div class="colr-15">
					<label for="SourceOfLand">Source of land</label>
				</div>
				<div class="colr-20">
					<input type="text" id="SourceOfLand" name="SourceOfLand" onkeypress="SourceOfLandValidation(event)" >
				</div>	
				<br>									
			 </div>
			 
			<div class="row">
				<div class="col-15">
					<label for="FlatLoan">Flat loan (Y/N):</label>
				</div>
				<div class="col-20">
					<select name="FlatLoan" id="FlatLoan" onkeypress="FlatLoanValidation(event)">
					  <option value="Y" >Y-Yes</option>
					  <option value="N" selected>N-No</option>
					</select>
				</div>
				<div class="colr-15">
					<label for="AreaOfBuilding">Area of building:</label>
				</div>
				<div class="colr-20">
					<input type="text" id="AreaOfBuilding" name="AreaOfBuilding" onkeypress="AreaOfBuildingValidation(event)">
				</div>
									
			 </div>
			<div class="row">
				<div class="col-15">
					<label for="NoOfFloor">No of floor:</label>
				</div>
				<div class="col-20">
					<input type="text" id="NoOfFloor" name="NoOfFloor" onkeypress="NoOfFloorValidation(event)" >
				</div>	
				
				
				<div class="colr-15">
					<label for="TotalUnits">Total no of units:</label>
				</div>
				<div class="colr-20">
					<input type="text" id="TotalUnits" name="TotalUnits" onkeypress="TotalUnitsValidation(event)" >
				</div>										
			 </div>
			<div class="row">
				<div class="col-15">
					<label for="HbfcEmployee">HBFC employee (Y/N):</label>
				</div>
				<div class="col-20">
					<select name="HbfcEmployee" id="HbfcEmployee" onkeypress="HbfcEmployeeValidation(event)">
					  <option value="Y" >Y-Yes</option>
					  <option value="N" selected>N-No</option>
					</select>
				</div>	
				
				
				<div class="colr-15">
					<label for="AdditionalInterest">Additional Interest(Y/N):</label>
				</div>
				<div class="colr-20">
					<select name="AdditionalInterest" id="AdditionalInterest" onkeypress="AdditionalInterestValidation(event)">
					  <option value="Y" selected>Y-Yes</option>
					  <option value="N" >N-No</option>
					</select>
				</div>										
			 </div>
			<div class="row">
				<div class="col-15">
					<label for="MortgageDate">Mortgage date:</label>
				</div>
				<div class="col-20">
					<input type="text" id="MortgageDate" name="MortgageDate" onkeypress="MortgageDateValidation(event)" >
				</div>	

				
				
				<div class="colr-15">
					<label for="MortgageDescription">Mortgage description:</label>
				</div>
				<div class="colr-20">
					<input type="text" id="MortgageDescription" name="MortgageDescription" onkeypress="MortgageDescriptionValidation(event)" >
				</div>										
			 </div>
			<div class="row">
				<div class="col-15">
					<label for="Graduation">Graduation (Y/N):</label>
				</div>
				<div class="col-20">
					<select name="Graduation" id="Graduation" onkeypress="GraduationValidation(event)">
					  <option value="Y" >Y-Yes</option>
					  <option value="N" selected>N-No</option>
					</select>
				</div>	
				
				
				<div class="colr-15">
					<label for="GaRebate">GA rebate (Y/N):</label>
				</div>
				<div class="colr-20">
					<select name="GaRebate" id="GaRebate" onkeypress="GaRebateValidation(event)">
					  <option value="Y" >Y-Yes</option>
					  <option value="N" selected>N-No</option>
					</select>
				</div>										
			 </div>
			<div class="row">
				
				<div class="col-15">
					<label for="Refix">Refix:</label>
				</div>
				<div class="col-20">
					<select name="Refix" id="Refix" onkeypress="RefixValidation(event)">
					  <option value="Y" >Y-Yes</option>
					  <option value="N" selected >N-No</option>
					</select>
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