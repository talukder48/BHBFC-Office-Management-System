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
	 document.getElementById("EmployeeId").value="";
	 document.getElementById("Year").value="";
	 document.getElementById("Month").value = "";
	 document.getElementById("EffectiveDate").value = ""; 
     document.getElementById("SerialNo").value = "";
     document.getElementById("DeductionType").value = ""; 
     document.getElementById("Deduction").value = "";
     document.getElementById("PFAdvanceDeduction").value = "0";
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
						 //document.getElementById("EmpName").value=obj.EMP_NAME;
						 document.getElementById("Year").value = "";
						 document.getElementById("Month").value = ""; 
					     document.getElementById("EffectiveDate").value = "";
					     document.getElementById("SerialNo").value = ""; 
					     document.getElementById("DeductionType").value = "";
					     document.getElementById("Deduction").value = "";
					     document.getElementById("PFAdvanceDeduction").value = ""; 
						 document.getElementById("Year").focus();    						 
					}   						    						
 		    });	
	}		
}




function YearValidation(event){
	if (event.keyCode == 13 || event.which == 13) {
		document.getElementById("Month").focus();
	}
}
function MonthValidation(event){
	if (event.keyCode == 13 || event.which == 13) {
		document.getElementById("EffectiveDate").focus();
	}
}
function EffectiveDateValidation(event){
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
			SetValue("Year", document.getElementById("Year").value,"N");
			SetValue("Month", document.getElementById("Month").value,"N");
			SetValue("EffectiveDate", document.getElementById("EffectiveDate").value,"N");
			SetValue("SerialNo", document.getElementById("SerialNo").value,"N");
			SetValue("Class", "AdminOperation","N");
			SetValue("Method", "FetchDeductionData","L");	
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
							var r = confirm("Deduction data already exists!\nDo you want to update?");
							  if (r == true) {
								     document.getElementById("DeductionType").value = obj.deduction_type;
								     document.getElementById("Deduction").value = obj.deduction; 
								     document.getElementById("PFAdvanceDeduction").value = obj.pf_ad_deduction; 
									 document.getElementById("DeductionType").focus();
									 
							  }  
							  else
								  {
								  //operation="insert";
								  	  initValues();
								  }
						}else{
							 alert("No data found!");
							 document.getElementById("SerialNo").value = "";
							 document.getElementById("DeductionType").focus();												   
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


function DeductionTypeValidation(event){
	if (event.keyCode == 13 || event.which == 13) {
		document.getElementById("Deduction").focus();
	}
}

function DeductionValidation(event){
	if (event.keyCode == 13 || event.which == 13) {
		document.getElementById("PFAdvanceDeduction").focus();
	}
}

function PFAdvanceDeductionValidation(event){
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
	$("#EffectiveDate").datepicker({
		dateFormat : 'dd-M-yy'
	});
});
$(function() {
	$("#PFAdvanceDate").datepicker({
		dateFormat : 'dd-M-yy'
	});
});




function InsertUpdateDeductionEntry(event)
{	
	
	 var c = confirm("Are you sure ?");
	  if (c == true) {		  		  
		  if (document.getElementById("EmployeeId").value==""
				  ||document.getElementById("Year").value==""
				  ||document.getElementById("Month").value==""
				  ||document.getElementById("EffectiveDate").value==""
				  
				  ||document.getElementById("DeductionType").value==""
			      ||document.getElementById("Deduction").value==""
				  ||document.getElementById("PFAdvanceDeduction").value==""
		  )  {
			  
				if(document.getElementById("EmployeeId").value==""){
					 alert("Employee ID should not be blank !!");
					 document.getElementById("EmployeeId").focus();
				}
				else if(document.getElementById("Year").value==""){
					 alert("Year should not be blank !!");
					 document.getElementById("Year").focus();
				} 
				else if(document.getElementById("Month").value==""){
					 alert("Month should not be blank !!");
					 document.getElementById("Month").focus();
				} 
				
				else if(document.getElementById("EffectiveDate").value==""){
					 alert("Effective Date should not be blank !!");
					 document.getElementById("EffectiveDate").focus();
				}
// 				else if(document.getElementById("SerialNo").value==""){
// 					 alert("Serial No. should not be blank !!");
// 					 document.getElementById("SerialNo").focus();
// 				} 
				else if(document.getElementById("DeductionType").value==""){
					 alert("Deduction Type should not be blank !!");
					 document.getElementById("DeductionType").focus();
				}
				
				else if(document.getElementById("Deduction").value==""){
					 alert("Deduction should not be blank !!");
					 document.getElementById("Deduction").focus();
				} 
				
		
			}
			else
				{
		 		clear();			    
				SetValue("EmployeeId", document.getElementById("EmployeeId").value,"N");
				SetValue("Year", document.getElementById("Year").value,"N");
				SetValue("Month", document.getElementById("Month").value,"N");
				SetValue("EffectiveDate", document.getElementById("EffectiveDate").value,"N");
				SetValue("SerialNo", document.getElementById("SerialNo").value,"N");
				SetValue("DeductionType", document.getElementById("DeductionType").value,"N");
				SetValue("Deduction", document.getElementById("Deduction").value,"N");
				SetValue("PFAdvanceDeduction", document.getElementById("PFAdvanceDeduction").value,"N");
				SetValue("Class","AdminOperation","N");
				SetValue("Method","InsertUpdateDeduction","L");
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
					<label for="Year">Year</label>
				</div>
				<div class="colr-20">
					<input type="text" id="Year" name="Year" onkeypress="YearValidation(event)">
				</div>
				
				<div class="colr-15">
					<label for="Month">Month</label>
				</div>
				<div class="colr-20">
						<select id="Month" name="Month" onkeypress="MonthValidation(event)" style="width: 200px;" >
							<option value="01">January</option>
							<option value="02">February</option>
							<option value="03">March</option>
							<option value="04">April</option>
							<option value="05">May</option>
							<option value="06">June</option>
							<option value="07">July</option>
							<option value="08">August</option>
							<option value="09">September</option>
							<option value="10">October</option>
							<option value="11">November</option>
							<option value="12">December</option>
						</select>
				</div>
																		
				 </div>
				
				 
				 	<div class="row">
					<div class="col-15">
						<label for="EffectiveDate">Effective Date</label>
					</div>
					<div class="col-20">
						<input type="text" id="EffectiveDate" name="EffectiveDate" onkeypress="EffectiveDateValidation(event)"  >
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
				<legend>Deduction Info</legend>		
						
				<div class="row">
			
					<div class="col-15">
						<label for="DeductionType">Deduction Type</label>
					</div>
					<div class="col-20">						
						<select id="DeductionType" name="DeductionType" onkeypress="DeductionTypeValidation(event)" style="width: 200px;" >
							<option value="01">PF</option>
							<option value="02">HB</option>
							<option value="03">COM</option>
							<option value="04">MOT</option>

						</select>
						
					</div>	
					
					
					<div class="colr-15">
						<label for="Deduction">Deduction</label>
					</div>
					<div class="colr-20">
						<input type="text" id="Deduction" name="Deduction" onkeypress="DeductionValidation(event)">
					</div>
					
					<div class="colr-15">
						<label for="PFAdvanceDeduction">PF Ad. Deduction</label>
					</div>
					<div class="colr-20">
						<input type="text" id="PFAdvanceDeduction" name="PFAdvanceDeduction" onkeypress="PFAdvanceDeductionValidation(event)" value=0>
					</div>
					
					
				</div>

		
				
				</fieldset>
								
				<br>				
				<div class="col-75"></div>
				<div class="row">
					<input type="submit" id="submit" value="Submit" onclick="InsertUpdateDeductionEntry(event)" >
				</div>
		</div>
	</center>
</body>
</html>