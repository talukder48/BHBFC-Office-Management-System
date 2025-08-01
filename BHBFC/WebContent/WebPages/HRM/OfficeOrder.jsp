
<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
	pageEncoding="ISO-8859-1"%>
<%@ page session="true"%>
<!DOCTYPE html PUBLIC "-//W3C//DTD HTML 4.01 Transitional//EN" "http://www.w3.org/TR/html4/loose.dtd">
<html>
<head>
<!-- bootstrap -->
<link
	href="https://cdn.jsdelivr.net/npm/bootstrap@5.1.3/dist/css/bootstrap.min.css"
	rel="stylesheet"
	integrity="sha384-1BmE4kWBq78iYhFldvKuhfTAU6auU8tT94WrHftjDbrCEXSU1oBoqyl2QvZ6jIW3"
	crossorigin="anonymous">


<meta http-equiv="Content-Type" content="text/html; charset=ISO-8859-1">

<link rel="stylesheet"
	href="//code.jquery.com/ui/1.12.1/themes/base/jquery-ui.css">
<link rel="stylesheet" href="/resources/demos/style.css">
<script src="https://code.jquery.com/jquery-1.12.4.js"></script>
<script src="https://code.jquery.com/ui/1.12.1/jquery-ui.js"></script>
<title>Entry Form</title>
<link rel="stylesheet"
	href="//code.jquery.com/ui/1.12.1/themes/base/jquery-ui.css">
<link rel="stylesheet" href="/resources/demos/style.css">
<script src="https://code.jquery.com/jquery-1.12.4.js"></script>
<script src="https://code.jquery.com/ui/1.12.1/jquery-ui.js"></script>





<title>Office Order/Circular</title>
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
box-sizing




:


 


border-box




;
}
table {
	width: 100%;
}

label {
	padding: 12px 12px 12px 0;
	display: inline-block;
}

 input[type=submit] {
	background-color: #4CAF50;
	color: white;
	padding: 8px 20px;
	border: none;
	border-radius: 10px;
	cursor: pointer;
	float: right;
	width: 10%;
	margin-left:850px;
}  

input[type=buttonaccept] {
	background-color: #02a820;
	color: white;
	padding: 12px 20px;
	border: none;
	border-radius: 4px;
	cursor: pointer;
	float: middle;
	text-align: center;
	readonly: true;
}

input[type=buttondel] {
	background-color: #ff5e6b;
	color: white;
	padding: 12px 20px;
	border: none;
	border-radius: 4px;
	cursor: pointer;
	float: middle;
	text-align: center;
	readonly: true;
}

input[type=buttonview] {
	background-color: #006ff7;
	color: white;
	padding: 12px 20px;
	border: none;
	border-radius: 4px;
	cursor: pointer;
	float: middle;
	text-align: center;
	readonly: true;
	display: inline-block;
}

input[type=text], select, textarea {
	color: black;
	padding: 8px 8px;
	border: none;
	border-radius: 6px;
	cursor: pointer;
	float: left;
}

input[type=submit]:hover {
	background-color: #45a049;
}

table, th, td {
	border: solid 1px #000000;
	border-collapse: collapse;
	padding: 4px 8px;
	text-align: center;
	float: center;
}

.gridcontainer {
	background-color: #82a8bf;
}

.containerheader {
	background-color: #586973; //#3
	CB371 border-radius: 2px;
	padding: 2px;
	color: white;
}

.container {
	background-color: #82a8bf;
	border-radius: 5px;
	padding: 20px;
}

.containerfooter {
	background-color: #82a8bf
}

.col-15 {
	float: left;
	width: 20%;
	margin-left: 50px;
}

.col-20 {
	float: left;
	width: 20%;
	margin-left: -105px;
}

.colr-15 {
	float: left;
	width: 15%;
	margin-left: 150px;
}

.colr-20 {
	float: left;
	width: 28%;
	margin-left: -50px;
}

.col-25 {
	float: left;
	width: 40%;
}

.col-35 {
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
	.col-25, .col-75, input[type=submit] {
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
	width: 300px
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
.btn btn-secondary{
width: 100px;
}
</style>

<link
	href="//ajax.googleapis.com/ajax/libs/jqueryui/1.11.4/themes/start/jquery-ui.min.css"
	rel="stylesheet">
<script
	src="//ajax.googleapis.com/ajax/libs/jquery/1.12.4/jquery.min.js"></script>
<script
	src="//ajax.googleapis.com/ajax/libs/jqueryui/1.11.4/jquery-ui.min.js"></script>
<script src="https://code.jquery.com/jquery-1.12.4.js"></script>
<script src="https://code.jquery.com/ui/1.12.1/jquery-ui.js"></script>

<script type="text/javascript">
//window.onunload = refreshParent;
function refreshParent() {
    window.opener.location.reload();
    window.close();
}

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
	$("#Date").datepicker({
		dateFormat : 'dd-M-yy'
	});
});
function RefreshPage()
{
	document.getElementById("Subject").value = "";	
	document.getElementById("CircularNo").value="";
	document.getElementById("Date").value="";
/* 	document.getElementById("Dept").value="";
	document.getElementById("Type").value=""; */
	document.getElementById("File").value="";
	
	document.getElementById("Subject").focus();	
}
    
function LoadDeptList(){

	clear();	
	SetValue("Class", "AccontingParameterSetup","N");
	SetValue("Method", "GetDepartmentList","L");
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
				var item_srting=obj.DEPT_LIST;	
				var select = document.getElementById("Dept");                  
				 var item_arrayList = item_srting.split('@');
				 
				 for(var i = 0; i < item_arrayList.length; i++) {
					 item_arrayList[i] = item_arrayList[i].replace("/^\s*/", "").replace("/^\s*/", "");							 
					    var item_keyValue = item_arrayList[i].split(':');
					    var option = document.createElement("option");
					    option.value=item_keyValue[0];
					    option.text=item_keyValue[1];	
					    select.add(option, null);				   				   
				 }
			}
	});			
}
function SubjectValidation(event){
	if (event.keyCode == 13 || event.which == 13) {
		if(document.getElementById("Subject").value==""){
		document.getElementById("Subject").focus();
		}
		else
			{
			document.getElementById("CircularNo").focus();
			}
	}
}

function CircularNoValidation(event){
	if (event.keyCode == 13 || event.which == 13) {
		if(document.getElementById("CircularNo").value==""){
		document.getElementById("CircularNo").focus();
		}
		else
			{
			document.getElementById("Date").focus();
			}
	}
}
function DateValidation(event){
	if (event.keyCode == 13 || event.which == 13) {
		if(document.getElementById("Date").value==""){
		document.getElementById("Date").focus();
		}
		else
			{
			document.getElementById("Dept").focus();
			}
	}
}
function DeptValidation(event){
	if (event.keyCode == 13 || event.which == 13) {
		if(document.getElementById("Dept").value==""){
		document.getElementById("Dept").focus();
		}
		else
			{
			document.getElementById("Type").focus();
			}
	}
}
function TypeValidation(event){
	if (event.keyCode == 13 || event.which == 13) {
		if(document.getElementById("Type").value==""){
		document.getElementById("Type").focus();
		}
		else
			{
			document.getElementById("File").focus();
			}
	}
}
function FileValidation(event){
	if (event.keyCode == 13 || event.which == 13) {
		if(document.getElementById("File").value==""){
		document.getElementById("File").focus();
		}
		else
			{
			document.getElementById("Submit").focus();
			}
	}
}


function SubmitValidation(event){
	if (event.keyCode == 13 || event.which == 13) {
		if(document.getElementById("File").value==""){
		document.getElementById("File").focus();
		alert("Select a file!");
		}
	}
}
	
<%-- 	var brn_code = "<%= session.getAttribute("BranchCode")%>"; --%>
function initValues(){
	RefreshPage();
	LoadDeptList();	   
}

</script>
</head>
<body onload="initValues()">

<form id="myForm" action="FileUploadServlet"  method="post" enctype="multipart/form-data">
	<center>
		<div class="containerheader">
			<label><b>Office Order/Circular Upload Page</b></label>
		</div>
	</center>
		<br>
	<div class="container">
		<fieldset>
			<div class="row">
				<div class="col-15">
					<label for="Subject" class="btn btn-secondary" style="width: 100px;">Subject :</label>
				</div>
							
				<div class="col-20">
					<input type="text" id="Subject" name="Subject" onkeypress="SubjectValidation(event)">
				</div>

				<div class="colr-15">
					<label for="CircularNo" class="btn btn-secondary" style="width: 100px;">Circular Number :</label>
				</div>
				<div class="colr-20">
					<input type="text" id="CircularNo" name="CircularNo" 
						onkeypress="CircularNoValidation(event)">
				</div>
			</div>
			<br>

			<div class="row">
				<div class="col-15">
					<label for="Date" class="btn btn-secondary" style="width: 100px;">Date :</label>
				</div>
							
				<div class="col-20">
					<input type="text" id="Date" name="Date"
						onkeypress="DateValidation(event)">
				</div>

				<div class="colr-15">
					<label for="Dept" class="btn btn-secondary" style="width: 100px;">Dept. :</label>
				</div>
				<div class="colr-20">
						<select id="Dept" name="Dept" style="width: 200px;" onkeypress="DeptValidation(event)">						
					</select>
				</div>
			</div><br>
			
			<div class="row">
				<div class="col-15">
					<label for="Type" class="btn btn-secondary" style="width: 100px;">Type :</label>
				</div>
				<div class="col-20">
					<select id="Type" name="Type" style="width: 200px;" onkeypress="TypeValidation(event)" class="form-select">
						<option value="Order" >Order</option>
						<option value="Circular" selected>Circular</option>
					</select>
				</div>
				
				<div class="colr-15">
					<label for="File"  class="btn btn-secondary" style="width: 100px;">File. :</label>
				</div>
				<div class="colr-20">
					<input type="file" name="file" id="File" class="form-control" style="width: 200px;" onkeypress="FileValidation(event)" accept=".pdf,.jpg,.jpeg,.png"/>
				</div>
			</div> <br>
			
			<div class="row">
			   <input type="submit" id="Submit" class="btn btn-success" onkeypress="SubmitValidation(event)" />
			</div>
			  <script>

   document.getElementById("myForm").onkeypress = function(e) {
    var key = e.charCode || e.keyCode || 0;     
    if (key == 13) {
      //alert("No Enter!");
      e.preventDefault();
    }
  } 
</script>
		</fieldset>
		

	</div>



</form>

	<script
		src="https://cdn.jsdelivr.net/npm/bootstrap@5.1.3/dist/js/bootstrap.bundle.min.js"
		integrity="sha384-ka7Sk0Gln4gmtz2MlQnikT1wXgYsOg+OMhuP+IlRH9sENBO0LRn5q+8nbTov4+1p"
		crossorigin="anonymous"></script>
</body>
</html>