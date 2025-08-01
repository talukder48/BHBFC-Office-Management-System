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
<title>Issue Creation</title>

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


var User_Id="<%=session.getAttribute("User_Id")%>";
var office_code = "<%= session.getAttribute("BranchCode")%>";



function initValues(){
	
	document.getElementById("Subject").value="";
	document.getElementById("Details").value="";
	
	document.getElementById("Subject").focus();
}

function SubjectValidation(event){
	clear();
	if (event.keyCode == 13 || event.which == 13) 
	{
		if(document.getElementById("Subject").value == '')
		{
			document.getElementById("Subject").focus();
		}
		else
		{	
			document.getElementById("IssueType").focus();
		}
	}
}
function IssueTypeValidation(event){
	if (event.keyCode == 13 || event.which == 13) 
	{
		if(document.getElementById("IssueType").value == '')
		{
			document.getElementById("IssueType").focus();
		}
		else
		{	
			document.getElementById("Priority").focus();
		}
	}
}

function PriorityValidation(event){
	if (event.keyCode == 13 || event.which == 13) 
	{
		if(document.getElementById("Priority").value == '')
		{
			document.getElementById("Priority").focus();
		}
		else
		{	
			document.getElementById("Details").focus();
		}
	}
}

function DetailsValidation(event){
	if (event.keyCode == 13 || event.which == 13) 
	{
		if(document.getElementById("Details").value == '')
		{
			document.getElementById("Details").focus();
		}
		else
		{	
			document.getElementById("submit").focus();
		}
	}
}
 
 
function SubmitValidation(event)
{	
	 var c = confirm("Are you sure ?");
	  if (c == true) {		
		 		 var office_code = "<%= session.getAttribute("BranchCode")%>";
				 var User_Id="<%=session.getAttribute("User_Id")%>";	
				 
				 if (document.getElementById("Subject").value==""||
						  document.getElementById("IssueType").value==""||
						  document.getElementById("Details").value==""||
						  document.getElementById("Priority").value=="") {
					  if(document.getElementById("Subject").value==""){
							 alert("Subject Should not be Blank !!");
							 document.getElementById("Subject").focus();
						} 
					  else if(document.getElementById("IssueType").value==""){
							 alert("IssueType Should not be Blank !!");
							 document.getElementById("IssueType").focus();
						}
					  else if(document.getElementById("Details").value==""){
							 alert("Details Should not be Blank !!");
							 document.getElementById("Details").focus();
						}
						else if(document.getElementById("Priority").value==""){
							 alert("Priority Should not be Blank !!");
							 document.getElementById("Priority").focus();
						} 
					}
			
				
			else
				{
				clear();
				
				SetValue("OfficeCode",office_code,"N");
				SetValue("Subject",document.getElementById("Subject").value,"N");
				SetValue("Details",document.getElementById("Details").value, "N");
				SetValue("IssueType",document.getElementById("IssueType").value, "N");
				SetValue("Priority",document.getElementById("Priority").value, "N");
				SetValue("User_Id",User_Id,"N");
				SetValue("Class","ITSupportValidator", "N");
				//SetValue("Class","LmsEntryValidation", "N");
				SetValue("Method","SubmitIssue", "L");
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
						//clear();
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
	<h2 style="color:#006600;"> Issue Creation Entry Page</h2>
		<div class="container">
		<fieldset>
			<div class="row">
			 <div class="col-15">
					<label for="Subject">Subject</label>
				</div>
				<div class="col-20">
					<input type="text" id="Subject" name="Subject" onkeypress="SubjectValidation(event)">
				</div>
				<div class="colr-15">
					<label for="IssueType">Issue Type</label>
				</div>
				<div class="colr-20">
					<select name="IssueType" id="IssueType" onkeypress="IssueTypeValidation(event)">	
					  <option value="Z" >Zimbra Mail Issue</option>			  
					  <option value="L" >Software -LMS Support</option>
					  <option value="P" >Software -PRMS Support</option>
					  <option value="M" >Software -MIS Support</option>
					  <option value="A" >System -API Support</option>
					  <option value="H" >Hardware Support</option>
					  <option value="N" >Network Support</option>
					  <option value="S" >Self- Creation</option>
					</select>
				</div>
			 </div>
			 <div class="row">
				<div class="col-15">
						<label for="Details">Details</label>
					</div>
					<div class="col-20">
						<textarea id="Details" name="Details" rows="2" cols="40" style="width:590px" onkeypress="DetailsValidation(event)" ></textarea>
					</div>
													
			 </div>
			 
				<div class="row">
				<div class="col-15">
					<label for="Priority">Priority</label>
				</div>
				<div class="col-20">
					<select name="Priority" id="Priority" onkeypress="PriorityValidation(event)">
					  <option value="H" >High</option>
					  <option value="A" >Average</option>
					  <option value="L" >Low</option>
					</select>
				</div>
				
				</div>										
			 
			
			
		</fieldset>	
									
			<div class="col-75"></div>
			<div class="row">
				<input type="submit" id="submit" class="button" value="Submit" onclick="SubmitValidation(event)" >
			</div>
		</div>
	</center>
</body>
</html>