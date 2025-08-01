<%@ page language="java" contentType="text/html; charset=utf-8"
    pageEncoding="utf-8"%>
<%@ page session="true" %>
<!DOCTYPE html PUBLIC "-//W3C//DTD HTML 4.01 Transitional//EN" "http://www.w3.org/TR/html4/loose.dtd">
<html>
<head>
<meta http-equiv="Content-Type" content="text/html; charset=utf-8" />

<link rel="stylesheet" href="//code.jquery.com/ui/1.12.1/themes/base/jquery-ui.css">
<link rel="stylesheet" href="/resources/demos/style.css">
<script src="https://code.jquery.com/jquery-1.12.4.js"></script>
<script src="https://code.jquery.com/ui/1.12.1/jquery-ui.js"></script>
<title>Insert title here</title>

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
	background-color: #85adad;
	padding: 20px;
}

.col-15 {
	float: left;
	width: 15%;
}
.colx-15 {
	float: left;
	width: 10%;
}
.colr-15 {
	float: left;
	width: 15%;
	margin-left: 50px;
}
.col-20 {
	float: left;
	width: 21%;
}
.colr-20 {
	float: left;
	width: 21%;
	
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

/* cause google chrome cant assign fetched data in front end form */
var emp_joining_date = "";
var emp_dob = "";
var userId="";


function IsValidDate(myDate) {
    var filter = /^([012]?\d|3[01])-([Jj][Aa][Nn]|[Ff][Ee][bB]|[Mm][Aa][Rr]|[Aa][Pp][Rr]|[Mm][Aa][Yy]|[Jj][Uu][Nn]|[Jj][u]l|[aA][Uu][gG]|[Ss][eE][pP]|[oO][Cc]|[Nn][oO][Vv]|[Dd][Ee][Cc])-(19|20)\d\d$/
    return filter.test(myDate);
}

function initValues(){
	 document.getElementById("EmployeeId").value="";
	 document.getElementById("EmpName").value="";
	 document.getElementById("Category").value = "";
	 document.getElementById("SerialNo").value = ""; 
     document.getElementById("Amount").value = "";
     document.getElementById("Purpose").value = ""; 
     document.getElementById("MortgageInfo").value = "";
     document.getElementById("DeedNo").value = ""; 
     document.getElementById("DateOfReg").value = "";
     document.getElementById("SubRegiOffice").value = ""; 
     document.getElementById("GuarantorName").value = "";
     document.getElementById("GuarantorPF").value = ""; 
     document.getElementById("Designation").value = "";
     document.getElementById("Posting").value = ""; 
     document.getElementById("AddressOfProperty").value = "";
     document.getElementById("NoOfMortgageChange").value = "";
     document.getElementById("RateOfInterest").value = ""; 
     document.getElementById("RepaymentStartDate").value = "";
     document.getElementById("LastDateOfAdvanceGrant").value = "";
     document.getElementById("Installment").value = "";
	 document.getElementById("EmployeeId").focus();
	userId="<%= session.getAttribute("User_Id")%>";
}

function EmployeeIdValidation(event){	
	if (event.keyCode == 13 || event.which == 13) {		
		var usr_brn = "<%=session.getAttribute("BranchCode")%>";
		clear();
		SetValue("UserBranchCode",usr_brn,"N");
		SetValue("EmployeeId",document.getElementById("EmployeeId").value,"N");
		SetValue("Class","AdminOperation","N");
		SetValue("Method","FetchOrderRelatedData","L");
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
						 document.getElementById("EmpName").value=obj.EMP_NAME;
						 document.getElementById("Category").value = ""; 
					     document.getElementById("Amount").value = "";
					     document.getElementById("Purpose").value = ""; 
					     document.getElementById("MortgageInfo").value = "";
					     document.getElementById("DeedNo").value = ""; 
					     document.getElementById("DateOfReg").value = "";
					     document.getElementById("SubRegiOffice").value = ""; 
					     document.getElementById("GuarantorName").value = "";
					     document.getElementById("GuarantorPF").value = ""; 
					     document.getElementById("Designation").value = "";
					     document.getElementById("Posting").value = ""; 
					     document.getElementById("AddressOfProperty").value = "";
					     document.getElementById("NoOfMortgageChange").value = "";
					     document.getElementById("RateOfInterest").value = ""; 
					     document.getElementById("RepaymentStartDate").value = "";
					     document.getElementById("LastDateOfAdvanceGrant").value = "";
					     document.getElementById("Installment").value = "";
						 document.getElementById("Category").focus();    						 
					}   						    						
 		    });	
	}		
}




function CategoryValidation(event){
	if (event.keyCode == 13 || event.which == 13) {
		document.getElementById("SerialNo").focus();
	}
}

function SerialNoValidation(event){
	if (event.keyCode == 13 || event.which == 13) {
		if(document.getElementById("SerialNo").value==""){
			alert("Serial No. can not be blank");
			document.getElementById("SerialNo").focus();	
		}
		else{

			clear();	
			SetValue("EmployeeId", document.getElementById("EmployeeId").value,"N");
			SetValue("Category", document.getElementById("Category").value,"N");
			SetValue("SerialNo", document.getElementById("SerialNo").value,"N");
			SetValue("Class", "AdminOperation","N");
			SetValue("Method", "FetchHBAdvanceData","L");	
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
						if (obj.AMOUNT!=null) { 
							var r = confirm("H.B. Advance data already exists!\nDo you want to update?");
							  if (r == true) {
								  //operation="update";
									 //document.getElementById("EmpName").value=obj.EMP_NAME;
									 //document.getElementById("Category").value = obj.; 
								     document.getElementById("Amount").value = obj.AMOUNT;
								     document.getElementById("Purpose").value = obj.PURPOSE; 
								     document.getElementById("MortgageInfo").value = obj.MORT_INFO;
								     document.getElementById("DeedNo").value = obj.DEED_NO; 
								     document.getElementById("DateOfReg").value = obj.REG_DATE;
								     document.getElementById("SubRegiOffice").value = obj.SUB_REG_OFFICE; 
								     document.getElementById("GuarantorName").value = obj.GUARANTOR_NAME;
								     document.getElementById("GuarantorPF").value = obj.GUARANTOR_PF; 
								     document.getElementById("Designation").value = obj.GUARANTOR_DESG;
								     document.getElementById("Posting").value = obj.GUARANTOR_POSTING; 
								     document.getElementById("AddressOfProperty").value = obj.PROPERTY_ADD;
								     document.getElementById("NoOfMortgageChange").value = obj.NUM_OF_MORT_CHNG;
								     document.getElementById("RateOfInterest").value = obj.INT_RATE; 
								     document.getElementById("RepaymentStartDate").value = obj.REPAY_START_DATE;
								     document.getElementById("LastDateOfAdvanceGrant").value = obj.LAST_DATE_ADV_GRNT;
								     document.getElementById("Installment").value = obj.INSTALLMENT_PERCENTAGE;
									 document.getElementById("Amount").focus();												   
							  }  
							  else
								  {
								  //operation="insert";
								  	  initValues();
								  }
						}else{
							alert("Data not found!");
							 document.getElementById("SerialNo").value = "";
							 document.getElementById("Amount").focus();												   
						} 
						
					}		
			  });
		}														
  }
	
	
}

function AmountValidation(event){
	if (event.keyCode == 13 || event.which == 13) {
		document.getElementById("Purpose").focus();
	}
}

function PurposeValidation(event){
	if (event.keyCode == 13 || event.which == 13) {
		document.getElementById("MortgageInfo").focus();
	}
}

function MortgageInfoValidation(event){
	if (event.keyCode == 13 || event.which == 13) {
		document.getElementById("DeedNo").focus();
	}
}

function DeedNoValidation(event){
	if (event.keyCode == 13 || event.which == 13) {
		document.getElementById("DateOfReg").focus();
	}
}

function DateOfRegValidation(event){
	if (event.keyCode == 13 || event.which == 13) {
		document.getElementById("SubRegiOffice").focus();
	}
}

function SubRegiOfficeValidation(event){
	if (event.keyCode == 13 || event.which == 13) {
		document.getElementById("GuarantorName").focus();
	}
}

function GuarantorNameValidation(event){
	if (event.keyCode == 13 || event.which == 13) {
		document.getElementById("GuarantorPF").focus();
	}
}

function GuarantorPFValidation(event){
	if (event.keyCode == 13 || event.which == 13) {
		document.getElementById("Designation").focus();
	}
}

function DesignationValidation(event){
	if (event.keyCode == 13 || event.which == 13) {
		document.getElementById("Posting").focus();
	}
}

function PostingValidation(event){
	if (event.keyCode == 13 || event.which == 13) {
		document.getElementById("AddressOfProperty").focus();
	}
}

function AddressOfPropertyValidation(event){
	if (event.keyCode == 13 || event.which == 13) {
		document.getElementById("NoOfMortgageChange").focus();
	}
}

function NoOfMortgageChangeValidation(event){
	if (event.keyCode == 13 || event.which == 13) {
		document.getElementById("RateOfInterest").focus();
	}
}

function RateOfInterestValidation(event){
	if (event.keyCode == 13 || event.which == 13) {
		document.getElementById("RepaymentStartDate").focus();
	}
}

function RepaymentStartDateValidation(event){
	if (event.keyCode == 13 || event.which == 13) {
		document.getElementById("LastDateOfAdvanceGrant").focus();
	}
}

function LastDateOfAdvanceGrantValidation(event){
	if (event.keyCode == 13 || event.which == 13) {
		document.getElementById("InstallmentValidation").focus();
	}
}


function InstallmentValidation(event){
	if (event.keyCode == 13 || event.which == 13) {
		document.getElementById("submit").focus();
	}
}

function JoiningDateValidation(event){
	if (event.keyCode == 13 || event.which == 13) {
		var txtTest = document.getElementById('JoiningDate');
	    var isValid = IsValidDate(txtTest.value);
	    if (isValid) {
	    	document.getElementById("DeptCode").focus();
	    }
	    else {
	        alert('Incorrect format');
	        document.getElementById("JoiningDate").focus();
	    }
	}
}


function DOBValidation(event){
	if (event.keyCode == 13 || event.which == 13) {
		var txtTest = document.getElementById('DOB');
	    var isValid = IsValidDate(txtTest.value);
	    if (isValid) {
	    	document.getElementById("contactNo").focus();
	    }
	    else {
	        alert('Incorrect format');
	        document.getElementById("DOB").focus();
	    }
	}
}




$(function() {
	$("#DateOfReg").datepicker({
		dateFormat : 'dd-M-yy'
	});
});
$(function() {
	$("#RepaymentStartDate").datepicker({
		dateFormat : 'dd-M-yy'
	});
});
$(function() {
	$("#LastDateOfAdvanceGrant").datepicker({
		dateFormat : 'dd-M-yy'
	});
});



function InsertUpdateHBAdvanceData(event)
{	
	 var c = confirm("Are you sure ?");
	  if (c == true) {		  		  
		  if (document.getElementById("EmployeeId").value==""
				  ||document.getElementById("EmpName").value==""
				  ||document.getElementById("Category").value==""
				  ||document.getElementById("Amount").value==""
				  ||document.getElementById("Purpose").value==""
				  ||document.getElementById("MortgageInfo").value==""
				  ||document.getElementById("DeedNo").value==""
				  ||document.getElementById("DateOfReg").value==""
				  ||document.getElementById("SubRegiOffice").value==""
				  ||document.getElementById("GuarantorName").value==""
				  ||document.getElementById("GuarantorPF").value==""
				  ||document.getElementById("Designation").value==""
				  ||document.getElementById("Posting").value==""
				  ||document.getElementById("AddressOfProperty").value==""
				  ||document.getElementById("NoOfMortgageChange").value==""
				  ||document.getElementById("RateOfInterest").value==""
				  ||document.getElementById("RepaymentStartDate").value==""
				  ||document.getElementById("LastDateOfAdvanceGrant").value==""
				  ||document.getElementById("Installment").value==""
		  
		  )  {
			  
				if(document.getElementById("EmployeeId").value==""){
					 alert("Employee ID should not be blank !!");
					 document.getElementById("EmployeeId").focus();
				}
				else if(document.getElementById("EmpName").value==""){
					 alert("Employee Name should not be blank !!");
					 document.getElementById("EmpName").focus();
				} 
				else if(document.getElementById("Category").value==""){
					 alert("Employee ID should not be blank !!");
					 document.getElementById("Category").focus();
				} 
				
				else if(document.getElementById("Amount").value==""){
					 alert("Amount should not be blank !!");
					 document.getElementById("Amount").focus();
				}
				else if(document.getElementById("Purpose").value==""){
					 alert("Purpose should not be blank !!");
					 document.getElementById("Purpose").focus();
				} 
				else if(document.getElementById("MortgageInfo").value==""){
					 alert("Mortgage Info should not be blank !!");
					 document.getElementById("MortgageInfo").focus();
				} 
				
				else if(document.getElementById("DeedNo").value==""){
					 alert("Deed No. should not be blank !!");
					 document.getElementById("DeedNo").focus();
				} 
				
				else if(document.getElementById("DateOfReg").value==""){
					 alert("Date Of Reg. should not be blank !!");
					 document.getElementById("DateOfReg").focus();
				}
				else if(document.getElementById("SubRegiOffice").value==""){
					 alert("Sub Regi. Office should not be blank !!");
					 document.getElementById("SubRegiOffice").focus();
				} 
				else if(document.getElementById("GuarantorName").value==""){
					 alert("Guarantor Name should not be blank !!");
					 document.getElementById("GuarantorName").focus();
				} 
				
				else if(document.getElementById("GuarantorPF").value==""){
					 alert("Guarantor PF should not be blank !!");
					 document.getElementById("GuarantorPF").focus();
				} 
				
				else if(document.getElementById("Designation").value==""){
					 alert("Designation should not be blank !!");
					 document.getElementById("Designation").focus();
				}
				else if(document.getElementById("Posting").value==""){
					 alert("Posting of Guarantor should not be blank !!");
					 document.getElementById("Posting").focus();
				} 
				else if(document.getElementById("AddressOfProperty").value==""){
					 alert("Address Of Property should not be blank !!");
					 document.getElementById("AddressOfProperty").focus();
				} 
				
				else if(document.getElementById("NoOfMortgageChange").value==""){
					 alert("Number of Mortgage Change should not be blank !!");
					 document.getElementById("NoOfMortgageChange").focus();
				} 
				
				else if(document.getElementById("RateOfInterest").value==""){
					 alert("Rate Of Interest should not be blank !!");
					 document.getElementById("RateOfInterest").focus();
				}
				else if(document.getElementById("RepaymentStartDate").value==""){
					 alert("Repayment Start Date should not be blank !!");
					 document.getElementById("RepaymentStartDate").focus();
				}
				else if(document.getElementById("LastDateOfAdvanceGrant").value==""){
					 alert("Last Date Of Advance Grant should not be blank !!");
					 document.getElementById("LastDateOfAdvanceGrant").focus();
				}
				else if(document.getElementById("Installment").value==""){
					 alert("Percentage of Installment should not be blank !!");
					 document.getElementById("Installment").focus();
				}
			}
			else
				{
		 		clear();			    
				SetValue("EmployeeId", document.getElementById("EmployeeId").value,"N");
				SetValue("EmpName", document.getElementById("EmpName").value,"N");
				SetValue("Category", document.getElementById("Category").value,"N");
				SetValue("SerialNo", document.getElementById("SerialNo").value,"N");
				SetValue("Amount", document.getElementById("Amount").value,"N");
				SetValue("Purpose", document.getElementById("Purpose").value,"N");
				SetValue("MortgageInfo", document.getElementById("MortgageInfo").value,"N");
				SetValue("DeedNo", document.getElementById("DeedNo").value,"N");
				SetValue("DateOfReg", document.getElementById("DateOfReg").value,"N");
				SetValue("SubRegiOffice", document.getElementById("SubRegiOffice").value,"N");
				SetValue("GuarantorName", document.getElementById("GuarantorName").value,"N");
				SetValue("GuarantorPF", document.getElementById("GuarantorPF").value,"N");
				SetValue("Designation", document.getElementById("Designation").value,"N");
				SetValue("Posting", document.getElementById("Posting").value,"N");
				SetValue("AddressOfProperty", document.getElementById("AddressOfProperty").value,"N");
				SetValue("NoOfMortgageChange", document.getElementById("NoOfMortgageChange").value,"N");
				SetValue("RateOfInterest", document.getElementById("RateOfInterest").value,"N");
				SetValue("RepaymentStartDate", document.getElementById("RepaymentStartDate").value,"N");
				SetValue("LastDateOfAdvanceGrant", document.getElementById("LastDateOfAdvanceGrant").value,"N");
				SetValue("Installment", document.getElementById("Installment").value,"N");
				SetValue("Class","AdminOperation","N");
				SetValue("Method","InsertUpdateHBAdvance","L");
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
		<div class="container">
		   <fieldset>
		
				<div class="row">
					<div class="col-15">
						<label for="EmployeeId">Employee ID</label>
					</div>
					<div class="col-20">
						<input type="text" id="EmployeeId" name="EmployeeId" onkeypress="EmployeeIdValidation(event)">
					</div>	
					
				<div class="colr-15">
					<label for="EmpName"> Name</label>
				</div>
				<div class="colr-20">
					<input type="text" id="EmpName" name="EmpName" onkeypress="EmployeeNameValidation(event)">
				</div>
																		
				 </div>
				
				 
				 
				 <div class="row">
					<div class="col-15">
						<label for="Category">Category </label>
					</div>				
					<div class="colr-20">
						<select id="Category" name="Category" onkeypress="CategoryValidation(event)" style="width: 254px;" >
							<option value="00">00</option>
							<option value="01">01</option>
						</select>
					</div>
					
				<div class="colr-15">
					<label for="SerialNo"> Serial No</label>
				</div>
				<div class="colr-20">
					<input type="text" id="SerialNo" name="SerialNo" onkeypress="SerialNoValidation(event)">
				</div>	
				
					<div class="col-5">
						<label>NB: Insert Serial No. if you want to update data!!</label>
					</div>	
									
				 </div>
				 

				 
				 
		</fieldset>
				<fieldset>
				<legend>H.B. Advance Info</legend>		
						
				<div class="row">
					
					<div class="col-15">
						<label for="Amount">Advance Amount</label>
					</div>
					<div class="col-20">
						<input type="text" id="Amount" name="Amount" onkeypress="AmountValidation(event)">
					</div>	
					
					
					<div class="colr-15">
						<label for="Purpose">Purpose of Advance</label>
					</div>
					<div class="colr-20">
						<select id="Purpose" name="Purpose" onkeypress="PurposeValidation(event)" style="width: 254px;" >
							<option value="LP">Land Purchase</option>
							<option value="LD">Land Development</option>
							<option value="BC">Building Construction</option>
							<option value="BR">Building Renovation</option>
							<option value="FP">Flat Purchase</option>
							<option value="FR">Flat Renovation</option>
							<option value="RBP">Ready Building Purchase</option>
							<option value="ELA">Deueral Loan Adjustment</option>

						</select>
					</div>	
					
					
				</div>
				<div class="row">

					<div class="col-15">
						<label for="MortgageInfo">Mortgage Info</label>
					</div>
					<div class="col-20">
						<select id="MortgageInfo" name="MortgageInfo"  onkeypress="MortgageInfoValidation(event)" style="width: 254px;">														
							<option value="y">Mortgaged</option>	
							<option value="n">Not-Mortgaged</option>
						</select>
					</div>
					
					
					<div class="colr-15">
						<label for="DeedNo"> Deed No</label>
					</div>
					<div class="colr-20">
						<input type="text" id="DeedNo" name="DeedNo" onkeypress="DeedNoValidation(event)"  >
					</div>				  
				  </div>	
				
				
				<div class="row">
				
					   <div class="col-15">
							<label for="DateOfReg">Date of Reg. </label>
						</div>
					<div class="col-20">
						<input  type="text" id="DateOfReg" name="DateOfReg" onkeypress="DateOfRegValidation(event)" >
					</div>
					
										
					
					<div class="colr-15">
						<label for="SubRegiOffice"> Sub Regi. Office</label>
					</div>
					<div class="colr-20">
						<input type="text" id="SubRegiOffice" name="SubRegiOffice" onkeypress="SubRegiOfficeValidation(event)"  >
					</div>	

					
				</div>

								

				<div class="row">	
					<div class="col-15">
						<label for="GuarantorName">Guarantor Name</label>
					</div>
					<div class="col-20">
						<input type="text" id="GuarantorName" name="GuarantorName" onkeypress="GuarantorNameValidation(event)">
					</div>	
				
					<div class="colr-15">
						<label for="GuarantorPF">Guarantor PF No.</label>
					</div>
					<div class="colr-20">
						<input type="text" id="GuarantorPF" name="GuarantorPF" onkeypress="GuarantorPFValidation(event)"  >
					</div>				
				</div>
								
				<div class="row">
					<div class="col-15">
						<label for="Designation">Guarantor Designation</label>
					</div>
					<div class="col-20">
						<input type="text" id="Designation" name="Designation" onkeypress="DesignationValidation(event)">
					</div>	
				
					<div class="colr-15">
						<label for="Posting">Guarantor Posting</label>
					</div>
					<div class="colr-20">
						<input type="text" id="Posting" name="Posting" onkeypress="PostingValidation(event)"  >
					</div>	
				</div>	
				
				
				<div class="row">
					<div class="col-15">
						<label for="AddressOfProperty">Address Of Property</label>
					</div>
					<div class="col-20">
						<input type="text" id="AddressOfProperty" name = "AddressOfProperty" style="width: 676px;" onkeypress="AddressOfPropertyValidation(event)" >
					</div>
					
				</div>	
				
				
				<div class="row">
					<div class="col-15">
						<label for="NoOfMortgageChange">No. of Mort. Change</label>
					</div>
					<div class="col-20">
						<input type="text" id="NoOfMortgageChange" name="NoOfMortgageChange" onkeypress="NoOfMortgageChangeValidation(event)">
					</div>	
				
					<div class="colr-15">
						<label for="RateOfInterest">Rate of Interest</label>
					</div>
					<div class="colr-20">
						<input type="text" id="RateOfInterest" name="RateOfInterest" onkeypress="RateOfInterestValidation(event)"  >
					</div>										
				</div>	
							
				
				<div class="row">
					   <div class="col-15">
							<label for="RepaymentStartDate">Repayment Start Date </label>
						</div>
					<div class="col-20">
						<input  type="text" id="RepaymentStartDate" name="RepaymentStartDate" onkeypress="RepaymentStartDateValidation(event)" >
					</div>
					
										
					
					<div class="colr-15">
						<label for="LastDateOfAdvanceGrant"> Last Date of Ad. Grant</label>
					</div>
					<div class="colr-20">
						<input type="text" id="LastDateOfAdvanceGrant" name="LastDateOfAdvanceGrant" onkeypress="LastDateOfAdvanceGrantValidation(event)"  >
					</div>	
				</div>
				
				<div class="row">
					<div class="col-15">
						<label for="Installment">Installment(%)</label>
					</div>
					<div class="col-20">
						<input type="text" id="Installment" name="Installment" onkeypress="InstallmentValidation(event)">
					</div>	
				</div>		
				
				
				</fieldset>
								
				<br>				
				<div class="col-75"></div>
				<div class="row">
					<input type="submit" id="submit" value="Submit" onclick="InsertUpdateHBAdvanceData(event)" >
				</div>
		</div>
	</center>
</body>
</html>