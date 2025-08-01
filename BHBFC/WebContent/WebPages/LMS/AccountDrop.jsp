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
<link rel="stylesheet" href="//code.jquery.com/ui/1.12.1/themes/base/jquery-ui.css">
<link rel="stylesheet" href="/resources/demos/style.css">
<script src="https://code.jquery.com/jquery-1.12.4.js"></script>
<script src="https://code.jquery.com/ui/1.12.1/jquery-ui.js"></script>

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
.colr-25 {
	float: left;
	width: 15%;
	margin-left: 800px;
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
	width: 48%;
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
$( function() {
	 
	  $( "#DistrictCode" ).autocomplete({
	    source: availableTags
	  });
	} );
$( function() {
	 
	  $( "#ThanaCode" ).autocomplete({
	    source: availableTags
	  });
	} );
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
	
	var brn_code = "<%= session.getAttribute("BranchCode")%>";
	var User_Id="<%=session.getAttribute("User_Id")%>";	

	var availableTags=[];

	var gl_srting="";
	var gl_code_search_list=["{}"];
	var glcodelist;
	var thana;
	var district;
	

function initValues(){
	document.getElementById("OfficeCode").value = brn_code;
	document.getElementById("LoanCode").value = "";
	document.getElementById("BorrowerName").value = "";
	document.getElementById("FinYear").value="";   
	document.getElementById("Remarks").value="";       
	document.getElementById("LoanCode").focus();
	   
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
					    
							document.getElementById("FinYear").focus();
					  }						
				else{
					    alert("Invalid account number");
						document.getElementById("LoanCode").focus();	
				}
				
			}		
	  });												
}
}



function FinYearValidation(event){
	if (event.keyCode == 13 || event.which == 13) {
		if(document.getElementById("FinYear").value==""){
			alert("Financial Year can not be blank");
			document.getElementById("FinYear").focus();	
		}
		else{

			clear();	
			SetValue("OfficeCode", document.getElementById("OfficeCode").value,"N");
			SetValue("LoanCode", document.getElementById("LoanCode").value,"N");
			SetValue("FinYear", document.getElementById("FinYear").value,"N");
			SetValue("Class", "LmsEntryValidation","N");
			SetValue("Method", "FetchAccountDropData","L");	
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
						if (obj.REMARKS!=null) { 
							var r = confirm("Account Drop data exists!\nDo you want to update?");
							  if (r == true) {
								     document.getElementById("Remarks").value = obj.REMARKS;
									 document.getElementById("Status").focus();												   
							  }  
							  else
								  {
								  //operation="insert";
								  	  initValues();
								  }
						}else{
							alert("Data not found!");
							 document.getElementById("LoanCode").focus();												   
						} 
						
					}		
			  });
		}														
  }
}


function StatusValidation(event){
	if (event.keyCode == 13 || event.which == 13) {
		document.getElementById("Remarks").focus();
	}
}
function RemarksValidation(event){
	if (event.keyCode == 13 || event.which == 13) {
		document.getElementById("submit").focus();
	}
}





function InsertUpdateAccountDrop(event)
{
	var c = confirm("Are you sure ?");
	  if (c == true) {
		  if (document.getElementById("LoanCode").value==""
				  ||document.getElementById("FinYear").value==""
		  
		  )  {
			  
				if(document.getElementById("LoanCode").value==""){
					 alert("Loan Code should not be blank !!");
					 document.getElementById("LoanCode").focus();
				}
				else if(document.getElementById("FinYear").value==""){
					 alert("Financial Year should not be blank !!");
					 document.getElementById("FinYear").focus();
				} 
				
			}
			else
				{
		 		clear();			    
				SetValue("OfficeCode", document.getElementById("OfficeCode").value,"N");
				SetValue("LoanCode", document.getElementById("LoanCode").value,"N");
				SetValue("FinYear", document.getElementById("FinYear").value,"N");
				SetValue("Status", document.getElementById("Status").value,"N");
				SetValue("Remarks", document.getElementById("Remarks").value,"N");
 				SetValue("User_Id", User_Id,"N");
				SetValue("Class","LmsEntryValidation","N");
				SetValue("Method","InsertUpdateAccountDropData","L");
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
		<h2 style="color:#006600;">Account Drop </h2>
		<div class="container">

		<fieldset>
		<legend>Account Drop</legend> 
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
					<input type="text" id="BorrowerName" name="BorrowerName" onkeypress="BorrowerNameValidation(event)" readonly>
				</div>	
			</div>
				
			<div class="row">
				<div class="col-15">
					<label for="LoanCode">Loan Code:</label>
				</div>
				<div class="col-20">
					<input type="text" id="LoanCode" name="LoanCode" onkeypress="LoanCodeValidation(event)">
				</div>
				
				<div class="colr-15">
					<label for="FinYear">Financial Year:</label>
				</div>
				<div class="colr-20">
					<input type="text" id="FinYear" name="FinYear" onkeypress="FinYearValidation(event)" >
				</div>	
				
					
			</div>
			
			
			<div class="row">
				
					
					<div class="colr-25" >
						<label> NB: Press Enter !!!</label>
					</div>
			
				</div>
			
			<input type="hidden" name="User" id="User"></input>	
			 
		</fieldset>
		
		
		<fieldset>

				
			<div class="row">
				<div class="col-15">
					<label for="Status">Status:</label>
				</div>
				<div class="col-20">
					<select name="Status" id="Status" onkeypress="StatusValidation(event)">
					  <option value="D" >Drop</option selected>
					</select>
				</div>
					<div class="colr-15">
						<label for="Remarks">Remarks:</label>
					</div>
					<div class="colr-20">
					<textarea id="Remarks"  name="Remarks" rows="3" cols="22" style="width: 305px;" onkeypress="RemarksValidation(event)"></textarea>
					</div>										
			 </div>	
		 

	
		</fieldset>			  			  			  															
 
			<div>				
				<br>				
				<div class="col-75"></div>
				<div class="row">
					<input type="submit" id="submit" value="Submit" onclick="InsertUpdateAccountDrop(event)">
				</div>
			 </div>
		</div>
	</center>
</body>
</html>