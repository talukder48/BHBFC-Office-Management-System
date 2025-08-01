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
	 document.getElementById("AdvanceCategory").value = "";
	 document.getElementById("SerialNo").value = ""; 
     document.getElementById("Amount").value = "";
     document.getElementById("NoOfTimesAdvanceTaken").value = ""; 
     document.getElementById("RateOfInterest").value = "";
     document.getElementById("GuarantorName").value = "";
     document.getElementById("GuarantorPF").value = ""; 
     document.getElementById("Designation").value = "";
     document.getElementById("Posting").value = ""; 
     document.getElementById("RepaymentStartDate").value = "";
     document.getElementById("LastDateOfAdvanceGrant").value = "";
     document.getElementById("InstallmentAmount").value = "";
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
						 document.getElementById("AdvanceCategory").value = "";
						 document.getElementById("SerialNo").value = ""; 
					     document.getElementById("Amount").value = "";
					     document.getElementById("NoOfTimesAdvanceTaken").value = ""; 
					     document.getElementById("RateOfInterest").value = "";
					     document.getElementById("GuarantorName").value = "";
					     document.getElementById("GuarantorPF").value = ""; 
					     document.getElementById("Designation").value = "";
					     document.getElementById("Posting").value = ""; 
					     document.getElementById("RepaymentStartDate").value = "";
					     document.getElementById("LastDateOfAdvanceGrant").value = "";
					     document.getElementById("InstallmentAmount").value = "";
						 document.getElementById("AdvanceCategory").focus();    						 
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
			SetValue("AdvanceCategory", document.getElementById("AdvanceCategory").value,"N");
			SetValue("SerialNo", document.getElementById("SerialNo").value,"N");
			SetValue("Class", "AdminOperation","N");
			SetValue("Method", "FetchOtherAdvanceData","L");	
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
							var r = confirm("Other Advance data already exists!\nDo you want to update?");
							  if (r == true) {
								  //operation="update";
									 //document.getElementById("EmpName").value=obj.EMP_NAME;
									 //document.getElementById("Category").value = obj.;
									 //document.getElementById("AdvanceCategory").value = obj.ADVANCE_CAT;
								     document.getElementById("Amount").value = obj.AMOUNT;
								     document.getElementById("NoOfTimesAdvanceTaken").value = obj.NO_OF_TIMES_AD_TAKEN; 
								     document.getElementById("RateOfInterest").value = obj.INT_RATE; 
								     document.getElementById("GuarantorName").value = obj.GUARANTOR_NAME;
								     document.getElementById("GuarantorPF").value = obj.GUARANTOR_PF; 
								     document.getElementById("Designation").value = obj.GUARANTOR_DESG;
								     document.getElementById("Posting").value = obj.GUARANTOR_POSTING; 
								     document.getElementById("RepaymentStartDate").value = obj.REPAY_START_DATE;
								     document.getElementById("LastDateOfAdvanceGrant").value = obj.LAST_DATE_ADV_GRNT;
								     document.getElementById("InstallmentAmount").value = obj.INSTALLMENT_AMT;
									 document.getElementById("AdvanceCategory").focus();
									 
							  }  
							  else
								  {
								  //operation="insert";
								  	  initValues();
								  }
						}else{
							 alert("No data found!");
							 document.getElementById("SerialNo").value = "";
							 document.getElementById("Amount").focus();												   
						} 
						
					}		
			  });
		}														
  }
	
	
}

// function AdvanceCategoryValidation(event){
// 	if (event.keyCode == 13 || event.which == 13) {
// 		document.getElementById("Amount").focus();
// 	}
// }


function AmountValidation(event){
	if (event.keyCode == 13 || event.which == 13) {
		document.getElementById("NoOfTimesAdvanceTaken").focus();
	}
}

function NoOfTimesAdvanceTakenValidation(event){
	if (event.keyCode == 13 || event.which == 13) {
		document.getElementById("RateOfInterest").focus();
	}
}

function RateOfInterestValidation(event){
	if (event.keyCode == 13 || event.which == 13) {
		document.getElementById("NoOfTimesAdvanceTaken").focus();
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
		document.getElementById("InstallmentAmount").focus();
	}
}

function InstallmentAmountValidation(event){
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
	$("#RepaymentStartDate").datepicker({
		dateFormat : 'dd-M-yy'
	});
});
$(function() {
	$("#LastDateOfAdvanceGrant").datepicker({
		dateFormat : 'dd-M-yy'
	});
});



function InsertUpdateOtherAdvanceData(event)
{	
	 var c = confirm("Are you sure ?");
	  if (c == true) {		  		  
		  if (document.getElementById("EmployeeId").value==""
				  ||document.getElementById("EmpName").value==""
				  ||document.getElementById("AdvanceCategory").value==""
				  ||document.getElementById("Amount").value==""
				  ||document.getElementById("NoOfTimesAdvanceTaken").value==""
				  ||document.getElementById("RateOfInterest").value==""
			      ||document.getElementById("RepaymentStartDate").value==""
				  ||document.getElementById("LastDateOfAdvanceGrant").value==""
				  ||document.getElementById("GuarantorName").value==""
				  ||document.getElementById("GuarantorPF").value==""
				  ||document.getElementById("Designation").value==""
				  ||document.getElementById("Posting").value==""
				  ||document.getElementById("InstallmentAmount").value==""
		  )  {
			  
				if(document.getElementById("EmployeeId").value==""){
					 alert("Employee ID should not be blank !!");
					 document.getElementById("EmployeeId").focus();
				}
				else if(document.getElementById("EmpName").value==""){
					 alert("Employee Name should not be blank !!");
					 document.getElementById("EmpName").focus();
				} 
				else if(document.getElementById("AdvanceCategory").value==""){
					 alert("Advance Category should not be blank !!");
					 document.getElementById("AdvanceCategory").focus();
				} 
				
				else if(document.getElementById("Amount").value==""){
					 alert("Amount should not be blank !!");
					 document.getElementById("Amount").focus();
				}
				else if(document.getElementById("NoOfTimesAdvanceTaken").value==""){
					 alert("No Of Times Advance Taken should not be blank !!");
					 document.getElementById("NoOfTimesAdvanceTaken").focus();
				} 
				else if(document.getElementById("RateOfInterest").value==""){
					 alert("Rate Of Interest should not be blank !!");
					 document.getElementById("RateOfInterest").focus();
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
				else if(document.getElementById("RepaymentStartDate").value==""){
					 alert("Repayment Start Date should not be blank !!");
					 document.getElementById("RepaymentStartDate").focus();
				}
				else if(document.getElementById("LastDateOfAdvanceGrant").value==""){
					 alert("Last Date Of Advance Grant should not be blank !!");
					 document.getElementById("LastDateOfAdvanceGrant").focus();
				}
				else if(document.getElementById("InstallmentAmount").value==""){
					 alert("Installment amount should not be blank !!");
					 document.getElementById("InstallmentAmount").focus();
				}
			}
			else
				{
		 		clear();			    
				SetValue("EmployeeId", document.getElementById("EmployeeId").value,"N");
				SetValue("EmpName", document.getElementById("EmpName").value,"N");
				SetValue("SerialNo", document.getElementById("SerialNo").value,"N");
				//alert("SL ==== "+document.getElementById("SerialNo").value);
				SetValue("AdvanceCategory", document.getElementById("AdvanceCategory").value,"N");
				SetValue("Amount", document.getElementById("Amount").value,"N");
				SetValue("NoOfTimesAdvanceTaken", document.getElementById("NoOfTimesAdvanceTaken").value,"N");
				SetValue("RateOfInterest", document.getElementById("RateOfInterest").value,"N");
				SetValue("RepaymentStartDate", document.getElementById("RepaymentStartDate").value,"N");
				SetValue("LastDateOfAdvanceGrant", document.getElementById("LastDateOfAdvanceGrant").value,"N");
				SetValue("GuarantorName", document.getElementById("GuarantorName").value,"N");
				SetValue("GuarantorPF", document.getElementById("GuarantorPF").value,"N");
				SetValue("Designation", document.getElementById("Designation").value,"N");
				SetValue("Posting", document.getElementById("Posting").value,"N");				
				SetValue("InstallmentAmount", document.getElementById("InstallmentAmount").value,"N");
				SetValue("Class","AdminOperation","N");
				SetValue("Method","InsertUpdateOtherAdvance","L");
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
						<label for="AdvanceCategory">Advance Category</label>
					</div>
					<div class="col-20">
						<select id="AdvanceCategory" name="AdvanceCategory" onkeypress="AdvanceCategoryValidation(event)" style="width: 254px;" >
							<option value="101">Motorcycle</option>
							<option value="102">Computer</option>
							<option value="103">PF Advance</option>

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
				 
				 
				 
<!-- 				 <div class="row"> -->
				 
<!-- 					<div class="col-15"> -->
<!-- 					<label for="SerialNo"> Serial No</label> -->
<!-- 					</div>				 -->
<!-- 					<div class="colr-20"> -->
<!-- 						<input type="text" id="SerialNo" name="SerialNo" onkeypress="SerialNoValidation(event)"> -->
<!-- 					</div> -->
									
<!-- 				 </div> -->
				 
<!-- 				 <div class="row"> -->
<!-- 				 		<div class="col-25"> -->
<!-- 						<label>NB: Insert Serial No. if you want to update data!!</label> -->
<!-- 						</div>				 -->
<!-- 				 </div> -->
				 

				 
				 
		</fieldset>
				<fieldset>
				<legend>Other Advances Info</legend>		
						
				<div class="row">
			
					<div class="col-15">
						<label for="Amount">Advance Amount</label>
					</div>
					<div class="col-20">
						<input type="text" id="Amount" name="Amount" onkeypress="AmountValidation(event)">
						
					</div>	
					
					
					<div class="colr-15">
						<label for="NoOfTimesAdvanceTaken">No. of times Ad. Taken</label>
					</div>
					<div class="colr-20">
						<input type="text" id="NoOfTimesAdvanceTaken" name="NoOfTimesAdvanceTaken" onkeypress="NoOfTimesAdvanceTakenValidation(event)">
					</div>
					
					
				</div>
				
				
				<div class="row">
					<div class="col-15">
						<label for="RateOfInterest">Rate of Interest</label>
					</div>
					<div class="col-20">
						<input type="text" id="RateOfInterest" name="RateOfInterest" onkeypress="RateOfInterestValidation(event)"  >
					</div>
					
					<div class="colr-15">
							<label for="RepaymentStartDate">Repayment Start Date </label>
						</div>
					<div class="colr-20">
						<input  type="text" id="RepaymentStartDate" name="RepaymentStartDate" onkeypress="RepaymentStartDateValidation(event)" >
					</div>
					
									  
				  </div>	
				
				
				<div class="row">		
					
					<div class="col-15">
						<label for="LastDateOfAdvanceGrant"> Last Date of Ad. Grant</label>
					</div>
					<div class="col-20">
						<input type="text" id="LastDateOfAdvanceGrant" name="LastDateOfAdvanceGrant" onkeypress="LastDateOfAdvanceGrantValidation(event)"  >
					</div>
					
					<div class="colr-15">
						<label for="GuarantorName">Guarantor Name</label>
					</div>
					<div class="colr-20">
						<input type="text" id="GuarantorName" name="GuarantorName" onkeypress="GuarantorNameValidation(event)">
					</div>		
					
						
				</div>

								

				<div class="row">	
					<div class="col-15">
						<label for="GuarantorPF">Guarantor PF No.</label>
					</div>
					<div class="col-20">
						<input type="text" id="GuarantorPF" name="GuarantorPF" onkeypress="GuarantorPFValidation(event)"  >
					</div>
					
					<div class="colr-15">
						<label for="Designation">Guarantor Designation</label>
					</div>
					<div class="colr-20">
						<input type="text" id="Designation" name="Designation" onkeypress="DesignationValidation(event)">
					</div>	
									
				</div>
								
				<div class="row">

					<div class="col-15">
						<label for="Posting">Guarantor Posting</label>
					</div>
					<div class="col-20">
						<input type="text" id="Posting" name="Posting" onkeypress="PostingValidation(event)"  >
					</div>
					
					<div class="colr-15">
						<label for="InstallmentAmount">Installment Amount</label>
					</div>
					<div class="colr-20">
						<input type="text" id="InstallmentAmount" name="InstallmentAmount" onkeypress="InstallmentAmountValidation(event)">
					</div>
					
					
						
				</div>	

		
				
				</fieldset>
								
				<br>				
				<div class="col-75"></div>
				<div class="row">
					<input type="submit" id="submit" value="Submit" onclick="InsertUpdateOtherAdvanceData(event)" >
				</div>
		</div>
	</center>
</body>
</html>