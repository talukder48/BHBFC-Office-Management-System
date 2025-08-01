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
	width: 10%;
}
.colx-15 {
	float: left;
	width: 10%;
}
.colr-15 {
	float: left;
	width: 9%;
	margin-left: 50px;
}
.col-20 {
	float: left;
	width: 16%;
}
.colr-20 {
	float: left;
	width: 16%;
	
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
	
     document.getElementById("EMPNAME").value="";
	 document.getElementById("EmployeeId").focus();
	 userId="<%= session.getAttribute("User_Id")%>";
}

function refresh(){
	
    document.getElementById("EMPNAME").value="";
    document.getElementById("VoucherDate").value="";
    document.getElementById("AdvanceCategory").value="";
    document.getElementById("CalDate").value="";
    document.getElementById("PrinDb").value="";
    document.getElementById("PrinCr").value="";
    document.getElementById("IntDb").value="";
    document.getElementById("IntCr").value="";
	 document.getElementById("EmployeeId").focus();
	 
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
						 document.getElementById("EMPNAME").value=obj.EMP_NAME;
						 document.getElementById("AdvanceType").focus();    						 
					}   						    						
 		    });	
	}		
}




function AdvanceTypeValidation(event){
	if (event.keyCode == 13 || event.which == 13) {
		document.getElementById("VoucherDate").focus();
	}
}
function VoucherDateValidation(event){
	if (event.keyCode == 13 || event.which == 13) {
		document.getElementById("AdvanceCategory").focus();
	}
}


function AdvanceCategoryValidation(event){
	if (event.keyCode == 13 || event.which == 13) {
		if(document.getElementById("AdvanceCategory").value==""){
			alert("Advance Category can not be blank");
			document.getElementById("AdvanceCategory").focus();	
		}
		else{

			clear();	
			SetValue("EmployeeId", document.getElementById("EmployeeId").value,"N");
			SetValue("AdvanceType", document.getElementById("AdvanceType").value,"N");
			SetValue("VoucherDate", document.getElementById("VoucherDate").value,"N");
			SetValue("AdvanceCategory", document.getElementById("AdvanceCategory").value,"N");
			SetValue("Class", "AdminOperation","N");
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
					} else {
						if (obj.CAL_DATE!=null) { 
							var r = confirm("Voucher data already exists!\nDo you want to update?");
							  if (r == true) {	
								     document.getElementById("CalDate").value = obj.CAL_DATE;
								     document.getElementById("PrinDb").value = obj.PRIN_DB; 
								     document.getElementById("PrinCr").value = obj.PRIN_CR;
								     document.getElementById("IntDb").value = obj.INT_DB; 
								     document.getElementById("IntCr").value = obj.INT_CR;
									 document.getElementById("CalDate").focus();
									 
							  }  
							  else
								  {
								  //operation="insert";
								  	  initValues();
								  }
						}else{
							 alert("No data found!");
							 document.getElementById("CalDate").focus();												   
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


function CalDateValidation(event){
	if (event.keyCode == 13 || event.which == 13) {
		document.getElementById("PrinDb").focus();
	}
}

function PrinDbValidation(event){
	if (event.keyCode == 13 || event.which == 13) {
		document.getElementById("PrinCr").focus();
	}
}

function PrinCrValidation(event){
	if (event.keyCode == 13 || event.which == 13) {
		document.getElementById("IntDb").focus();
	}
}

function IntDbValidation(event){
	if (event.keyCode == 13 || event.which == 13) {
		document.getElementById("IntCr").focus();
	}
}
function IntCrValidation(event){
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
	$("#VoucherDate").datepicker({
		dateFormat : 'dd-M-yy'
	});
});

$(function() {
	$("#CalDate").datepicker({
		dateFormat : 'dd-M-yy'
	});
});



function InsertUpdateVoucherEntry(event)
{	
	
	 var c = confirm("Are you sure ?");
	  if (c == true) {		  		  
		  if (document.getElementById("EmployeeId").value==""
				  ||document.getElementById("AdvanceType").value==""
				  ||document.getElementById("VoucherDate").value==""
				  ||document.getElementById("AdvanceCategory").value==""
				  
				  ||document.getElementById("CalDate").value==""
			      ||document.getElementById("PrinDb").value==""
				  ||document.getElementById("PrinCr").value==""
				  ||document.getElementById("IntDb").value==""
				  ||document.getElementById("IntCr").value==""
		  )  {
			  
				if(document.getElementById("EmployeeId").value==""){
					 alert("Employee ID should not be blank !!");
					 document.getElementById("EmployeeId").focus();
				}
				else if(document.getElementById("AdvanceType").value==""){
					 alert("Advance Type should not be blank !!");
					 document.getElementById("AdvanceType").focus();
				} 
				else if(document.getElementById("VoucherDate").value==""){
					 alert("Voucher Date should not be blank !!");
					 document.getElementById("VoucherDate").focus();
				} 
				
				else if(document.getElementById("AdvanceCategory").value==""){
					 alert("Advance Category should not be blank !!");
					 document.getElementById("AdvanceCategory").focus();
				}
				else if(document.getElementById("CalDate").value==""){
					 alert("Calculation date should not be blank !!");
					 document.getElementById("CalDate").focus();
				} 
				else if(document.getElementById("PrinDb").value==""){
					 alert("Prin Db should not be blank !!");
					 document.getElementById("PrinDb").focus();
				}
				
				else if(document.getElementById("PrinCr").value==""){
					 alert("Prin Cr should not be blank !!");
					 document.getElementById("PrinCr").focus();
				}
				else if(document.getElementById("IntDb").value==""){
					 alert("Int Db should not be blank !!");
					 document.getElementById("IntDb").focus();
				}
				else if(document.getElementById("IntCr").value==""){
					 alert("Int Cr should not be blank !!");
					 document.getElementById("IntCr").focus();
				}
				
		
			}
		  else if (isNaN(document.getElementById("AdvanceCategory").value)) {
			    alert("Advance Category Must be Number !!");
			    document.getElementById("AdvanceCategory").focus();
			  }
		  else if (isNaN(document.getElementById("PrinDb").value)) {
			    alert("PrinDb Must be Number !!");
			    document.getElementById("PrinDb").focus();
			  }
		  else if (isNaN(document.getElementById("PrinCr").value)) {
			    alert("PrinCr Must be Number !!");
			    document.getElementById("PrinCr").focus();
			  }
		  else if (isNaN(document.getElementById("IntDb").value)) {
			    alert("IntDb Must be Number !!");
			    document.getElementById("IntDb").focus();
			  }
		  else if (isNaN(document.getElementById("IntCr").value)) {
			    alert("IntCr Must be Number !!");
			    document.getElementById("IntCr").focus();
			  }
		 
			else
				{
		 		clear();
		 		
				document.getElementById("PrinDb").value=parseFloat(document.getElementById("PrinDb").value).toFixed(2);
				document.getElementById("PrinCr").value=parseFloat(document.getElementById("PrinCr").value).toFixed(2);
				document.getElementById("IntDb").value=parseFloat(document.getElementById("IntDb").value).toFixed(2);
				document.getElementById("IntCr").value=parseFloat(document.getElementById("IntCr").value).toFixed(2);
				
		 		
				SetValue("EmployeeId", document.getElementById("EmployeeId").value,"N");
				SetValue("AdvanceType", document.getElementById("AdvanceType").value,"N");
				SetValue("VoucherDate", document.getElementById("VoucherDate").value,"N");
				SetValue("AdvanceCategory", document.getElementById("AdvanceCategory").value,"N");
				SetValue("CalDate", document.getElementById("CalDate").value,"N");
				SetValue("PrinDb", document.getElementById("PrinDb").value,"N");
				SetValue("PrinCr", document.getElementById("PrinCr").value,"N");
				SetValue("IntDb", document.getElementById("IntDb").value,"N");
				
				SetValue("IntCr", document.getElementById("IntCr").value,"N");
				SetValue("Purpose", document.getElementById("Purpose").value,"N");
				SetValue("User_Id", userId,"N");
				SetValue("Class","AdminOperation","N");
				SetValue("Method","InsertUpdateVoucher","L");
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





</script>

</head>
<body onload="initValues()">
	<center>
	<h2 style="color:#006600;">Voucher Entry </h2>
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
						<label for="EMPNAME">Name</label>
					</div>
					<div class="colr-20">
						<input type="text" id="EMPNAME" name="EMPNAME" readonly>
					</div>
					
					
					<div class="colr-15">
						<label for="AdvanceType">Advance Type</label>
					</div>
					<div class="colr-20">						
						<select id="AdvanceType" name="AdvanceType" onkeypress="AdvanceTypeValidation(event)" style="width: 200px;" >
						<option value="02" >HB Advance</option>
						  <option value="03" >Computer Advance</option>
						  <option value="04" >Motor Advance</option>
						  <option value="01" >PF Advance</option>

						</select>
					</div>
					
						
					
				</div>
				<div class="row">	
				 		
					
					
					<div class="col-15">
						<label for="VoucherDate">Voucher Date</label>
					</div>
					<div class="col-20">
						<input type="text" id="VoucherDate" name="VoucherDate" onkeypress="VoucherDateValidation(event)"  >
					</div>
					
					<div class="colr-15">
						<label for="AdvanceCategory">Advance Cat.(1/2/3)</label>
					</div>
					<div class="colr-20">
						<input type="text" id="AdvanceCategory" name="AdvanceCategory" onkeypress="AdvanceCategoryValidation(event)">
					</div>
					
					<div class="col-5">
						<label>NB: Press ENTER if you want to Modify data!!</label>
					</div>
						
																		
				 </div>
				
				   	
				 
				 
				 	
				 
				 		 
				 
		</fieldset>
		
				<fieldset>
				<legend>Voucher Info</legend>		
						
						
						<div class="row">
				 	
				 	<div class="col-15">
						<label for="CalDate">Cal Date</label>
					</div>
					<div class="col-20">
						<input type="text" id="CalDate" name="CalDate" onkeypress="CalDateValidation(event)"  >
					</div>
				 	
				 	
				 	<div class="colr-15">
						<label for="PrinDb">Prin Db</label>
					</div>
					<div class="colr-20">
						<input type="text" id="PrinDb" name="PrinDb" onkeypress="PrinDbValidation(event)">
					</div>
					
					<div class="colr-15">
						<label for="PrinCr">Prin Cr</label>
					</div>
					<div class="colr-20">
						<input type="text" id="PrinCr" name="PrinCr" onkeypress="PrinCrValidation(event)">
					</div>

														
				 </div>
				 
				 
				 <div class="row">
				 	
				 	<div class="col-15">
						<label for="IntDb">Int Db</label>
					</div>
					<div class="col-20">
						<input type="text" id="IntDb" name="IntDb" onkeypress="IntDbValidation(event)">
					</div>
					
					<div class="colr-15">
						<label for="IntCr">Int Cr</label>
					</div>
					<div class="colr-20">
						<input type="text" id="IntCr" name="IntCr" onkeypress="IntCrValidation(event)">
					</div>
					
					<div class="colr-15">
						<label for="Purpose">Purpose</label>
					</div>
					<div class="colr-20">						
						<select id="Purpose" name="Purpose" onkeypress="PurposeValidation(event)" style="width: 200px;" >
						<option value="V" >V</option>
						</select>
					</div>
					
					

														
				 </div>

		
				
				</fieldset>
		
		
								
				<br>				
				<div class="col-75"></div>
				<div class="row">
					<input type="submit" id="submit" value="Submit" onclick="InsertUpdateVoucherEntry(event)" >
				</div>
		</div>
	</center>
</body>
</html>