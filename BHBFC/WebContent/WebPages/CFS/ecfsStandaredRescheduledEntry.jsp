<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
<!DOCTYPE html PUBLIC "-//W3C//DTD HTML 4.01 Transitional//EN" "http://www.w3.org/TR/html4/loose.dtd">
<html>
<head>
<meta http-equiv="Content-Type" content="text/html; charset=ISO-8859-1">
<title>Reschedule Entry form</title>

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
	padding: 12px;
	border: 1px solid #ccc;
	border-radius: 4px;
	resize: vertical;
}

label {
	padding: 12px 12px 12px 0;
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
function IsValidDate(myDate) {
	    var filter = /^([012]?\d|3[01])-([Jj][Aa][Nn]|[Ff][Ee][bB]|[Mm][Aa][Rr]|[Aa][Pp][Rr]|[Mm][Aa][Yy]|[Jj][Uu][Nn]|[Jj][u]l|[aA][Uu][gG]|[Ss][eE][pP]|[oO][Cc]|[Nn][oO][Vv]|[Dd][Ee][Cc])-(19|20)\d\d$/
	    return filter.test(myDate);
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
	var dt = new Date();
	var user = "<%= session.getAttribute("User_Id")%>";
	var usr_brn = "<%= session.getAttribute("BranchCode")%>";	
	document.getElementById("OfficeCode").value=usr_brn;
	fetchLoanData();
	document.getElementById("LoanCode").value="";
	document.getElementById("BorrowerName").value="";
	document.getElementById("ResSL").value="";
	document.getElementById("ResStartDate").value="";
	document.getElementById("IntInst").value="0";
	document.getElementById("PrinInst").value="0";
	document.getElementById("OvIntRpy").value="0";
	document.getElementById("TimeExtension").value="0";
	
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
						    if(!(obj.PRODUCT_NATURE=="OLD" ||obj.PRODUCT_NATURE=="GOV") ){
						    	 document.getElementById("PrinInst").style.display = "none";
						    	 document.getElementById("PrinInstL").style.display = "none";						    	 				    	 						    	 
						    	 document.getElementById("IntInstL").innerHTML = "EMI Amount";	
						    	 document.getElementById("ResSL").focus();
						    }
						    else{
						    	 document.getElementById("OvIntRpy").style.display = "none";
						    	 document.getElementById("OvIntRpyL").style.display = "none";		
						    	 document.getElementById("ResSL").focus();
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

function ResSLValidation(event){
	if (event.keyCode == 13 || event.which == 13) {	
		if(document.getElementById("ResSL").value==""){
			 alert("No. of Reschedule Should not be Blank !!");
			 document.getElementById("ResSL").focus();
		} 
		else if(isNaN(document.getElementById("ResSL").value)){
			alert("No. of Reschedule Should be number !!");
			 document.getElementById("ResSL").focus();
		}
		else
		{
			var string=document.getElementById("LoanCode").value;
			document.getElementById("LoanCode").value=string.padStart(13, '0');
			clear();	
			SetValue("LoanCode", document.getElementById("LoanCode").value,"N");
			SetValue("OfficeCode", document.getElementById("OfficeCode").value,"N");
			SetValue("ResSL", document.getElementById("ResSL").value,"N");
			SetValue("Class", "CFSValidation","N");
			SetValue("Method", "FetchMaxSLData","L");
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
						var r = confirm("Do you want to proceed!!");
						if (r == true) {
							document.getElementById("ResStartDate").focus();	
						}else{
							document.getElementById("ResSL").focus();
						}
												
					} else {
						if (obj.RESHEDULE_SL!=null) { 
							var r = confirm("Borrower already rescheduled the account!!! \nDo you want to update?");
							  if (r == true) {
								  
								  document.getElementById("ResStartDate").value=obj.RESHEDULE_START_DATE;
								  document.getElementById("IntInst").value=obj.INT_INST;
								  document.getElementById("PrinInst").value=obj.PRIN_INST;		
								  document.getElementById("OvIntRpy").value=obj.OVERDUE_INT_REPAY;
							      document.getElementById("TimeExtension").value=obj.TIME_EXTENSION;
								  document.getElementById("ResStartDate").focus();													   
							  }  
							  else
								  {
								  document.getElementById("ResSL").focus();
								  }
						
						}else{
							document.getElementById("ResStartDate").focus();	
						} 
						
					}		
			  });
			}
	}
}
function ResStartDateValidation(event){
	if (event.keyCode == 13 || event.which == 13) {	
		if(document.getElementById("ResStartDate").value==""){
			 alert("Reshedule Start Date Should not be Blank !!");
			 document.getElementById("ResStartDate").focus();
		} 
		else if(!IsValidDate(document.getElementById("ResStartDate").value)){
			alert("Invalid Date Format !!");
			 document.getElementById("ResStartDate").focus();
		}
		else
		{document.getElementById("PrinInst").focus();}	
	}
	
}

function PrincipalInstValidation(event){
	if (event.keyCode == 13 || event.which == 13) {
		if(document.getElementById("PrinInst").value==""){
			 alert("Rescheduled Amount Should not be blank !!");
			    document.getElementById("IntInst").focus();
		}else{
			if (isNaN(document.getElementById("IntInst").value)) {
			    alert("Installment Amount Must be Number !!");
			    document.getElementById("IntInst").focus();
			  }
			else{
				if(parseFloat(document.getElementById("IntInst").value)<=0.00){
    				alert("Installment Amount Should be Greater then Zero");
    				document.getElementById("IntInst").focus();
    			}
    			else
    				{
    				document.getElementById("IntInst").value=parseFloat(document.getElementById("IntInst").value).toFixed(2);
    				document.getElementById("OvIntRpy").focus();
    			}
			} 
		}
	}
			
}

function IntInstValidation(event){
	if (event.keyCode == 13 || event.which == 13) {
		if(document.getElementById("IntInst").value==""){
			 alert("Rescheduled Amount Should not be blank !!");
			    document.getElementById("IntInst").focus();
		}else{
			if (isNaN(document.getElementById("IntInst").value)) {
			    alert("Sanction Amount Must be Number !!");
			    document.getElementById("IntInst").focus();
			  }
			else{
				if(parseFloat(document.getElementById("IntInst").value)<=0.00){
    				alert("Sanction Amount Should be Greater then Zero");
    				document.getElementById("IntInst").focus();
    			}
    			else
    				{
    				document.getElementById("IntInst").value=parseFloat(document.getElementById("IntInst").value).toFixed(2);
    				document.getElementById("OvIntRpy").focus();
    			}
			} 
		}
	}
			
}
function OvIntRpyValidation(event){
	if (event.keyCode == 13 || event.which == 13) {
		if(document.getElementById("OvIntRpy").value==""){
			 alert("Overdue interest repayment Should not be blank !!");
			    document.getElementById("OvIntRpy").focus();
		}else{
			if (isNaN(document.getElementById("OvIntRpy").value)) {
			    alert("Overdue interest repayment Must be Number !!");
			    document.getElementById("OvIntRpy").focus();
			  }
			else{
				if((document.getElementById("OvIntRpy").value)<=0){
    				alert("Overdue interest repayment Should be Greater then Zero");
    				document.getElementById("OvIntRpy").focus();
    			}
    			else
    				{
    				document.getElementById("TimeExtension").focus();
    			}
			} 
		}
	}
			
}
function TimeExtensionValidation(event){
	
	if(event.keycode == 13 || event.which == 13){
		
		if(document.getElementById("TimeExtension").value==""){
			document.getElementById("TimeExtension").value="0";
			document.getElementById("submit").focus();
		}
		else if(isNaN(document.getElementById("TimeExtension").value)){
			alert("Time extension should be in number !!");
			 document.getElementById("TimeExtension").focus();
		}
		else{
			document.getElementById("submit").focus();
		}
		
	}
}
$(function() {
	$("#ResStartDate").datepicker({
		dateFormat : 'dd-M-yy'
	});
});

function RescheduleEntryData(event){
	 var c = confirm("Are you sure ?");
	  if (c == true) {
		  var office_code = "<%= session.getAttribute("BranchCode")%>";
		  if (document.getElementById("ResSL").value==""||
				  document.getElementById("ResStartDate").value==""||
				  document.getElementById("IntInst").value==""||
				  document.getElementById("OvIntRpy").value=="") {
			  if(document.getElementById("ResSL").value==""){
					 alert("No. of Reschedule Should not be Blank !!");
					 document.getElementById("ResSL").focus();
				} 
			  else if(document.getElementById("ResStartDate").value==""){
					 alert("Reschedule start date Should not be Blank !!");
					 document.getElementById("ResStartDate").focus();
				}
				else if(document.getElementById("IntInst").value==""){
					 alert("Rescheduled Amount Should not be Blank !!");
					 document.getElementById("IntInst").focus();
				} 
				else if(document.getElementById("OvIntRpy").value==""){
					 alert("Overdue Interest Repayment Should not be Blank !!");
					 document.getElementById("OvIntRpy").focus();
				} 
			}
		  /* else if(!IsValidDate(document.getElementById("ResStartDate").value)){
				alert("Invalid Date Format !!");
				 document.getElementById("ResStartDate").focus();
			}
			*/
			else if (isNaN(document.getElementById("IntInst").value)) {
			    alert("Rescheduled Amount Must be Number !!");
			    document.getElementById("IntInst").focus();
			  }
			else if(parseFloat(document.getElementById("IntInst").value)<=0.00){
				alert("Rescheduled Amount Should be Greater then Zero");
				document.getElementById("IntInst").focus();
			}
			
			else if(isNaN(document.getElementById("TimeExtension").value))
			{
				alert("Time Etension pe Should be number!");
				document.getElementById("TimeExtension").focus();
			}
			
			else
			{
		    clear();
		    document.getElementById("IntInst").value=parseFloat(document.getElementById("IntInst").value).toFixed(2);
			//document.getElementById("OvIntRpy").value=parseFloat(document.getElementById("OvIntRpy").value).toFixed(2);
			var User_Id="<%=session.getAttribute("User_Id")%>";
			SetValue("User_Id",User_Id,"N");
		    SetValue("OfficeCode",office_code,"N");
			SetValue("LoanCode",document.getElementById("LoanCode").value,"N");
			SetValue("ResSL",document.getElementById("ResSL").value,"N");
			SetValue("ResStartDate",document.getElementById("ResStartDate").value,"N");
			SetValue("IntInst",document.getElementById("IntInst").value,"N");
			SetValue("PrinInst",document.getElementById("PrinInst").value,"N");			
			SetValue("OvIntRpy",document.getElementById("OvIntRpy").value,"N");
			SetValue("TimeExtension",document.getElementById("TimeExtension").value,"N");
			SetValue("Class","CFSValidation","N");
			SetValue("Method","RescheduledInsertUpdate","L");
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
					window.close();
					
				}		
		    });											
	   }	
	}		
}
</script>
</head>
<body onload="initValues()">
		<center>
		<h2 style="color:#006600;"> Reschedule Entry for Standard EMI & Deferred System </h2>
		
		<div class="container">
		<fieldset>	
		   <legend>Borrower Loan Case</legend> 
		   
		     <div class="row">
					<div class="col-15">
						<label for="OfficeCode">Office Code</label>
					</div>
					<div class="col-20">
						<input type="text" id="OfficeCode" name="OfficeCode" >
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
						<label> NB: Please Enter !!!</label>
					</div>			
				 </div>	
				</fieldset>
				<fieldset>
				<legend>Reschedule Details</legend>
				<div class="row">
					<div class="col-15">
						<label for="ResSL">No. of Reschedule </label>
					</div>
					<div class="col-20">
						<input type="text" id="ResSL" name="ResSL" onkeypress="ResSLValidation(event)">
					</div>	
					
					<div class="col-15">
						<label for="ResStartDate">RS Start Date </label>
					</div>
					<div class="col-20">
						<input type="text" id="ResStartDate" name="ResStartDate" onkeypress="ResStartDateValidation(event)">
					</div>	
																																
				 </div>
				
				 <div class="row">
					<div class="col-15">
						<label id="PrinInstL" for="PrinInst">Prin Inst.</label>
					</div>
					<div class="col-20">
						<input type="text" id="PrinInst" name="PrinInst" onkeypress="PrincipalInstValidation(event)" >
					</div>	
					<div class="col-15">
						<label id="IntInstL" for="IntInst">Int Inst.</label>
					</div>
					<div class="col-20">
						<input type="text" id="IntInst" name="IntInst" onkeypress="IntInstValidation(event)" >
					</div>																													
				 </div>
				 
				 
				 <div class="row">
					
					<div class="col-15">
						<label for="TimeExtension">Time Extension (in Month)</label>
					</div>
					<div class="col-20">
						<input type="text" id="TimeExtension" name="TimeExtension" onkeypress="TimeExtensionValidation(event)">
					</div>																													
				 </div>
				 
				  <div class="row">
					<div class="col-15">
						<label id="OvIntRpyL" for="OvIntRpy">Overdue Int.  Repay. Period </label>
					</div>
					<div class="col-20">
						<input type="text" id="OvIntRpy" name="OvIntRpy" onkeypress="OvIntRpyValidation(event)" >
					</div>	
					
				
																													
				 </div>
				
				</fieldset>
				<div class="col-75"></div>
			<div class="row">
				<input type="submit" id="submit" class="button" value="submit" onclick="RescheduleEntryData(event)" >
			</div>
					
				</div>													
		
 	
	</center>
</body>
</html>