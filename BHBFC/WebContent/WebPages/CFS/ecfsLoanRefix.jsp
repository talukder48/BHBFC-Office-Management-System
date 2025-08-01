<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
<!DOCTYPE html PUBLIC "-//W3C//DTD HTML 4.01 Transitional//EN" "http://www.w3.org/TR/html4/loose.dtd">
<html>
<head>
<meta http-equiv="Content-Type" content="text/html; charset=ISO-8859-1">
<title>Refix Entry form</title>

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
	document.getElementById("RfSL").value="";
	document.getElementById("EffectiveDate").value="";
	document.getElementById("PrinInst").value="0";
	document.getElementById("IntInst").value="0";
	document.getElementById("IntRate").value="0";
	document.getElementById("G_IntAmount").value="0";
	
	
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
						    product_nature=obj.PRODUCT_NATURE;
						    if (!(obj.PRODUCT_NATURE=="GOV" || obj.PRODUCT_NATURE=="OLD")) {
						    	
						    	 document.getElementById("PrinInst").value=0;
						    	 document.getElementById("PrinInst").readOnly=true;
						    	 document.getElementById("G_IntAmount").readOnly=true;
						    }						    
							document.getElementById("RfSL").focus();
					  }						
				else{
					    alert("Invalid account number");
						document.getElementById("LoanCode").focus();	
				}
				
			}		
	  });												
}
}

function IntRateValidation(event){
	if(event.keycode == 13 || event.which == 13) {
		if(document.getElementById("IntRate")==""){
			document.getElementById("IntRate").focus();
		}else{
			if((product_nature=="GOV"||product_nature=="OLD")){
				document.getElementById("PrinInst").focus();
			}
			else{
				document.getElementById("IntInst").focus();
			}
			
		}
	}
}

function G_IntAmountValidation(event){
	if(event.keycode == 13 || event.which == 13) {
		if(document.getElementById("G_IntAmount")==""){
			document.getElementById("G_IntAmount").focus();
		}else{
			if (isNaN(document.getElementById("G_IntAmount").value)) {
			    alert("Gov Interest Must be Number !!");
			    document.getElementById("G_IntAmount").focus();
			  }
			else{
				if(parseFloat(document.getElementById("G_IntAmount").value)<=0.00){
    				alert("Gov Interest Should be Greater then Zero");
    				document.getElementById("G_IntAmount").focus();
    			}
    			else
    				{
    				document.getElementById("G_IntAmount").value=parseFloat(document.getElementById("G_IntAmount").value).toFixed(2);
    				document.getElementById("submit").focus();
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
    				document.getElementById("G_IntAmount").focus();
    			}
			} 
		}
	}
			
}

function IntInstValidation(event){
	if (event.keyCode == 13 || event.which == 13) {
		document.getElementById("submit").focus();	
	}
			
}







function RfSLValidation(event){
	if (event.keyCode == 13 || event.which == 13) {	
		if(document.getElementById("RfSL").value==""){
			 alert("Refix no Should not be Blank !!");
			 document.getElementById("RfSL").focus();
		} 
		else if(isNaN(document.getElementById("RfSL").value)){
			alert("Refix no Should be number !!");
			 document.getElementById("RfSL").focus();
		}
		else
		{
			var string=document.getElementById("LoanCode").value;
			document.getElementById("LoanCode").value=string.padStart(13, '0');
			clear();	
			SetValue("LoanCode", document.getElementById("LoanCode").value,"N");
			SetValue("OfficeCode", document.getElementById("OfficeCode").value,"N");
			SetValue("RfSL", document.getElementById("RfSL").value,"N");
			SetValue("Class", "CFSValidation","N");
			SetValue("Method", "FetchMaxRFSLData","L");
			//SetValue("Method", "FetchRescheduleData","L");	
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
							document.getElementById("EffectiveDate").focus();	
						}else{
							document.getElementById("RfSL").focus();
						}
						
						
						//initValues();
					} else {
						if (obj.RF_SL!=null) { 
							var r = confirm("This account is already refixed!!! \nDo you want to update?");
							  if (r == true) {
								  
								  document.getElementById("EffectiveDate").value=obj.EFFECTIVE_DATE;
								  document.getElementById("IntRate").value=obj.INT_RATE === "N/A" ? 0 : obj.INT_RATE;
								  document.getElementById("PrinInst").value=obj.PRIN_INST=== "N/A" ? 0 : obj.PRIN_INST;
								  document.getElementById("IntInst").value=obj.INT_INST === "N/A" ? 0 : obj.INT_INST;
								  document.getElementById("G_IntAmount").value=obj.INT_SUB_GOV_AMT === "N/A" ? 0 : obj.INT_SUB_GOV_AMT;
								  document.getElementById("EffectiveDate").focus();													   
							  }  
							  else
								  {
								  document.getElementById("RfSL").focus();
								  }
						
						}else{
							document.getElementById("EffectiveDate").focus();	
						} 
						
					}		
			  });
			}
	}
}
function EffectiveDateValidation(event){
	if (event.keyCode == 13 || event.which == 13) {	
		if(document.getElementById("EffectiveDate").value==""){
			 alert("Effective Date Should not be Blank !!");
			 document.getElementById("EffectiveDate").focus();
		} 
		else if(!IsValidDate(document.getElementById("EffectiveDate").value)){
			alert("Invalid Date Format !!");
			 document.getElementById("EffectiveDate").focus();
		}
		else
		{document.getElementById("IntRate").focus();}	
	}
	
}
function InsertUpdateRefix(event)
{	
	 var c = confirm("Are you sure ?");
	  if (c == true) {		
				 var branchName= "<%= session.getAttribute("BRN_NAME")%>";
				 var User_Id="<%=session.getAttribute("User_Id")%>";	
				 
			if (document.getElementById("EffectiveDate").value==""||
					document.getElementById("IntRate").value==""||
					document.getElementById("PrinInst").value==""||
					document.getElementById("IntInst").value=="") {
				
				if(document.getElementById("EffectiveDate").value==""){
					 alert("Effective Date Should not be Blank !!");
					 document.getElementById("EffectiveDate").focus();
				} 
				else if(document.getElementById("IntRate").value==""){
					 alert("Interest Rate Should not be Blank !!");
					 document.getElementById("IntRate").focus();
				}
				else if(document.getElementById("PrinInst").value==""){
					 alert("Principal Installment Should not be Blank !!");
					 document.getElementById("PrinInst").focus();
				}
				else if(document.getElementById("IntInst").value==""){
					 alert("Interest Installment Should not be Blank !!");
					 document.getElementById("IntInst").focus();
				}
				
			}
			else if (isNaN(document.getElementById("IntInst").value)) {
			    alert("Interest Installment Must be Number !!");
			    document.getElementById("IntInst").focus();
			  }
			
			
			else if (isNaN(document.getElementById("IntRate").value)) {
			    alert("Interest Rate Must be Number !!");
			    document.getElementById("IntRate").focus();
			  }
			else if(parseFloat(document.getElementById("IntRate").value)<=0.00){
				alert("Interest Rate Should be Greater then Zero");
				document.getElementById("IntRate").focus();
			}
			else if(parseFloat(document.getElementById("IntInst").value)<=0.00){
				alert("Interest Installment Should be Greater then Zero");
				document.getElementById("IntInst").focus();
			}
			else if (isNaN(document.getElementById("PrinInst").value)) {
			    alert("Principal Installment Must be Number !!");
			    document.getElementById("PrinInst").focus();
			  }
			else if(parseFloat(document.getElementById("PrinInst").value)<=0.00 && (product_nature=="OLD"||product_nature=="GOV")  ){
				alert("Principal Installment Should be Greater then Zero");
				document.getElementById("PrinInst").focus();								
			}	
			else
				{
				clear();
				
				document.getElementById("IntRate").value=parseFloat(document.getElementById("IntRate").value).toFixed(2);
				
				document.getElementById("PrinInst").value=parseFloat(document.getElementById("PrinInst").value).toFixed(2);
				document.getElementById("IntInst").value=parseFloat(document.getElementById("IntInst").value).toFixed(2);
				
				
				SetValue("LoanCode", document.getElementById("LoanCode").value,"N");
				SetValue("OfficeCode", document.getElementById("OfficeCode").value,"N");
				SetValue("RfSL", document.getElementById("RfSL").value,"N");
				SetValue("EffectiveDate", document.getElementById("EffectiveDate").value,"N");
				SetValue("IntRate", document.getElementById("IntRate").value,"N");
				
				SetValue("G_IntAmount", document.getElementById("G_IntAmount").value,"N");
				
				SetValue("PrinInst", document.getElementById("PrinInst").value,"N");
				SetValue("IntInst", document.getElementById("IntInst").value,"N");
				
				
				SetValue("User_Id", User_Id,"N");
				
				SetValue("Class","CFSValidation","N");
				SetValue("Method","InsertUpdateRefix","L");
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
	$("#EffectiveDate").datepicker({
		dateFormat : 'dd-M-yy'
	});
});


</script>
</head>
<body onload="initValues()">
		<center>
		<h2 style="color:#006600;">Loan Refix Entry </h2>
		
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
					 <div class="colr-15" style="width: 150px;">
						<label> NB: Please Enter !!!</label>
					</div>			
				 </div>	
				</fieldset>
				<fieldset>
				<legend>Refix Details</legend>
				<div class="row">
					<div class="col-15">
						<label for="RfSL">Refix No. </label>
					</div>
					<div class="col-20">
						<input type="text" id="RfSL" name="RfSL" onkeypress="RfSLValidation(event)">
					</div>	
					<div class="colr-15">
						<label> NB: Please Enter !!!</label>
					</div>																												
				 </div>
				<div class="row">
					<div class="col-15">
						<label for="EffectiveDate">Effective Date </label>
					</div>
					<div class="col-20">
						<input type="text" id="EffectiveDate" name="EffectiveDate" onkeypress="EffectiveDateValidation(event)">
					</div>	
					
					<div class="colr-15">
						<label for="IntRate">Interest Rate</label>
					</div>
					<div class="colr-20">
						<input type="text" id="IntRate" name="IntRate" onkeypress="IntRateValidation(event)">
					</div>
																																	
				 </div>
				 
				 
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
				 
				 <fieldset><legend> Only for Govt. Loan</legend>
				 <div class="row">
				 <div class="col-15">
						<label for="G_IntAmount">Int.(Govt. Sub)Amount</label>
					</div>
					<div class="col-20">
						<input type="text" id="G_IntAmount" name="G_IntAmount" onkeypress="G_IntAmountValidation(event)">
					</div>
														
				 </div>	 
				 </fieldset>
				
				</fieldset>
				<div class="col-75"></div>
			<div class="row">
				<input type="submit" id="submit" class="button" value="submit" onclick="InsertUpdateRefix(event)" >
			</div>
					
		</div>													
		 	
	</center>
</body>
</html>